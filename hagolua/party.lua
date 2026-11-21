-- Parties: resolve an invite to a channel, enter it, send to it.
--
-- A party is a channel. Its canonical id is the `cid`
-- (`C_<n>_V<version>_<region>_<n>_<region>`), but nobody types that: invite
-- links and share codes carry a short ref that the server resolves. The flow
-- is
--
--   1. resolve — `Channel.GetCinfoByVCID` turns the ref into the full `CInfo`
--      (or `Channel.GetCInfo` when the input already is a `cid`);
--   2. enter   — `Channel.Enter` visits/joints the channel by `cid`;
--   3. send    — `Channel.SendMsg` posts a text message to the `cid`.
--
-- A locked party adds a passcode step: `Channel.GetCInfoDynamic` answers with
-- `CInfo.password` in the clear, so `party.password` reads it without entering
-- and without spending `Channel.Enter` attempts (which are rate limited).
--
-- Entering is what makes a party found through a link usable: `SendMsg` goes
-- through for a channel the account has entered, even when the party does not
-- show up in `GetMyJoined` (that only lists parties the account joined).

local bit = require("bit")

local core = require("hagolua.core")
local model = require("hagolua.model")
local protocol = require("hagolua.protocol")
local util = require("hagolua.util")

local M = {}

M.ID_KEYS = { "roomId", "roomid", "vcid", "cid" }
M.URL_TIMEOUT_MS = 10 * 1000

local function fail(message)
  error({ kind = "party", message = message }, 0)
end

--- True when `value` already looks like a canonical channel id.
---
--- Both channel versions in the wild match: `..._V1_...` (older channels,
--- still returned by the API) and `..._V2_...`.
function M.is_cid(value)
  value = tostring(value or ""):match("^%s*(.-)%s*$")
  return value:match("^C_%d+_V%d+_") ~= nil
end

--- Read the `?roomId=...`-style id out of a link, if it carries one.
function M.id_from_link(url)
  local query = tostring(url or ""):match("%?(.+)$")
  if not query then
    return nil
  end
  query = query:gsub("#.*$", "")

  local found = {}
  for pair in query:gmatch("[^&]+") do
    local name, value = pair:match("^([^=]*)=(.*)$")
    if name and value then
      found[util.percent_decode(name)] = util.percent_decode(value)
    end
  end
  for _, key in ipairs(M.ID_KEYS) do
    if found[key] and found[key] ~= "" then
      return found[key]:match("^%s*(.-)%s*$")
    end
  end
  return nil
end

local function is_link(value)
  return value:find("://", 1, true) ~= nil or value:sub(1, 1) == "/" or value:find("=", 1, true) ~= nil
end

--- Follow an invite link and read the id from where it lands.
function M.follow_link(url)
  local ok, reply = pcall(core.get, url, nil, M.URL_TIMEOUT_MS)
  if not ok then
    return nil
  end
  return M.id_from_link(reply.final_url) or M.id_from_link(url)
end

--- Reduce an invite link, a `roomId` value or a bare ref to something resolvable.
function M.parse_ref(value)
  local text = tostring(value or ""):match("^%s*(.-)%s*$")
  if text == "" then
    fail("empty party reference")
  end
  if M.is_cid(text) then
    return text
  end
  if is_link(text) then
    return M.id_from_link(text) or (text:gsub("%?.*$", ""):gsub("/+$", ""):match("([^/]*)$"))
  end
  return text
end

--- Channel header by `cid` (`Channel.GetCInfo`), best effort.
---
--- A channel the account can enter but not read still resolves to its `cid`,
--- so a failure here falls back to `{cid = cid}` instead of raising.
function M.cinfo(client, cid)
  local body = protocol.encode(protocol.GET_CINFO_REQ, { cid = cid })
  local ok, reply = pcall(function()
    return client:route("channel.srv.mgr.get_c_info"):response(body)
  end)
  if not ok then
    return { cid = cid }
  end
  local header = reply:decode(protocol.CHANNEL_INFO_RES).cinfo
  if not header or not header.cid then
    return { cid = cid }
  end
  return header
end

--- Channel header with the live fields (`Channel.GetCInfoDynamic`).
---
--- Returns the decoded `GetCInfoDynamicRes`. The `cinfo` it carries is the one
--- place the server hands out `password` in the clear.
function M.dynamic_cinfo(client, cid, opts)
  opts = opts or {}
  local values = { cid = cid, get_online = opts.get_online ~= false }
  local reply = client:route("channel.srv.mgr.get_c_info_dynamic"):response(
    protocol.encode(protocol.GET_CINFO_DYNAMIC_REQ, values))
  return reply:decode(protocol.GET_CINFO_DYNAMIC_RES)
end

--- A party's passcode, or `nil` when it is open.
---
--- `Channel.GetCInfoDynamic` answers with `CInfo.password` populated, so the
--- passcode comes back without entering the party and without touching the
--- `Channel.Enter` rate limit.
function M.password(client, cid)
  local header = M.dynamic_cinfo(client, cid).cinfo or {}
  local password = header.password
  if password == nil or password == "" then
    return nil
  end
  return password
end

-- `CInfo.channel_type` values the app acts on. A party (`1`) groups the
-- rooms (`2`) whose `pid` is its `cid`.
M.CHANNEL_TYPES = { [1] = "party", [2] = "room" }

--- List the rooms inside a party (`Channel.GetCInfoList`).
---
--- The app sends the party `cid` in both `cid` and `pid` and keeps the entries
--- whose `channel_type` is `2`; the party itself is type `1`.
function M.rooms(client, party_cid)
  local reply = client:route("channel.srv.mgr.get_c_info_list"):response(
    protocol.encode(protocol.GET_CINFO_LIST_REQ, {
      cid = party_cid,
      pid = party_cid,
      return_roles = true,
    }))
  local out = {}
  for _, info in ipairs(reply:decode(protocol.GET_CINFO_LIST_RES).cinfos or {}) do
    if info.channel_type == 2 then
      out[#out + 1] = info
    end
  end
  return out
end

-- `biz.ChannelRoleType` values, used by the member rows.
M.ROLE_NAMES = { [1] = "guest", [5] = "member", [10] = "admin", [15] = "owner" }

--- Live status of a channel (`Channel.GetStatus`).
---
--- The reply carries the online count, the owner uid and the mic seats
--- (`seat_users`), which is how a party shows who is speaking.
function M.status(client, cid)
  local reply = client:route("channel.srv.mgr.get_status"):response(
    protocol.encode(protocol.GET_STATUS_REQ, {
      cids = { cid },
      ret_owner = true,
    }))
  local statuses = reply:decode(protocol.GET_STATUS_RES).status or {}
  return statuses[1] or {}
end

--- Uids currently in a channel (`Channel.GetOnlines`), in server order.
function M.online_uids(client, cid, opts)
  opts = opts or {}
  local reply = client:route("channel.srv.mgr.get_onlines"):response(
    protocol.encode(protocol.GET_ONLINES_REQ, {
      cid = cid,
      page = { offset = 0, limit = opts.limit or 100 },
    }))
  local decoded = reply:decode(protocol.GET_ONLINES_RES)
  local out = {}
  for _, uid in ipairs(decoded.uids or {}) do
    out[#out + 1] = uid
  end
  return out, decoded.vip_uids or {}
end

--- Public profiles by uid (`Uinfo.GetUinfoByVer`), keyed by uid.
function M.profiles(client, uids)
  if #uids == 0 then
    return {}
  end
  local request = {}
  for _, uid in ipairs(uids) do
    request[#request + 1] = { uid = uid }
  end
  local reply = client:route("uinfo.api.uinfo.get_uinfo_by_ver"):response(
    protocol.encode(protocol.GET_UINFO_BY_VER_REQ, { uids = request }))
  local out = {}
  for _, info in ipairs(reply:decode(protocol.GET_UINFO_BY_VER_RES).infos or {}) do
    if info.uid and info.uid ~= 0 then
      out[info.uid] = info
    end
  end
  return out
end

--- Public profile for a single uid, or an empty table.
---
--- Best effort: a uid the server does not know, or a failed call, answers an
--- empty table instead of raising.
function M.profile(client, uid)
  if uid == nil or uid == 0 then
    return {}
  end
  local ok, known = pcall(M.profiles, client, { uid })
  if not ok then
    return {}
  end
  return known[uid] or {}
end

--- Member rows for `uids` (`Channel.GetMembers`), keyed by uid.
---
--- The row carries `role` (see `ROLE_NAMES`) and the `online` flag; a room
--- without formal members answers an empty list.
function M.member_rows(client, cid, uids)
  if #uids == 0 then
    return {}
  end
  local reply = client:route("channel.srv.mgr.get_members"):response(
    protocol.encode(protocol.GET_MEMBERS_REQ, { cid = cid, uids = uids }))
  local out = {}
  for _, row in ipairs(reply:decode(protocol.GET_MEMBERS_RES).members or {}) do
    if row.uid and row.uid ~= 0 then
      out[row.uid] = row
    end
  end
  return out
end

local function people(client, cid, live, limit)
  local owner = live.owner or 0
  local seats = {}
  for _, seat in ipairs(live.seat_users or {}) do
    if seat.uid and seat.uid ~= 0 then
      seats[seat.uid] = seat
    end
  end

  local uids, seen = {}, {}
  local online, vip = M.online_uids(client, cid, { limit = limit })
  for _, uid in ipairs(online) do
    if uid ~= 0 and not seen[uid] then
      seen[uid] = true
      uids[#uids + 1] = uid
    end
  end
  for uid in pairs(seats) do
    if not seen[uid] then
      seen[uid] = true
      uids[#uids + 1] = uid
    end
  end

  local known = M.profiles(client, uids)
  local rows = M.member_rows(client, cid, uids)
  local vip_uids = {}
  for _, uid in ipairs(vip) do
    vip_uids[uid] = true
  end

  local out = {}
  for _, uid in ipairs(uids) do
    local profile = known[uid] or {}
    local row = rows[uid] or {}
    out[#out + 1] = {
      uid = uid,
      vid = profile.vid,
      nickname = profile.nickname,
      avatar = profile.avatar,
      signature = profile.signature,
      sex = profile.sex,
      vip_level = profile.vlv,
      vip = vip_uids[uid] == true,
      role = row.role,
      role_name = M.ROLE_NAMES[row.role],
      online = row.online == nil or row.online == true,
      seat = seats[uid] and seats[uid].seat or nil,
      owner = uid == owner,
    }
  end
  return out
end

--- People currently in a channel, with profile, role and seat.
---
--- Reads `Channel.GetStatus` (owner and seats), `Channel.GetOnlines` (the uid
--- list) and then, in one call each, `Uinfo.GetUinfoByVer` for the profiles and
--- `Channel.GetMembers` for the roles. Uids that only appear on a seat are
--- kept, so a speaker missing from `GetOnlines` is not dropped.
function M.users(client, cid, opts)
  opts = opts or {}
  return people(client, cid, M.status(client, cid), opts.limit or 100)
end

-- `biz.SeatUser.status` is a bitmask in the app (`channel/base/k0`), not the
-- `biz.SeatStatus` enum: bit 1 locks the seat, 2 marks it game-ready, 4 and 8
-- close the mic and 64 freezes it.
M.SEAT_FLAGS = {
  [1] = "locked",
  [2] = "game_ready",
  [4] = "mic_off",
  [8] = "mic_forbidden",
  [64] = "frozen",
}

-- The codes the seat calls answer with, named as in the app's
-- `net.ihago.channel.srv.mgr.ECode`.
M.SEAT_ERRORS = {
  [1000] = "RATELIMIT",
  [1001] = "CHANNEL_BANNED",
  [1002] = "CHANNEL_NOT_EXISTS",
  [1003] = "NO_PERMIT",
  [1004] = "NO_ARROW",
  [1500] = "SEAT_LOCKED",
  [1501] = "SIT_DOWN_BUSY",
  [1502] = "SEAT_FULL",
  [1505] = "OTHER_PEOPLE_ON_SEAT",
  [1506] = "ON_OTHER_SEAT",
  [1508] = "PICKME_NOT_QUEUE_SEAT",
}

local function seat_flag_names(flag)
  local out = {}
  for _, bit_value in ipairs({ 1, 2, 4, 8, 64 }) do
    if bit.band(flag, bit_value) ~= 0 then
      out[#out + 1] = M.SEAT_FLAGS[bit_value]
    end
  end
  return out
end

--- Every seat of a channel, in seat order, with its lock and mic flags.
---
--- Reads `Channel.GetStatus`: each `SeatUser` carries `seat`, `uid` (empty when
--- nobody is on it) and `status`, the bitmask the app reads. A seat with the
--- lock bit is blocked; one with no uid and no lock bit is open for anyone.
function M.seat_rows(client, cid)
  local live = M.status(client, cid)
  local rows = {}
  for _, raw in ipairs(live.seat_users or {}) do
    if raw.seat and raw.seat ~= 0 then
      local flag = raw.status or 0
      local uid = raw.uid or 0
      rows[#rows + 1] = {
        seat = raw.seat,
        uid = uid ~= 0 and uid or nil,
        flags = flag,
        flag_names = seat_flag_names(flag),
        locked = bit.band(flag, 1) ~= 0,
        frozen = bit.band(flag, 64) ~= 0,
        occupied = uid ~= 0,
      }
    end
  end
  table.sort(rows, function(left, right)
    return left.seat < right.seat
  end)
  return rows
end

--- Describe the seats of a channel: total, open, blocked and occupied.
---
--- `available` lists the numbers anyone can take, `blocked` the numbers the
--- owner locked, and `occupied` the seats in use, each with the `vid` and
--- `nickname` of the account on it (from `GetUinfoByVer`).
function M.seats(client, cid, opts)
  opts = opts or {}
  local rows = M.seat_rows(client, cid)

  local uids = {}
  for _, row in ipairs(rows) do
    if row.uid then
      uids[#uids + 1] = row.uid
    end
  end
  local known = {}
  if opts.profiles ~= false and #uids > 0 then
    known = M.profiles(client, uids)
  end

  local available, blocked, occupied = {}, {}, {}
  for _, row in ipairs(rows) do
    if row.occupied then
      local profile = known[row.uid] or {}
      row.vid = profile.vid
      row.nickname = profile.nickname
      occupied[#occupied + 1] = row
    elseif row.locked then
      blocked[#blocked + 1] = row.seat
    else
      available[#available + 1] = row.seat
    end
  end

  return {
    cid = cid,
    total = #rows,
    seats = rows,
    available = available,
    blocked = blocked,
    occupied = occupied,
  }
end

--- Take `seat` (`Channel.Sitdown`); raises when the server refuses.
function M.sit(client, cid, seat)
  local reply = client:route("channel.srv.mgr.sitdown"):response(
    protocol.encode(protocol.SITDOWN_REQ, { cid = cid, seat = seat }))
  return reply:decode(protocol.SITDOWN_RES)
end

--- Try to take `seat` and report the outcome instead of raising.
---
--- `ok` says whether the server accepted. A refusal comes back with the `ECode`
--- in `code` and its name in `error` -- a locked seat answers
--- `1500 SEAT_LOCKED` -- and an accepted seat also carries the seat the server
--- granted.
function M.take_seat(client, cid, seat)
  local ok, decoded = pcall(M.sit, client, cid, seat)
  if not ok then
    local code = type(decoded) == "table" and decoded.code or nil
    return {
      ok = false,
      seat = seat,
      code = code,
      error = code and M.SEAT_ERRORS[code] or nil,
      message = type(decoded) == "table" and decoded.message or tostring(decoded),
    }
  end

  local result = decoded.result or {}
  local code = result.errcode or 0
  return {
    ok = code == 0,
    seat = decoded.seat or seat,
    code = code ~= 0 and code or nil,
    error = code ~= 0 and M.SEAT_ERRORS[code] or nil,
    message = result.errmsg,
    forbid_age = decoded.forbid_age,
  }
end

--- Leave the caller's own seat (`Channel.Standup`); returns the reply.
---
--- The app sends only the `cid`; a `uid` would ask the server to remove somebody
--- else, which a guest gets `1003 NO_PERMIT` for.
function M.stand(client, cid)
  local reply = client:route("channel.srv.mgr.standup"):response(
    protocol.encode(protocol.STANDUP_REQ, { cid = cid }))
  return reply:decode(protocol.STANDUP_RES)
end

local function merge_header(base, extra)
  local out = {}
  for key, value in pairs(base or {}) do
    out[key] = value
  end
  for key, value in pairs(extra or {}) do
    if value ~= nil and value ~= "" and value ~= 0 then
      out[key] = value
    end
  end
  return out
end

--- Describe a party from a `cid`, a `vcid`/ref or an invite link.
---
--- Resolves `ref` (so both spellings work), merges the header with the live
--- fields from `dynamic_cinfo` and returns the identity (`cid`, `name`,
--- `creator`, `owner`, `channel_type`, `vcid`), the passcode (`password`,
--- `locked`), the live `online` count, the gate fields, the `tags` and the
--- `groups` their `gid` points to.
---
--- Relationships come back too: a room (`channel_type = 2`) carries the
--- `parent` party it belongs to (from `pid`) and a party (`channel_type = 1`)
--- carries its `rooms`. `users` is the `party.users` list for this channel;
--- pass `{ users = false }`, `{ rooms = false }` or `{ limit = N }` to tune it.
--- `raw` keeps the merged `CInfo`.
---
--- The owner comes back as its `uid` plus `owner_vid` and `owner_nickname`
--- from `party.profile`, so the short id is there even when the owner is
--- offline and not in `users`.
function M.info(client, ref, opts)
  opts = opts or {}
  local header = M.resolve(client, ref)
  local cid = header and header.cid
  if cid == nil or cid == "" then
    fail(string.format("no channel for ref %q", tostring(ref)))
  end

  local ok, live = pcall(M.dynamic_cinfo, client, cid)
  if not ok then
    live = {}
  end
  local ok_status, live_status = pcall(M.status, client, cid)
  if not ok_status then
    live_status = {}
  end
  local cinfo = merge_header(header, live.cinfo)

  local tags = cinfo.tags or {}
  local groups, seen_group = {}, {}
  for _, tag in ipairs(tags) do
    local gid = tag.gid
    if gid and gid ~= "" and not seen_group[gid] then
      seen_group[gid] = true
      groups[#groups + 1] = gid
    end
  end

  local channel_type = cinfo.channel_type
  local ccute = cinfo.ccute_info or {}
  local owner_uid = cinfo.owner or live_status.owner or 0
  local owner_profile = M.profile(client, owner_uid)
  local out = {
    cid = cid,
    name = cinfo.name,
    creator = cinfo.creator,
    owner = owner_uid ~= 0 and owner_uid or nil,
    owner_vid = owner_profile.vid,
    owner_nickname = owner_profile.nickname,
    channel_type = channel_type,
    type = M.CHANNEL_TYPES[channel_type],
    pid = cinfo.pid,
    vcid = ccute.vcid,
    bulletin = cinfo.bulletin,
    avatar = cinfo.avatar,
    theme_id = cinfo.theme_id,
    version = cinfo.version,
    is_private = cinfo.is_private,
    official = cinfo.official,
    created_time = cinfo.created_time,
    update_time = cinfo.update_time,
    enter_mode = cinfo.enter_mode,
    join_mode = cinfo.join_mode,
    lock_enter_mode = cinfo.lock_enter_mode,
    password = (cinfo.password ~= "" and cinfo.password) or nil,
    locked = cinfo.password ~= nil and cinfo.password ~= "",
    online = live_status.onlines or live.online,
    tags = tags,
    groups = groups,
    parent = nil,
    rooms = nil,
    users = nil,
    raw = cinfo,
  }

  if channel_type == 2 and cinfo.pid and cinfo.pid ~= "" then
    local parent = M.cinfo(client, cinfo.pid)
    local parent_ccute = parent.ccute_info or {}
    out.parent = {
      cid = cinfo.pid,
      name = parent.name,
      channel_type = parent.channel_type,
      type = M.CHANNEL_TYPES[parent.channel_type],
      vcid = parent_ccute.vcid,
    }
  end

  if opts.rooms ~= false and channel_type == 1 then
    local listed = {}
    local listed_ok, values = pcall(M.rooms, client, cid)
    if listed_ok then
      for _, room in ipairs(values) do
        listed[#listed + 1] = {
          cid = room.cid,
          name = room.name,
          vcid = (room.ccute_info or {}).vcid,
          pid = room.pid,
        }
      end
    end
    out.rooms = listed
  end

  if opts.users ~= false then
    local ok_users, values = pcall(people, client, cid, live_status, opts.limit or 100)
    out.users = ok_users and values or {}
    if out.online == nil and out.users then
      out.online = #out.users
    end
  end

  return out
end

--- List the channels `uid` has joined (`Channel.GetUserJoined`).
---
--- Each entry is a `CInfo`, but the server fills only a few fields here (`cid`,
--- `name`); the passcode is not among them. Use the returned cids with
--- `dynamic_cinfo` when the password is what you are after.
function M.joined(client, uid, opts)
  opts = opts or {}
  local reply = client:route("channel.srv.mgr.get_user_joined"):response(
    protocol.encode(protocol.GET_USER_JOINED_REQ, {
      uid = tonumber(uid),
      return_roles = true,
      return_common_channels = true,
      sort_type = opts.sort_type or 0,
    }))
  return reply:decode(protocol.GET_USER_JOINED_RES).cinfos or {}
end

--- The channel `uid` is in right now (`Channel.GetCurrentRoomInfo`).
---
--- A uid that is in a room answers `cid`, `room_name`, `on_lines` and
--- `owner`; one that is not answers the `result` only, so `cid` is the test.
function M.current_room(client, uid)
  local reply = client:route("channel.srv.mgr.get_current_room_info"):response(
    protocol.encode(protocol.GET_CURRENT_ROOM_INFO_REQ, { uid = tonumber(uid) }))
  return reply:decode(protocol.GET_CURRENT_ROOM_INFO_RES)
end

--- Resolve a profile's short `vid` to its long `uid`.
---
--- The app shows `vid` on profiles and in share links; channel calls address
--- the account by `uid`. Returns `nil` when the `vid` is unknown.
function M.uid_from_vid(client, vid)
  local number = tonumber(vid)
  if not number then
    fail("vid is not a number")
  end
  local reply = client:route("uinfo.api.uinfo.get_uinfo_by_vid_ver"):response(
    protocol.encode(protocol.GET_UINFO_BY_VID_VER_REQ, {
      vids = { { vid = number } },
    }))
  for _, uinfo in ipairs(reply:decode(protocol.GET_UINFO_BY_VID_VER_RES).uinfos or {}) do
    if uinfo.uid and uinfo.uid ~= 0 then
      return uinfo.uid
    end
  end
  return nil
end

--- Resolve a party ref or link to its `CInfo`. Raises `{kind="party"}`.
function M.resolve(client, ref)
  local text = tostring(ref or ""):match("^%s*(.-)%s*$")
  if text == "" then
    fail("empty party reference")
  end

  if M.is_cid(text) then
    return M.cinfo(client, text)
  end

  local target = M.id_from_link(text)
  if not target and is_link(text) then
    target = M.follow_link(text) or M.parse_ref(text)
  end

  if target and M.is_cid(target) then
    return M.cinfo(client, target)
  end

  local vcid = target or text
  local body = protocol.encode(protocol.GET_CINFO_BY_VCID_REQ, { vcid = vcid })
  local reply = client:route("channel.srv.mgr.get_cinfo_by_vcid"):response(body)
  local header = reply:decode(protocol.GET_CINFO_BY_VCID_RES).cinfo
  if not header or not header.cid or header.cid == "" then
    fail(string.format("no channel for ref %q", tostring(ref)))
  end
  return header
end

--- Enter (visit) a channel by `cid`; returns the decoded `EnterRes`.
function M.enter(client, cid, fields)
  local values = { cid = cid, source = 0 }
  for key, value in pairs(fields or {}) do
    values[key] = value
  end
  local reply = client:route("channel.srv.mgr.enter"):response(
    protocol.encode(protocol.CHANNEL_ENTER_REQ, values))
  return reply:decode(protocol.CHANNEL_ENTER_RES)
end

--- Leave a channel by `cid`; returns the decoded `LeaveRes`.
function M.leave(client, cid, opts)
  opts = opts or {}
  local reply = client:route("channel.srv.mgr.leave"):response(
    protocol.encode(protocol.CHANNEL_LEAVE_REQ, {
      cid = cid,
      min_base = opts.min_base == true,
    }))
  return reply:decode(protocol.CHANNEL_LEAVE_RES)
end

--- Send a text message to a channel by `cid`; returns the created message.
---
--- `opts.cseq` overrides the client-side sequence id; `opts.nick`/`opts.avatar`
--- are what other members see next to the message (the server may override
--- them with the account's own profile).
function M.send(client, cid, text, opts)
  opts = opts or {}
  local section = protocol.encode(protocol.IMMSG_SECTION, {
    type = protocol.IM_SEC_TYPE.text,
    content = tostring(text or ""),
  })
  local values = {
    to_cid = cid,
    cseq = opts.cseq or util.rand_seq(13),
    sections = { section },
  }
  if opts.nick then
    values.nick = opts.nick
  end
  if opts.avatar then
    values.avatar = opts.avatar
  end

  local reply = client:route("channel.srv.mgr.send_msg"):response(
    protocol.encode(protocol.CHANNEL_SEND_MSG_REQ, values))
  return reply:decode(protocol.CHANNEL_SEND_MSG_RES).msg or {}
end

--- Resolve `ref` and, by default, enter the channel.
---
--- The channel is entered before returning so a party found through a link is
--- ready for `send`; entering an already-joined party is harmless. A
--- `password` (or `opts.enter_fields.password`) is forwarded to `enter`, which
--- is what a locked party needs.
function M.open_party(client, ref, opts)
  opts = opts or {}
  local header = M.resolve(client, ref)
  local cid = header.cid
  if opts.enter ~= false and cid and cid ~= "" then
    local fields = {}
    for key, value in pairs(opts.enter_fields or {}) do
      fields[key] = value
    end
    if opts.password then
      fields.password = opts.password
    end
    header.enter = M.enter(client, cid, fields)
  end
  return header
end

--- A resolved party as a model room (`model.room`).
function M.room(header)
  return model.room(header)
end

return M
