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

-- common.Page -- pagination envelope used by member listings.
M.PAGE = def("common.Page", function(m)
  m:add(1, "snap", "int")
  m:add(2, "offset", "int")
  m:add(3, "limit", "int")
  m:add(4, "total", "int")
end)

-- biz.ChannelMember -- one row of a member list.
M.CHANNEL_MEMBER = def("biz.ChannelMember", function(m)
  m:add(1, "uid", "int")
  m:add(2, "role", "int")
  m:add(3, "online", "bool")
  m:add(9, "msg_receive_mode", "int")
  m:add(10, "inviter", "int")
  m:add(11, "source", "int")
  m:add(12, "time", "int")
  m:add(13, "remark", "string")
  m:add(14, "title", "int")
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

-- biz.CInfo -- a channel/party header. Only the fields a client needs.
-- `password` (tag 22) is the plain party passcode; `GetCInfo` leaves it empty,
-- `GetCInfoDynamic` fills it.
-- biz.Tag -- a channel tag. `gid` links the tag to the group it belongs to.
M.TAG = def("net.ihago.base.tag.Tag", function(m)
  m:add(1, "tid", "string")
  m:add(2, "topic_id", "string")
  m:add(10, "text", "string")
  m:add(28, "type", "int")
  m:add(30, "gid", "string")
end)

M.CINFO = def("biz.CInfo", function(m)
  m:add(1, "cid", "string")
  m:add(2, "pid", "string")
  m:add(3, "creator", "int")
  m:add(4, "owner", "int")
  m:add(5, "name", "string")
  m:add(6, "bulletin", "string")
  m:add(10, "created_time", "int")
  m:add(11, "ccute_info", "message", { message = M.CCUTE_INFO })
  m:add(12, "channel_type", "int")
  m:add(13, "update_time", "int")
  m:add(20, "is_private", "bool")
  m:add(21, "official", "bool")
  m:add(22, "password", "string")
  m:add(30, "speak_mode", "int")
  m:add(31, "enter_mode", "int")
  m:add(32, "join_mode", "int")
  m:add(42, "tags", "message", { message = M.TAG, repeated = true })
  m:add(43, "avatar", "string")
  m:add(44, "version", "int")
  m:add(70, "lock_enter_mode", "int")
  m:add(116, "theme_id", "string")
end)

-- net.ihago.channel.srv.mgr.ShowInfo -- the creation/show card a party is
-- opened with. The app builds it while creating a channel and forwards it in
-- `EnterReq.show_info`; it repeats the gate fields (`enter_mode`,
-- `lock_enter_mode`, `private_`) and the room identity.
M.PLUGIN_INFO = def("biz.PluginInfo", function(m)
  m:add(1, "type", "int")
  m:add(2, "pid", "string")
  m:add(3, "ver", "int")
  m:add(4, "templ", "int")
  m:add(10, "ctx", "string")
  m:add(11, "ext", "string")
end)

M.SHOW_INFO = def("net.ihago.channel.srv.mgr.ShowInfo", function(m)
  m:add(1, "show_type", "int")
  m:add(2, "name", "string")
  m:add(3, "plugin_info", "message", { message = M.PLUGIN_INFO })
  m:add(4, "enter_mode", "int")
  m:add(5, "channel_cid", "string")
  m:add(6, "room_cid", "string")
  m:add(7, "private_", "bool")
  m:add(8, "lock_enter_mode", "int")
  m:add(9, "password", "string")
  m:add(10, "room_avatar", "string")
  m:add(13, "seat_pattern", "int")
  m:add(14, "new_seat_pattern", "int")
  m:add(16, "not_show_in_public", "bool")
  m:add(17, "is_dynamic_room_avatar", "bool")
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

-- net.ihago.channel.srv.mgr.GetCInfoReq -- channel header by canonical id.
-- `selector` (tag 2) is a field mask: the server only fills the `CInfo` fields
-- listed in it, and `password` (tag 22) is one of them.
M.GET_CINFO_REQ = def("net.ihago.channel.srv.mgr.GetCInfoReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "selector", "message", { message = M.CINFO })
  m:add(3, "ret_top_online", "bool")
  m:add(4, "ret_top_party_bg", "bool")
  m:add(5, "return_roles", "bool")
  m:add(6, "return_my_role", "bool")
  m:add(7, "return_bgi_audit_active", "bool")
  m:add(8, "return_mod_room_avatar", "bool")
end)

M.CHANNEL_INFO_RES = def("net.ihago.channel.srv.mgr.GetCInfoRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfo", "message", { message = M.CINFO })
  m:add(16, "my_role", "int")
end)

-- net.ihago.channel.srv.mgr.GetCInfoDynamicReq -- channel header plus live
-- counts. Unlike `GetCInfo`, it answers with `CInfo.password` filled in.
M.GET_CINFO_DYNAMIC_REQ = def("net.ihago.channel.srv.mgr.GetCInfoDynamicReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "selector", "message", { message = M.CINFO })
  m:add(3, "get_online", "bool")
  m:add(4, "uids", "int", { repeated = true })
end)

M.GET_CINFO_DYNAMIC_RES = def("net.ihago.channel.srv.mgr.GetCInfoDynamicRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfo", "message", { message = M.CINFO })
  m:add(11, "online", "int")
  m:add(12, "uids", "int", { repeated = true })
end)

-- net.ihago.channel.srv.mgr.GetCInfoListReq -- channel headers by cid/pid or
-- selector. This is what the app uses to fill a party list, and its `CInfo`
-- entries also come back with `password` filled in.
M.GET_CINFO_LIST_REQ = def("net.ihago.channel.srv.mgr.GetCInfoListReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "pid", "string")
  m:add(3, "selector", "message", { message = M.CINFO })
  m:add(4, "return_roles", "bool")
end)

M.GET_CINFO_LIST_RES = def("net.ihago.channel.srv.mgr.GetCInfoListRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfos", "message", { message = M.CINFO, repeated = true })
  m:add(11, "dynamics", "bytes", { repeated = true })
  m:add(13, "party_background", "bytes")
end)

-- net.ihago.channel.srv.mgr.GetUserJoinedReq -- channels a user has joined.
M.GET_USER_JOINED_REQ = def("net.ihago.channel.srv.mgr.GetUserJoinedReq", function(m)
  m:add(1, "selector", "message", { message = M.CINFO })
  m:add(2, "uid", "int")
  m:add(3, "return_roles", "bool")
  m:add(4, "return_common_channels", "bool")
  m:add(5, "sort_type", "int")
end)

M.GET_USER_JOINED_RES = def("net.ihago.channel.srv.mgr.GetUserJoinedRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfos", "message", { message = M.CINFO, repeated = true })
  m:add(11, "channel_members", "bytes", { repeated = true })
  m:add(12, "role_count", "int", { repeated = true })
  m:add(13, "role_limit", "int", { repeated = true })
  m:add(14, "is_video_anchor", "bool", { repeated = true })
  m:add(15, "is_common_channels", "bool", { repeated = true })
end)

M.MY_JOINED_RES = def("net.ihago.channel.srv.mgr.GetMyJoinedRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfos", "message", { message = M.CINFO, repeated = true })
end)

-- biz.Vid -- a profile's short, user-facing id (`vid`). Accounts are addressed
-- by their long `uid`; the app shows and searches by `vid`.
M.VID = def("biz.Vid", function(m)
  m:add(1, "vid", "int")
end)

-- biz.UserInfo -- a public profile. `vlv` is the VIP level, `utype` the
-- account type; `nickname` is tag 4 (`nick` in the app).
M.UINFO = def("biz.UserInfo", function(m)
  m:add(1, "uid", "int")
  m:add(2, "vid", "int")
  m:add(3, "sex", "int")
  m:add(4, "nickname", "string")
  m:add(5, "avatar", "string")
  m:add(7, "signature", "string")
  m:add(18, "vlv", "int")
  m:add(21, "region", "string")
  m:add(30, "utype", "int")
end)

-- net.ihago.uinfo.api.uinfo.GetUinfoByVidVer -- resolve `vid` to the profile.
-- The server takes a list of `Vids` and answers with `Uinfos`.
M.GET_UINFO_BY_VID_VER_REQ = def("net.ihago.uinfo.api.uinfo.GetUinfoByVidVerReq", function(m)
  m:add(1, "vids", "message", { message = M.VID, repeated = true })
end)

M.GET_UINFO_BY_VID_VER_RES = def("net.ihago.uinfo.api.uinfo.GetUinfoByVidVerRes", function(m)
  m:add(1, "vids", "message", { message = M.VID, repeated = true })
  m:add(2, "uinfos", "message", { message = M.UINFO, repeated = true })
end)

-- net.ihago.uinfo.api.uinfo.UIDVer -- an account plus the profile version the
-- caller already has (zero means "whatever the server has").
M.UID_VER = def("net.ihago.uinfo.api.uinfo.UIDVer", function(m)
  m:add(1, "uid", "int")
  m:add(2, "ver", "int")
end)

-- net.ihago.uinfo.api.uinfo.GetUinfoByVer -- profiles by `uid`.
M.GET_UINFO_BY_VER_REQ = def("net.ihago.uinfo.api.uinfo.GetUinfoByVerReq", function(m)
  m:add(1, "uids", "message", { message = M.UID_VER, repeated = true })
  m:add(2, "fields", "string", { repeated = true })
  m:add(3, "extra_fields", "string", { repeated = true })
  m:add(4, "selector", "message", { message = M.UINFO })
  m:add(5, "consistency", "int")
end)

M.GET_UINFO_BY_VER_RES = def("net.ihago.uinfo.api.uinfo.GetUinfoByVerRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(2, "infos", "message", { message = M.UINFO, repeated = true })
end)

-- net.ihago.channel.srv.mgr.GetStatusReq -- channel status for a batch of cids.
M.GET_STATUS_REQ = def("net.ihago.channel.srv.mgr.GetStatusReq", function(m)
  m:add(1, "cids", "string", { repeated = true })
  m:add(2, "ret_owner", "bool")
  m:add(3, "ret_top_onlines", "bool")
end)

-- biz.SeatUser -- a mic seat and who is on it.
M.SEAT_USER = def("biz.SeatUser", function(m)
  m:add(1, "seat", "int")
  m:add(2, "uid", "int")
  m:add(3, "status", "int")
  m:add(4, "ts", "int")
end)

-- net.ihago.channel.srv.mgr.ChannelStatus -- live counters and the owner.
M.CHANNEL_STATUS = def("net.ihago.channel.srv.mgr.ChannelStatus", function(m)
  m:add(1, "cid", "string")
  m:add(2, "onlines", "int")
  m:add(3, "current_plugin_info", "message", { message = M.PLUGIN_INFO })
  m:add(4, "seat_users", "message", { message = M.SEAT_USER, repeated = true })
  m:add(5, "owner", "int")
  m:add(6, "top_onlines", "int")
  m:add(7, "fake_num", "int")
end)

M.GET_STATUS_RES = def("net.ihago.channel.srv.mgr.GetStatusRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "status", "message", { message = M.CHANNEL_STATUS, repeated = true })
end)

-- net.ihago.channel.srv.mgr.SitdownReq -- take a mic seat. The server answers
-- `SEAT_LOCKED` (1500) for a seat whose status carries the lock bit.
M.SITDOWN_REQ = def("net.ihago.channel.srv.mgr.SitdownReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "seat", "int")
end)

M.SITDOWN_RES = def("net.ihago.channel.srv.mgr.SitdownRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "seat", "int")
  m:add(11, "forbid_age", "bool")
end)

-- net.ihago.channel.srv.mgr.StandupReq -- leave the seat. The app sends only
-- the `cid` for its own seat; a `uid` is the owner removing somebody else.
M.STANDUP_REQ = def("net.ihago.channel.srv.mgr.StandupReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "uid", "int")
end)

M.STANDUP_RES = def("net.ihago.channel.srv.mgr.StandupRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
end)

-- net.ihago.channel.srv.mgr.GetOnlinesReq -- the uids currently in a channel.
M.GET_ONLINES_REQ = def("net.ihago.channel.srv.mgr.GetOnlinesReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "page", "message", { message = M.PAGE })
  m:add(3, "only_potential", "bool")
  m:add(4, "only_human_uids", "bool")
end)

M.GET_ONLINES_RES = def("net.ihago.channel.srv.mgr.GetOnlinesRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(2, "page", "message", { message = M.PAGE })
  m:add(10, "uids", "int", { repeated = true, packed = true })
  m:add(11, "vip_uids", "int", { repeated = true, packed = true })
end)

-- net.ihago.channel.srv.mgr.GetCurrentRoomInfo -- the party/room a uid is in
-- right now. A uid that is not in a channel answers the result only, with no
-- `cid`; `on_lines` counts the people in that room and `owner` is the room
-- owner's uid.
M.GET_CURRENT_ROOM_INFO_REQ = def("net.ihago.channel.srv.mgr.GetCurrentRoomInfoReq", function(m)
  m:add(1, "uid", "int")
end)

M.GET_CURRENT_ROOM_INFO_RES = def("net.ihago.channel.srv.mgr.GetCurrentRoomInfoRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(2, "cid", "string")
  m:add(3, "room_name", "string")
  m:add(4, "is_video", "bool")
  m:add(5, "on_lines", "int")
  m:add(6, "owner", "int")
end)

-- net.ihago.channel.srv.mgr.GetMembersReq -- member rows for specific uids.
M.GET_MEMBERS_REQ = def("net.ihago.channel.srv.mgr.GetMembersReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "uids", "int", { repeated = true, packed = true })
end)

M.GET_MEMBERS_RES = def("net.ihago.channel.srv.mgr.GetMembersRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "members", "message", { message = M.CHANNEL_MEMBER, repeated = true })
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

-- net.ihago.channel.srv.mgr.MobileDeviceSpec -- telemetry the app sends on Enter.
M.MOBILE_DEVICE_SPEC = def("net.ihago.channel.srv.mgr.MobileDeviceSpec", function(m)
  m:add(1, "model", "string")
  m:add(2, "android_version", "string")
  m:add(3, "cpu", "string")
  m:add(4, "gpu", "string")
  m:add(5, "ram_size_mb", "int")
end)

-- net.ihago.channel.srv.mgr.EnterExt -- generic key/value carried on Enter.
M.ENTER_EXT = def("net.ihago.channel.srv.mgr.EnterExt", function(m)
  m:add(1, "type", "int")
  m:add(2, "payload", "string")
end)

M.CHANNEL_ENTER_REQ = def("net.ihago.channel.srv.mgr.EnterReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "source", "int")
  m:add(3, "selector", "message", { message = M.CINFO })
  m:add(10, "password", "string")
  m:add(11, "enter_token", "string")
  m:add(14, "device_spec", "message", { message = M.MOBILE_DEVICE_SPEC })
  m:add(15, "game_id", "string")
  m:add(30, "rejoin", "bool")
  m:add(34, "vip", "int")
  m:add(36, "min_base", "bool")
  m:add(38, "show_info", "message", { message = M.SHOW_INFO })
  m:add(39, "exts", "message", { message = M.ENTER_EXT, repeated = true })
end)

M.CHANNEL_ENTER_RES = def("net.ihago.channel.srv.mgr.EnterRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "cinfo", "message", { message = M.CINFO })
  m:add(13, "onlines", "int")
end)

-- net.ihago.channel.srv.mgr.JoinApplyReq -- ask to join a members-only channel.
-- `ignore_approve` skips the owner's approval when the server allows it; the app
-- leaves it unset, so a caller has to opt in.
M.CHANNEL_JOIN_APPLY_REQ = def("net.ihago.channel.srv.mgr.JoinApplyReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "reason", "string")
  m:add(8, "nick", "string")
  m:add(9, "avatar", "string")
  m:add(10, "source", "string")
  m:add(11, "ignore_approve", "bool")
  m:add(12, "invite_id", "string")
end)

M.CHANNEL_JOIN_APPLY_RES = def("net.ihago.channel.srv.mgr.JoinApplyRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "apply_id", "string")
  m:add(11, "member", "bytes")
  m:add(20, "current_join_pay_level", "int")
  m:add(21, "current_join_active_time", "int")
  m:add(22, "leave_family_froze", "int")
  m:add(23, "family_froze_setting", "int")
  m:add(24, "current_join_active_days", "int")
  m:add(25, "current_join_mic_average_time", "int")
end)

-- net.ihago.channel.srv.mgr.GetEnterTokenReq -- mint a token for `Enter`.
M.CHANNEL_GET_ENTER_TOKEN_REQ = def("net.ihago.channel.srv.mgr.GetEnterTokenReq", function(m)
  m:add(1, "cid", "string")
end)

M.CHANNEL_GET_ENTER_TOKEN_RES = def("net.ihago.channel.srv.mgr.GetEnterTokenRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "enter_token", "string")
end)

-- net.ihago.channel.srv.mgr.GetInviteIDReq -- the invite id the owner hands out
-- for `invitee_uid`. The app calls it from the friend-invite sheet.
M.CHANNEL_GET_INVITE_ID_REQ = def("net.ihago.channel.srv.mgr.GetInviteIDReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "invitee_uid", "int")
end)

M.CHANNEL_GET_INVITE_ID_RES = def("net.ihago.channel.srv.mgr.GetInviteIDRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "invite_id", "string")
end)

-- net.ihago.official.srv.group.GetGroupInfoByGidReq -- group header by group id.
-- The app's party crawler passes the party `cid` as `group_id`.
M.GROUP_GET_INFO_BY_GID_REQ = def("net.ihago.official.srv.group.GetGroupInfoByGidReq", function(m)
  m:add(1, "group_id", "string")
end)

M.GROUP_GET_INFO_BY_GID_RES = def("net.ihago.official.srv.group.GetGroupInfoByGidRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(13, "theme_id", "string")
  m:add(14, "theme_name", "string")
  m:add(18, "bg_url", "string")
  m:add(19, "top_bg", "string")
  m:add(20, "bottom_bg", "string")
  m:add(21, "avatar", "string")
end)

-- net.ihago.official.srv.group.JoinGroupReq -- join the group behind a party.
M.GROUP_JOIN_REQ = def("net.ihago.official.srv.group.JoinGroupReq", function(m)
  m:add(1, "group_id", "string")
end)

M.GROUP_JOIN_RES = def("net.ihago.official.srv.group.JoinGroupRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
end)

-- net.ihago.channel.srv.mgr.LeaveReq -- leave a channel the account entered.
M.CHANNEL_LEAVE_REQ = def("net.ihago.channel.srv.mgr.LeaveReq", function(m)
  m:add(1, "cid", "string")
  m:add(2, "min_base", "bool")
end)

M.CHANNEL_LEAVE_RES = def("net.ihago.channel.srv.mgr.LeaveRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "join_count", "int")
  m:add(11, "show_time", "int")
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

-- `biz.IMSecType.IST_RAND_EMOJI` -- a big-emoji chat section. The app maps it
-- to its `BigFaceMsg`; `content` names the face and its draw bounds,
-- `extention` carries the drawn values.
M.IM_SEC_RAND_EMOJI = 3000

-- Big emoji: dice, coin, slot machine and roulette.
--
-- `net.ihago.room.api.bigemoji` replies without a `common.Result` envelope, so
-- each response carries its own fields. The room is selected by the
-- `hago-room-id` header; without it the server still answers, but `cid` comes
-- back empty and nothing reaches a room.
--
-- The value is drawn by the server: `SendRequest` has no field for it, and
-- `SendResponse.bcinfo.random_vals[].rand_val` (`result_N.png`) is what the
-- client renders. The same applies to the roulette index.
M.BIGEMOJI_RANDOM_VAL = def("net.ihago.room.api.bigemoji.RandomVal", function(m)
  m:add(1, "key", "string")
  m:add(2, "lowerbound", "int")
  m:add(3, "upperbound", "int")
end)

M.BIGEMOJI_EMOJI_INFO = def("net.ihago.room.api.bigemoji.EmojiInfo", function(m)
  m:add(1, "id", "string")
  m:add(2, "name", "string")
  m:add(3, "thumbnail", "string")
  m:add(4, "svga_url", "string")
  m:add(5, "md5", "string")
  m:add(6, "available", "bool")
  m:add(9, "random_vals", "message", { message = M.BIGEMOJI_RANDOM_VAL, repeated = true })
  m:add(11, "tab_type", "int")
  m:add(12, "tab_id", "int")
  m:add(37, "sound_icon_url", "string")
end)

M.BIGEMOJI_TAB_INFO = def("net.ihago.room.api.bigemoji.TabInfo", function(m)
  m:add(1, "tab_id", "int")
  m:add(2, "icon_url", "string")
  m:add(3, "red_point_version", "int")
  m:add(4, "tab_type", "int")
  m:add(5, "emojis", "message", { message = M.BIGEMOJI_EMOJI_INFO, repeated = true })
  m:add(11, "buy_link", "string")
  m:add(12, "is_offline", "bool")
  m:add(13, "theme_id", "int")
end)

M.BIGEMOJI_GET_TAB_LIST_RES = def("net.ihago.room.api.bigemoji.GetTabListRes", function(m)
  m:add(1, "result", "message", { message = M.RESULT })
  m:add(10, "version", "string")
  m:add(11, "new_material", "bool")
  m:add(12, "new_get", "bool")
  m:add(14, "tabs", "message", { message = M.BIGEMOJI_TAB_INFO, repeated = true })
  m:add(21, "cur_svr_time", "int")
end)

-- Map entries (`extra`): repeated message with `key` at 1 and `value` at 2,
-- the standard protobuf map encoding.
M.BIGEMOJI_EXTRA_ENTRY = def("net.ihago.room.api.bigemoji.SendRequest.ExtraEntry", function(m)
  m:add(1, "key", "string")
  m:add(2, "value", "string")
end)

M.BIGEMOJI_SEND_REQ = def("net.ihago.room.api.bigemoji.SendRequest", function(m)
  m:add(1, "id", "string")
  m:add(2, "extra", "message", { message = M.BIGEMOJI_EXTRA_ENTRY, repeated = true })
end)

M.BIGEMOJI_BC_RANDOM_VAL = def("net.ihago.room.api.bigemoji.BCRandomVal", function(m)
  m:add(1, "key", "string")
  m:add(2, "rand_val", "string")
end)

M.BIGEMOJI_BC_INFO = def("net.ihago.room.api.bigemoji.BCInfo", function(m)
  m:add(1, "id", "string")
  m:add(2, "from_uid", "int")
  m:add(3, "random_vals", "message", { message = M.BIGEMOJI_BC_RANDOM_VAL, repeated = true })
  m:add(4, "extra", "message", { message = M.BIGEMOJI_EXTRA_ENTRY, repeated = true })
  m:add(6, "cid", "string")
end)

M.BIGEMOJI_SEND_RES = def("net.ihago.room.api.bigemoji.SendResponse", function(m)
  m:add(1, "code", "int")
  m:add(2, "message", "string")
  m:add(3, "bcinfo", "message", { message = M.BIGEMOJI_BC_INFO })
end)

M.BIGEMOJI_ERROR = def("net.ihago.room.api.bigemoji.Error", function(m)
  m:add(1, "code", "int")
  m:add(2, "tips", "string")
end)

M.BIGEMOJI_ROULETTE_ITEM = def("net.ihago.room.api.bigemoji.RouletteItem", function(m)
  m:add(1, "type", "int")
  m:add(2, "url", "string")
  m:add(3, "num", "int")
end)

M.BIGEMOJI_ROULETTE_CONFIG = def("net.ihago.room.api.bigemoji.RouletteConfig", function(m)
  m:add(1, "template", "int")
  m:add(2, "items", "message", { message = M.BIGEMOJI_ROULETTE_ITEM, repeated = true })
end)

M.BIGEMOJI_GET_ROULETTE_CONFIG_REQ = def("net.ihago.room.api.bigemoji.GetRouletteConfigRequest", function(m)
  m:add(1, "template", "int")
end)

M.BIGEMOJI_GET_ROULETTE_CONFIG_RES = def("net.ihago.room.api.bigemoji.GetRouletteConfigResponse", function(m)
  m:add(1, "err", "message", { message = M.BIGEMOJI_ERROR })
  m:add(2, "config", "message", { message = M.BIGEMOJI_ROULETTE_CONFIG })
end)

M.BIGEMOJI_SEND_ROULETTE_REQ = def("net.ihago.room.api.bigemoji.SendRouletteRequest", function(m)
  m:add(1, "template", "int")
end)

M.BIGEMOJI_SEND_ROULETTE_RES = def("net.ihago.room.api.bigemoji.SendRouletteResponse", function(m)
  m:add(1, "err", "message", { message = M.BIGEMOJI_ERROR })
  m:add(2, "index", "int")
  m:add(3, "text", "string")
  m:add(4, "config", "message", { message = M.BIGEMOJI_ROULETTE_CONFIG })
end)

-- RouletteItem.type values.
M.BIGEMOJI_ROULETTE_TYPE = {
  [0] = "none", [1] = "gift", [2] = "scene", [3] = "imitate", [4] = "sing",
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
