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
