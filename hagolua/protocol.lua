-- y-micro message specs, recovered from Hago 5.56.2.
--
-- Every RPC is a POST to one dispatch path; routing rides in headers
-- (`X-Ymicro-Api-Service-Name` / `X-Ymicro-Api-Method-Name`). Bodies are raw
-- protobuf, and every reply carries `common.Result` in field 1.

local proto = require("hagolua.proto")

local M = {}

M.MAGIC = 1214343023

local def = proto.define

M.HEADER = def("common.Header", function(m)
  m:add(1, "sname", "string")
  m:add(2, "seqid", "int")
  m:add(3, "code", "int")
  m:add(4, "lang", "string")
  m:add(5, "tid", "string")
  m:add(6, "roomid", "string")
  m:add(7, "method", "string")
  m:add(8, "version", "string")
  m:add(9, "msgtype", "int")
  m:add(10, "back_ground", "bool")
  m:add(11, "biz", "bytes")
  m:add(12, "extend", "bytes")
  m:add(13, "routing_key", "bytes")
  m:add(14, "gameid", "string")
end)

M.LOCALIZED_MESSAGE = def("common.LocalizedMessage", function(m)
  m:add(1, "lang", "string")
  m:add(2, "message", "string")
end)

M.DETAIL = def("common.Detail", function(m)
  m:add(1, "type_uri", "int")
  m:add(10, "localize_message", "message", { message = M.LOCALIZED_MESSAGE })
end)

M.RESULT = def("common.Result", function(m)
  m:add(1, "errcode", "int")
  m:add(2, "errmsg", "string")
  m:add(3, "magic", "int")
  m:add(10, "details", "message", { message = M.DETAIL, repeated = true })
end)

M.RESPONSE = def("common.Response", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
end)

M.INNER_V2 = def("ikxd.cproxy.InnerV2", function(m)
  m:add(1, "header", "message", { message = M.HEADER })
  m:add(2, "uri", "int")
  m:add(3, "payload", "bytes")
end)

-- Realtime frames. `ikxd.cproxy.CProxy` carries the routing header, the uri
-- and one typed body; the body's field number is the uri value itself, so the
-- envelope is uniform and a caller can read an unknown body as raw bytes.
M.CPROXY = def("ikxd.cproxy.CProxy", function(m)
  m:add(1, "header", "message", { message = M.HEADER })
  m:add(2, "uri", "int")
  for uri = 11, 18 do
    m:add(uri, "p" .. uri, "bytes")
  end
end)

M.TOAST_NOTIFY = def("ikxd.cproxy.ToastNotify", function(m)
  m:add(1, "msg", "string")
  m:add(2, "logout", "bool")
  m:add(3, "multi_app", "bool")
  m:add(4, "toast", "string")
  m:add(5, "reason", "int")
end)

M.JOIN_ROOM_REQ = def("ikxd.cproxy.JoinRoomReq", function(m)
  m:add(1, "room_id", "string")
end)

M.JOIN_ROOM_RES = def("ikxd.cproxy.JoinRoomRes", function(m)
  m:add(1, "room_id", "string")
end)

M.LEAVE_ROOM_REQ = def("ikxd.cproxy.LeaveRoomReq", function(m)
  m:add(1, "room_id", "string")
end)

M.LEAVE_ROOM_RES = def("ikxd.cproxy.LeaveRoomRes", function(m)
  m:add(1, "room_id", "string")
end)

M.HEARTBEAT_REQ = def("ikxd.cproxy.HeartbeatReq", function(m)
  m:add(1, "game_id", "string")
  m:add(2, "changed", "bool")
  m:add(3, "back_ground", "bool")
end)

M.HEARTBEAT_RES = def("ikxd.cproxy.HeartbeatRes", function(m)
  m:add(1, "next", "int")
  m:add(2, "timestamp", "int")
end)

M.PROBE_NOTIFY = def("ikxd.cproxy.ProbeNotify", function(m)
  m:add(1, "ts", "int")
end)

M.PROBE_REQ = def("ikxd.cproxy.ProbeReq", function(m)
  m:add(1, "ts", "int")
end)

-- Uri values are also the CProxy field numbers.
M.CPROXY_URI = {
  none = 0,
  toast_notify = 11,
  join_room_req = 12,
  join_room_res = 13,
  leave_room_req = 14,
  leave_room_res = 15,
  heartbeat_req = 16,
  heartbeat_res = 17,
  probe_notify = 18,
}

M.CPROXY_SNAME = "ikxd_cproxy_d"

M.WS_CLOSE = {
  none = 0,
  kick_off = 4000,
  disconnect = 4001,
  banned = 4002,
  version_not_supported = 4003,
  multi_app = 4004,
  forbidden_login_testenv = 4010,
  token_invalid = 4101,
  token_not_authorized = 4102,
}

M.IMMSG_SECTION = def("biz.IMMsgSection", function(m)
  m:add(1, "type", "int")
  m:add(2, "color", "string")
  m:add(3, "content", "string")
  m:add(4, "extention", "string")
  m:add(5, "jump", "string")
  m:add(6, "trans", "string")
  m:add(7, "link_security_level", "bytes")
end)

M.CCUTE_INFO = def("biz.CCuteInfo", function(m)
  m:add(1, "vcid", "string")
  m:add(2, "ovcid", "string")
end)

M.CINFO = def("biz.CInfo", function(m)
  m:add(1, "cid", "string")
  m:add(3, "creator", "int")
  m:add(5, "name", "string")
  m:add(6, "bulletin", "string")
  m:add(11, "ccute_info", "message", { message = M.CCUTE_INFO })
  m:add(12, "channel_type", "int")
  m:add(43, "avatar", "string")
end)

M.IMMSG_ITEM = def("biz.IMMsgItem", function(m)
  m:add(1, "msgid", "string")
  m:add(2, "flags", "int")
  m:add(3, "ts", "int")
  m:add(5, "role", "int")
  m:add(7, "sections", "message", { message = M.IMMSG_SECTION, repeated = true })
  m:add(8, "seqid", "int")
  m:add(9, "cseq", "string")
  m:add(10, "to_uids", "int", { repeated = true })
  m:add(13, "remark", "string")
  m:add(14, "title", "int")
end)

M.GET_CINFO_REQ = def("net.ihago.channel.srv.mgr.GetCInfoReq", function(m)
  m:add(1, "cid", "string")
end)

M.CHANNEL_INFO_RES = def("net.ihago.channel.srv.mgr.GetCInfoRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfo", "message", { message = M.CINFO })
  m:add(16, "my_role", "int")
end)

M.MY_JOINED_RES = def("net.ihago.channel.srv.mgr.GetMyJoinedRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfos", "message", { message = M.CINFO, repeated = true })
end)

M.CHANNEL_SEND_MSG_REQ = def("net.ihago.channel.srv.mgr.SendMsgReq", function(m)
  m:add(1, "to_uid", "int")
  m:add(2, "to_cid", "string")
  m:add(3, "cseq", "string")
  m:add(4, "sections", "message", { message = M.IMMSG_SECTION, repeated = true })
  m:add(5, "nick", "string")
  m:add(6, "avatar", "string")
  m:add(7, "to_uids", "int", { repeated = true })
  m:add(8, "source", "string")
  m:add(9, "robot_ins", "bytes")
  m:add(10, "ack_msg_id", "string")
end)

M.CHANNEL_SEND_MSG_RES = def("net.ihago.channel.srv.mgr.SendMsgRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "msg", "message", { message = M.IMMSG_ITEM })
end)

M.GET_CINFO_BY_VCID_REQ = def("net.ihago.channel.srv.mgr.GetCinfoByVCIDReq", function(m)
  m:add(1, "vcid", "string")
end)

M.GET_CINFO_BY_VCID_RES = def("net.ihago.channel.srv.mgr.GetCinfoByVCIDRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfo", "message", { message = M.CINFO })
end)

M.CHANNEL_ENTER_REQ = def("net.ihago.channel.srv.mgr.EnterReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "source", "int")
  m:add(10, "password", "string")
  m:add(11, "enter_token", "string")
  m:add(30, "rejoin", "bool")
end)

M.CHANNEL_ENTER_RES = def("net.ihago.channel.srv.mgr.EnterRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfo", "message", { message = M.CINFO })
  m:add(13, "onlines", "int")
end)

M.GROUP_SEND_MSG_REQ = def("net.ihago.im.srv.limited.SendMsgReq", function(m)
  m:add(1, "group_type", "int")
  m:add(2, "group_id", "string")
  m:add(11, "seq_id", "string")
  m:add(12, "sections", "message", { message = M.IMMSG_SECTION, repeated = true })
  m:add(20, "nick", "string")
  m:add(21, "avatar", "string")
end)

M.GROUP_SEND_MSG_RES = def("net.ihago.im.srv.limited.SendMsgRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "msg", "message", { message = M.IMMSG_ITEM })
end)

M.IM_SEC_TYPE = {
  none = 0, text = 1, image = 2, audio = 3, video = 4, music = 5, activity = 6,
}

M.GROUP_TYPE = { none = 0, game = 1 }

M.YMICRO_SERVICE_HEADER = "X-Ymicro-Api-Service-Name"
M.YMICRO_METHOD_HEADER = "X-Ymicro-Api-Method-Name"
M.AUTH_HEADER = "X-Auth-Token"
M.PROTO_CONTENT_TYPE = "application/proto"

--- Decode `common.Result` (field 1) from any reply body.
function M.result_of(body)
  if not body or #body == 0 then
    return {}
  end
  local decoded = proto.decode(M.RESPONSE, body)
  return decoded.result or {}
end

--- Success means `errcode == 0` and the reply magic matches.
function M.is_ok(body)
  local result = M.result_of(body)
  return (result.errcode or 0) == 0 and (result.magic or 0) == M.MAGIC
end

function M.encode(spec, values)
  return proto.encode(spec, values)
end

function M.decode(spec, body)
  return proto.decode(spec, body)
end

return M
