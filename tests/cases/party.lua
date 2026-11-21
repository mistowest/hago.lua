-- Parties: reference parsing and the resolve/enter/send calls (stubbed client).

local hago = require("hagolua")
local party = hago.party
local protocol = hago.protocol

local CID = "C_1234_V2_br_5678_br"
local CID_V1 = "C_1234_V1_br_5678_br"
local ROOM_CID = "C_5678_V2_br_9999_br"

--- Reply object with the same `:decode` the real one has.
local function reply_for(spec, values)
  local body = protocol.encode(spec, values)
  return {
    body = body,
    decode = function(_, target)
      return protocol.decode(target, body)
    end,
  }
end

--- Client stub: `route(key):response(body)` goes to `handlers[key]`.
local function client_with(handlers)
  local calls = {}
  local client = {}
  function client:route(key)
    return {
      response = function(_, body)
        calls[#calls + 1] = { key = key, body = body }
        local handler = handlers[key]
        if not handler then
          error({ kind = "api", code = 1, message = "no handler for " .. key }, 0)
        end
        return handler(body)
      end,
    }
  end
  client.calls = calls
  return client
end

local function by_vcid(header)
  return client_with({
    ["channel.srv.mgr.get_cinfo_by_vcid"] = function(body)
      local req = protocol.decode(protocol.GET_CINFO_BY_VCID_REQ, body)
      if header and req.vcid == "good" then
        return reply_for(protocol.GET_CINFO_BY_VCID_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = header,
        })
      end
      return reply_for(protocol.GET_CINFO_BY_VCID_RES, {
        result = { errcode = 0, magic = protocol.MAGIC },
        cinfo = { cid = "" },
      })
    end,
  })
end

local function by_cid(header)
  return client_with({
    ["channel.srv.mgr.get_c_info"] = function()
      return reply_for(protocol.CHANNEL_INFO_RES, {
        result = { errcode = 0, magic = protocol.MAGIC },
        cinfo = header,
      })
    end,
  })
end

return {
  ["canonical ids are recognised"] = function(t)
    t.equal(party.is_cid(CID), true)
    t.equal(party.is_cid(CID_V1), true)
    t.equal(party.is_cid("C_1_V2"), false)
    t.equal(party.is_cid("C_123_V3"), false)
    t.equal(party.is_cid("abc123"), false)
    t.equal(party.is_cid("https://example.invalid/d/abc123"), false)
    t.equal(party.is_cid(""), false)
    t.equal(party.is_cid(nil), false)
  end,

  ["ids are read out of invite links"] = function(t)
    t.equal(party.id_from_link("https://example.invalid/d/x?roomId=" .. CID), CID)
    t.equal(party.id_from_link("https://example.invalid/d/x?roomid=abc"), "abc")
    t.equal(party.id_from_link("https://example.invalid/d/x?vcid=abc"), "abc")
    t.equal(party.id_from_link("https://example.invalid/d/x?cid=abc"), "abc")
    t.equal(party.id_from_link("https://example.invalid/d/x?roomId=abc&from=share"), "abc")
    t.equal(party.id_from_link("https://example.invalid/d/abc"), nil)
    t.equal(party.id_from_link("abc"), nil)
  end,

  ["query values are decoded"] = function(t)
    t.equal(party.id_from_link("https://example.invalid/?roomId=a%20b"), "a b")
  end,

  ["references are reduced to something resolvable"] = function(t)
    t.equal(party.parse_ref(CID), CID)
    t.equal(party.parse_ref("abc123"), "abc123")
    t.equal(party.parse_ref(" https://example.invalid/d/x?roomId=" .. CID .. " "), CID)
    t.equal(party.parse_ref("https://example.invalid/d/abc123"), "abc123")
    t.equal(party.parse_ref("/d/abc123"), "abc123")
    t.equal(party.parse_ref("https://example.invalid/d/abc123?from=share"), "abc123")
  end,

  ["an empty reference fails"] = function(t)
    t.fail(function()
      party.parse_ref("   ")
    end, "empty party reference")
    t.fail(function()
      party.resolve(client_with({}), "")
    end, "empty party reference")
  end,

  ["a ref resolves through GetCinfoByVCID"] = function(t)
    local header = { cid = CID, name = "party" }
    local client = by_vcid(header)
    t.same(party.resolve(client, "good"), header)
    t.equal(client.calls[1].key, "channel.srv.mgr.get_cinfo_by_vcid")
  end,

  ["a cid resolves through GetCInfo"] = function(t)
    local header = { cid = CID, name = "party" }
    local client = by_cid(header)
    t.same(party.resolve(client, CID), header)
    t.equal(client.calls[1].key, "channel.srv.mgr.get_c_info")
  end,

  ["an unresolvable ref fails as a party error"] = function(t)
    local client = by_vcid(nil)
    local ok, err = pcall(party.resolve, client, "nope")
    t.equal(ok, false)
    t.equal(err.kind, "party")
  end,

  ["GetCInfo is best effort"] = function(t)
    local client = client_with({}) -- every call fails
    t.same(party.cinfo(client, CID), { cid = CID })
  end,

  ["entering sends the cid"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.enter"] = function(body)
        local req = protocol.decode(protocol.CHANNEL_ENTER_REQ, body)
        return reply_for(protocol.CHANNEL_ENTER_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = req.cid },
          onlines = 7,
        })
      end,
    })
    local decoded = party.enter(client, CID, { rejoin = true })
    t.equal(decoded.onlines, 7)
    local req = protocol.decode(protocol.CHANNEL_ENTER_REQ, client.calls[1].body)
    t.equal(req.cid, CID)
    t.equal(req.rejoin, true)
  end,

  ["sending builds a text section"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.send_msg"] = function(body)
        local req = protocol.decode(protocol.CHANNEL_SEND_MSG_REQ, body)
        return reply_for(protocol.CHANNEL_SEND_MSG_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          msg = {
            msgid = "m-1",
            ts = 1758000000000,
            sections = { { type = protocol.IM_SEC_TYPE.text, content = "hello" } },
          },
        })
      end,
    })

    local message = party.send(client, CID, "hello", { cseq = "abc", nick = "me" })
    t.equal(message.msgid, "m-1")

    local req = protocol.decode(protocol.CHANNEL_SEND_MSG_REQ, client.calls[1].body)
    t.equal(req.to_cid, CID)
    t.equal(req.cseq, "abc")
    t.equal(req.nick, "me")
    t.equal(#req.sections, 1)
    local section = req.sections[1] -- the decoder already expanded it
    t.equal(section.type, protocol.IM_SEC_TYPE.text)
    t.equal(section.content, "hello")
  end,

  ["sending generates a cseq when none is given"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.send_msg"] = function()
        return reply_for(protocol.CHANNEL_SEND_MSG_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
        })
      end,
    })
    party.send(client, CID, "hi")
    local req = protocol.decode(protocol.CHANNEL_SEND_MSG_REQ, client.calls[1].body)
    t.equal(#req.cseq, 13)
  end,

  ["open_party resolves and enters by default"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_c_info"] = function()
        return reply_for(protocol.CHANNEL_INFO_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID },
        })
      end,
      ["channel.srv.mgr.enter"] = function()
        return reply_for(protocol.CHANNEL_ENTER_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID },
        })
      end,
    })
    local header = party.open_party(client, CID)
    t.equal(header.cid, CID)
    t.ok(header.enter ~= nil, "enter result")
    t.equal(#client.calls, 2)
  end,

  ["open_party can skip entering"] = function(t)
    local client = by_cid({ cid = CID })
    local header = party.open_party(client, CID, { enter = false })
    t.equal(header.cid, CID)
    t.equal(header.enter, nil)
    t.equal(#client.calls, 1)
  end,

  ["CInfo carries the password on tag 22"] = function(t)
    local body = protocol.encode(protocol.CINFO, { cid = CID, password = "1234" })
    t.ok(body:find(string.char(0xB2, 0x01, 0x04) .. "1234", 1, true) ~= nil,
      "tag 22 length-delimited")
    t.equal(protocol.decode(protocol.CINFO, body).password, "1234")
  end,

  ["GetCInfoDynamic asks for the header and the online count"] = function(t)
    local body = protocol.encode(protocol.GET_CINFO_DYNAMIC_REQ,
      { cid = CID, get_online = true })
    t.same(protocol.decode(protocol.GET_CINFO_DYNAMIC_REQ, body),
      { cid = CID, get_online = true })
  end,

  ["GetCInfoDynamic decodes the password and the online count"] = function(t)
    local cinfo = protocol.encode(protocol.CINFO, { cid = CID, password = "1234" })
    local body = protocol.encode(protocol.GET_CINFO_DYNAMIC_RES, {
      result = { magic = protocol.MAGIC },
      cinfo = cinfo,
      online = 5,
    })
    local decoded = protocol.decode(protocol.GET_CINFO_DYNAMIC_RES, body)
    t.equal(decoded.cinfo.password, "1234")
    t.equal(decoded.online, 5)
  end,

  ["password reads GetCInfoDynamic"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_c_info_dynamic"] = function(body)
        local req = protocol.decode(protocol.GET_CINFO_DYNAMIC_REQ, body)
        t.equal(req.cid, CID)
        t.equal(req.get_online, true)
        return reply_for(protocol.GET_CINFO_DYNAMIC_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID, password = "1234" },
          online = 5,
        })
      end,
    })
    t.equal(party.password(client, CID), "1234")
    t.equal(party.dynamic_cinfo(client, CID).online, 5)
  end,

  ["an open party has no password"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_c_info_dynamic"] = function()
        return reply_for(protocol.GET_CINFO_DYNAMIC_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID },
        })
      end,
    })
    t.equal(party.password(client, CID), nil)
  end,

  ["joined carries the uid and decodes the cinfos"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_user_joined"] = function(body)
        local req = protocol.decode(protocol.GET_USER_JOINED_REQ, body)
        t.equal(req.uid, 42)
        t.equal(req.return_roles, true)
        t.equal(req.return_common_channels, true)
        return reply_for(protocol.GET_USER_JOINED_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfos = { { cid = CID, name = "party" } },
        })
      end,
    })
    local cinfos = party.joined(client, "42")
    t.equal(cinfos[1].cid, CID)
  end,

  ["leave sends the cid and min_base"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.leave"] = function(body)
        local req = protocol.decode(protocol.CHANNEL_LEAVE_REQ, body)
        t.equal(req.cid, CID)
        t.equal(req.min_base, true)
        return reply_for(protocol.CHANNEL_LEAVE_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          join_count = 2,
        })
      end,
    })
    t.equal(party.leave(client, CID, { min_base = true }).join_count, 2)
    local req = protocol.decode(protocol.CHANNEL_LEAVE_REQ, client.calls[1].body)
    t.equal(req.cid, CID)
  end,

  ["uid_from_vid decodes the uid for a vid"] = function(t)
    local client = client_with({
      ["uinfo.api.uinfo.get_uinfo_by_vid_ver"] = function(body)
        local req = protocol.decode(protocol.GET_UINFO_BY_VID_VER_REQ, body)
        t.equal(req.vids[1].vid, 7)
        return reply_for(protocol.GET_UINFO_BY_VID_VER_RES, {
          uinfos = { { uid = 17200000000, vid = 7, nickname = "Test" } },
        })
      end,
    })
    t.equal(party.uid_from_vid(client, 7), 17200000000)
    t.equal(party.uid_from_vid(client, "7"), 17200000000)
  end,

  ["uid_from_vid returns nothing for an unknown vid"] = function(t)
    local client = client_with({
      ["uinfo.api.uinfo.get_uinfo_by_vid_ver"] = function()
        return reply_for(protocol.GET_UINFO_BY_VID_VER_RES, { uinfos = {} })
      end,
    })
    t.equal(party.uid_from_vid(client, 7), nil)
  end,

  ["open_party forwards a password to Enter"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_c_info"] = function()
        return reply_for(protocol.CHANNEL_INFO_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID, password = "1234" },
        })
      end,
      ["channel.srv.mgr.enter"] = function(body)
        local req = protocol.decode(protocol.CHANNEL_ENTER_REQ, body)
        t.equal(req.cid, CID)
        t.equal(req.password, "1234")
        return reply_for(protocol.CHANNEL_ENTER_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID },
        })
      end,
    })
    local header = party.open_party(client, CID, { password = "1234" })
    t.equal(header.cid, CID)
    t.ok(header.enter ~= nil, "enter result")
  end,

  ["info accepts a cid and merges the live fields"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_c_info"] = function()
        return reply_for(protocol.CHANNEL_INFO_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID, name = "Test Party", channel_type = 1 },
        })
      end,
      ["channel.srv.mgr.get_c_info_dynamic"] = function()
        return reply_for(protocol.GET_CINFO_DYNAMIC_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = {
            cid = CID,
            name = "Test Party",
            channel_type = 1,
            password = "1234",
          },
          online = 12,
        })
      end,
      ["channel.srv.mgr.get_c_info_list"] = function()
        return reply_for(protocol.GET_CINFO_LIST_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfos = {
            { cid = ROOM_CID, name = "Test Room", channel_type = 2,
              ccute_info = { vcid = "room1" } },
            { cid = "C_2_V2_br_3_br", name = "Nested Party", channel_type = 1 },
          },
        })
      end,
      ["channel.srv.mgr.get_status"] = function()
        return reply_for(protocol.GET_STATUS_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          status = { { cid = CID, onlines = 12, owner = 42 } },
        })
      end,
      ["uinfo.api.uinfo.get_uinfo_by_ver"] = function()
        return reply_for(protocol.GET_UINFO_BY_VER_RES, {
          infos = { { uid = 42, vid = 99, nickname = "Owner" } },
        })
      end,
    })
    local info = party.info(client, CID, { users = false })
    t.equal(info.cid, CID)
    t.equal(info.name, "Test Party")
    t.equal(info.type, "party")
    t.equal(info.owner, 42)
    t.equal(info.owner_vid, 99)
    t.equal(info.owner_nickname, "Owner")
    t.equal(info.password, "1234")
    t.equal(info.locked, true)
    t.equal(info.online, 12)
    t.equal(#info.rooms, 1)
    t.equal(info.rooms[1].cid, ROOM_CID)
    t.equal(info.rooms[1].vcid, "room1")
  end,

  ["info accepts a ref and names the parent party of a room"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_cinfo_by_vcid"] = function()
        return reply_for(protocol.GET_CINFO_BY_VCID_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = ROOM_CID, name = "Test Room", channel_type = 2,
                    pid = CID, ccute_info = { vcid = "good" } },
        })
      end,
      ["channel.srv.mgr.get_c_info_dynamic"] = function()
        return reply_for(protocol.GET_CINFO_DYNAMIC_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = ROOM_CID, name = "Test Room", channel_type = 2,
                    pid = CID },
          online = 4,
        })
      end,
      ["channel.srv.mgr.get_c_info"] = function()
        return reply_for(protocol.CHANNEL_INFO_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cinfo = { cid = CID, name = "Test Party", channel_type = 1,
                    ccute_info = { vcid = "party1" } },
        })
      end,
      ["channel.srv.mgr.get_status"] = function()
        return reply_for(protocol.GET_STATUS_RES, {
          status = { { cid = ROOM_CID, onlines = 4, owner = 42 } },
        })
      end,
    })
    local info = party.info(client, "good", { users = false })
    t.equal(info.cid, ROOM_CID)
    t.equal(info.vcid, "good")
    t.equal(info.type, "room")
    t.equal(info.parent.cid, CID)
    t.equal(info.parent.name, "Test Party")
    t.equal(info.parent.type, "party")
    t.equal(info.parent.vcid, "party1")
  end,

  ["info lists the online users with profile, role and seat"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_c_info"] = function()
        return reply_for(protocol.CHANNEL_INFO_RES, {
          cinfo = { cid = ROOM_CID, name = "Test Room", channel_type = 2,
                    pid = CID },
        })
      end,
      ["channel.srv.mgr.get_c_info_dynamic"] = function()
        return reply_for(protocol.GET_CINFO_DYNAMIC_RES, { cinfo = {} })
      end,
      ["channel.srv.mgr.get_status"] = function()
        return reply_for(protocol.GET_STATUS_RES, {
          status = { {
            cid = ROOM_CID,
            onlines = 2,
            owner = 555,
            seat_users = { { seat = 1, uid = 777, status = 1 } },
          } },
        })
      end,
      ["channel.srv.mgr.get_onlines"] = function()
        return reply_for(protocol.GET_ONLINES_RES, { uids = { 555 } })
      end,
      ["uinfo.api.uinfo.get_uinfo_by_ver"] = function()
        return reply_for(protocol.GET_UINFO_BY_VER_RES, {
          infos = {
            { uid = 555, vid = 11, nickname = "Owner" },
            { uid = 777, vid = 22, nickname = "Speaker" },
          },
        })
      end,
      ["channel.srv.mgr.get_members"] = function()
        return reply_for(protocol.GET_MEMBERS_RES, {
          members = {
            { uid = 555, role = 15, online = true },
            { uid = 777, role = 5, online = true },
          },
        })
      end,
    })
    local users = party.users(client, ROOM_CID)
    t.equal(#users, 2)
    t.equal(users[1].uid, 555)
    t.equal(users[1].nickname, "Owner")
    t.equal(users[1].role_name, "owner")
    t.equal(users[1].owner, true)
    t.equal(users[1].seat, nil)
    t.equal(users[2].uid, 777)
    t.equal(users[2].role_name, "member")
    t.equal(users[2].seat, 1)
  end,

  ["seats partitions the map into open, blocked and occupied"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_status"] = function()
        return reply_for(protocol.GET_STATUS_RES, {
          status = { {
            cid = ROOM_CID,
            owner = 555,
            seat_users = {
              { seat = 1, uid = 777 },
              { seat = 2, status = 1 },
              { seat = 3 },
              { seat = 4, status = 65 },
            },
          } },
        })
      end,
      ["uinfo.api.uinfo.get_uinfo_by_ver"] = function()
        return reply_for(protocol.GET_UINFO_BY_VER_RES, {
          infos = { { uid = 777, vid = 22, nickname = "Speaker" } },
        })
      end,
    })
    local data = party.seats(client, ROOM_CID)
    t.equal(data.total, 4)
    t.equal(#data.available, 1)
    t.equal(data.available[1], 3)
    t.equal(#data.blocked, 2)
    t.equal(data.blocked[1], 2)
    t.equal(data.blocked[2], 4)
    t.equal(#data.occupied, 1)
    t.equal(data.occupied[1].seat, 1)
    t.equal(data.occupied[1].uid, 777)
    t.equal(data.occupied[1].nickname, "Speaker")
    t.equal(data.occupied[1].vid, 22)

    local rows = party.seat_rows(client, ROOM_CID)
    t.equal(#rows[3].flag_names, 0)
    t.equal(rows[4].flag_names[1], "locked")
    t.equal(rows[4].flag_names[2], "frozen")
    t.equal(rows[4].locked, true)
    t.equal(rows[4].frozen, true)
  end,

  ["seat_rows marks a locked seat and an open one"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_status"] = function()
        return reply_for(protocol.GET_STATUS_RES, {
          status = { { seat_users = {
            { seat = 1, status = 1 },
            { seat = 2 },
          } } },
        })
      end,
    })
    local rows = party.seat_rows(client, ROOM_CID)
    t.equal(rows[1].locked, true)
    t.equal(rows[1].occupied, false)
    t.equal(rows[2].locked, false)
    t.equal(rows[2].occupied, false)
  end,

  ["sit sends the cid and the seat"] = function(t)
    local seen
    local client = client_with({
      ["channel.srv.mgr.sitdown"] = function(body)
        seen = protocol.decode(protocol.SITDOWN_REQ, body)
        return reply_for(protocol.SITDOWN_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          seat = 5,
        })
      end,
    })
    local decoded = party.sit(client, ROOM_CID, 5)
    t.equal(seen.cid, ROOM_CID)
    t.equal(seen.seat, 5)
    t.equal(decoded.seat, 5)
  end,

  ["take_seat reports a locked seat instead of raising"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.sitdown"] = function()
        error({ kind = "api", code = 1500, message = "" }, 0)
      end,
    })
    local outcome = party.take_seat(client, ROOM_CID, 2)
    t.equal(outcome.ok, false)
    t.equal(outcome.seat, 2)
    t.equal(outcome.code, 1500)
    t.equal(outcome.error, "SEAT_LOCKED")
  end,

  ["take_seat reports the seat the server granted"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.sitdown"] = function()
        return reply_for(protocol.SITDOWN_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          seat = 5,
        })
      end,
    })
    local outcome = party.take_seat(client, ROOM_CID, 5)
    t.equal(outcome.ok, true)
    t.equal(outcome.seat, 5)
    t.equal(outcome.code, nil)
  end,

  ["stand sends only the cid"] = function(t)
    local seen
    local client = client_with({
      ["channel.srv.mgr.standup"] = function(body)
        seen = protocol.decode(protocol.STANDUP_REQ, body)
        return reply_for(protocol.STANDUP_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
        })
      end,
    })
    party.stand(client, ROOM_CID)
    t.equal(seen.cid, ROOM_CID)
    t.equal(seen.uid, nil)
  end,

  ["current_room sends the uid and reads the room"] = function(t)
    local seen
    local client = client_with({
      ["channel.srv.mgr.get_current_room_info"] = function(body)
        seen = protocol.decode(protocol.GET_CURRENT_ROOM_INFO_REQ, body)
        return reply_for(protocol.GET_CURRENT_ROOM_INFO_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
          cid = ROOM_CID,
          room_name = "Boa noite",
          on_lines = 4,
          owner = 7,
          is_video = true,
        })
      end,
    })
    local room = party.current_room(client, 42)
    t.equal(seen.uid, 42, "uid on the request")
    t.equal(room.cid, ROOM_CID, "cid")
    t.equal(room.room_name, "Boa noite", "name")
    t.equal(room.on_lines, 4, "online")
    t.equal(room.owner, 7, "owner")
    t.equal(room.is_video, true, "video")
  end,

  ["current_room answers without a cid when the uid is idle"] = function(t)
    local client = client_with({
      ["channel.srv.mgr.get_current_room_info"] = function()
        return reply_for(protocol.GET_CURRENT_ROOM_INFO_RES, {
          result = { errcode = 0, magic = protocol.MAGIC },
        })
      end,
    })
    local room = party.current_room(client, 42)
    t.equal(room.cid, nil, "no cid")
    t.equal(room.result.magic, protocol.MAGIC, "still a success")
  end,
}
