-- Realtime channel (`/ikxd_cproxy`).
--
-- The dispatch path answers one call at a time; party chat and notices also
-- arrive over a WebSocket that stays open. Frames are protobuf
-- `ikxd.cproxy.CProxy`: a routing header, a uri, and one body whose field
-- number is the uri value. This module owns the socket, the header sequencing
-- and the heartbeat; message bodies stay raw bytes unless a spec is known.
--
-- ```lua
-- local hago = require("hagolua")
-- local rt = hago.realtime.connect(hago.client(session))
-- rt:join(cid)
-- for frame in rt:frames() do
--   print(frame.uri, #frame.body)
-- end
-- ```

local core = require("hagolua.core")
local config = require("hagolua.config")
local proto = require("hagolua.proto")
local protocol = require("hagolua.protocol")

local M = {}

local Realtime = {}
Realtime.__index = Realtime

-- Bodies this client understands, by uri.
local BODY_SPECS = {
  [protocol.CPROXY_URI.toast_notify] = { "toast", protocol.TOAST_NOTIFY },
  [protocol.CPROXY_URI.join_room_res] = { "room", protocol.JOIN_ROOM_RES },
  [protocol.CPROXY_URI.leave_room_res] = { "room", protocol.LEAVE_ROOM_RES },
  [protocol.CPROXY_URI.heartbeat_res] = { "heartbeat", protocol.HEARTBEAT_RES },
  [protocol.CPROXY_URI.probe_notify] = { "probe", protocol.PROBE_NOTIFY },
}

-- Uri -> name, so a frame carries `kind` ("heartbeat_res" and so on).
local URI_NAMES = {}
for name, uri in pairs(protocol.CPROXY_URI) do
  URI_NAMES[uri] = name
end
-- The server answers a frame it could not route with an empty body and the
-- offending `seqid` echoed in the header, `header.code = 4`.
URI_NAMES[0] = "ack"

local function device_of(session)
  return session and session.device or nil
end

--- WebSocket URL for a session. `https` becomes `wss`, `http` becomes `ws`.
function M.url(session, opts)
  opts = opts or {}
  local host = opts.host or (session and session:host()) or config.DEFAULT_HOST
  local base = tostring(host):gsub("/+$", "")
  base = base:gsub("^https://", "wss://"):gsub("^http://", "ws://")
  local uid = opts.uid or (session and session.uid) or ""
  return base .. config.REALTIME_PATH .. "?token=" .. config.percent_encode(uid)
end

--- Handshake headers: device identity, user agent and the session token.
function M.headers(session, opts)
  opts = opts or {}
  local device = device_of(session) or config.device()
  local headers = device:header_map()
  headers["User-Agent"] = config.DEFAULT_USER_AGENT
  headers["X-Request-WsId"] = tostring(core.now_ms())
  if session then
    headers[protocol.AUTH_HEADER] = session:header_token()
  end
  for name, value in pairs(opts.headers or {}) do
    headers[name] = value
  end
  return headers
end

--- Encode one frame.
function M.encode(header, uri, body)
  local spec = proto.define("ikxd.cproxy.CProxy/" .. tostring(uri), function(message)
    message:add(1, "header", "message", { message = protocol.HEADER })
    message:add(2, "uri", "int")
    message:add(uri, "body", "bytes")
  end)
  return proto.encode(spec, {
    header = header,
    uri = uri,
    body = body or "",
  })
end

--- Decode one frame; gzip frames are expanded first.
---
--- `body` is always the raw bytes, whatever the uri. When the uri has a spec
--- the decoded message is also available under a name (`toast`, `room`,
--- `heartbeat`, `probe`). A uri this client does not know still decodes: the
--- body is read out of the unknown field whose number matches the uri.
function M.decode(frame)
  if type(frame) == "string" and frame:sub(1, 2) == "\31\139" then
    frame = core.gunzip(frame)
  end
  local decoded = proto.decode(protocol.CPROXY, frame)
  decoded.uri = decoded.uri or 0
  decoded.kind = URI_NAMES[decoded.uri]

  local body = decoded["p" .. decoded.uri]
  if body == nil and decoded._unknown then
    for _, field in ipairs(decoded._unknown) do
      if field.number == decoded.uri and field.wire == 2 then
        body = field.value
        break
      end
    end
  end
  decoded.body = body or ""

  local known = BODY_SPECS[decoded.uri]
  if known and decoded.body ~= "" then
    local ok, message = pcall(proto.decode, known[2], decoded.body)
    if ok then
      decoded[known[1]] = message
    end
  end
  return decoded
end

--- Open a channel. Accepts a client or a session.
---
--- Options: `host`, `uid`, `headers`, `sname`, `lang`, `version`, `timeout_ms`
--- and `socket` (an already-open socket, which is what the tests use).
function M.connect(session, opts)
  opts = opts or {}
  if type(session) == "table" and session.session ~= nil then
    session = session.session
  end
  local device = device_of(session)
  local url = M.url(session, opts)
  local socket = opts.socket
    or core.ws_open(url, M.headers(session, opts), opts.timeout_ms or 15000)
  return setmetatable({
    socket = socket,
    session = session,
    url = socket:url(),
    seq = 0,
    sname = opts.sname or protocol.CPROXY_SNAME,
    lang = opts.lang or (device and device.lang) or (session and session.lang) or "en",
    version = opts.version or (device and device.app_ver) or config.DEFAULT_APP_VER,
    host = opts.host,
    closed = false,
  }, Realtime)
end

--- Frame header for the next outgoing frame, without sending it.
function Realtime:header(extra)
  local header = {
    sname = self.sname,
    seqid = self.seq + 1,
    lang = self.lang,
    version = self.version,
    msgtype = 1,
  }
  for name, value in pairs(extra or {}) do
    header[name] = value
  end
  return header
end

function Realtime:send(uri, body, extra_header)
  self.seq = self.seq + 1
  local header = {
    sname = self.sname,
    seqid = self.seq,
    lang = self.lang,
    version = self.version,
    msgtype = 1,
  }
  for name, value in pairs(extra_header or {}) do
    header[name] = value
  end
  self.socket:send(M.encode(header, uri, body))
  return self.seq
end

--- Next frame, or `nil, "timeout"` / `nil, "closed"`.
function Realtime:recv(timeout_ms)
  local data, reason = self.socket:recv(timeout_ms or 5000)
  if not data then
    if reason == "closed" then
      self.closed = true
    end
    return nil, reason
  end
  return M.decode(data)
end

function Realtime:heartbeat(fields)
  local body = proto.encode(protocol.HEARTBEAT_REQ, fields or {})
  return self:send(protocol.CPROXY_URI.heartbeat_req, body)
end

function Realtime:join(room_id)
  local body = proto.encode(protocol.JOIN_ROOM_REQ, { room_id = room_id })
  return self:send(protocol.CPROXY_URI.join_room_req, body)
end

function Realtime:leave(room_id)
  local body = proto.encode(protocol.LEAVE_ROOM_REQ, { room_id = room_id })
  return self:send(protocol.CPROXY_URI.leave_room_req, body)
end

--- True while the socket is open.
function Realtime:alive()
  if self.closed then
    return false
  end
  if self.socket.alive then
    return self.socket:alive() ~= false
  end
  return true
end

-- One read, honouring the heartbeat clock. Returns `frame`, or `nil` plus the
-- reason (`"timeout"`, `"closed"`, `"stopped"`).
local function step(self, opts, state)
  local now = opts.now or core.now_ms
  local interval_ms = state.interval_ms
  local timeout_ms = state.timeout_ms

  if state.stop_at and now() >= state.stop_at then
    return nil, "stopped"
  end

  local wait = timeout_ms
  if interval_ms > 0 then
    wait = math.max(0, math.min(wait, state.next_heartbeat - now()))
  end
  local frame, reason = self:recv(wait)
  if frame then
    if interval_ms > 0 and frame.uri == protocol.CPROXY_URI.heartbeat_res
        and frame.heartbeat and (frame.heartbeat.next or 0) > 0 then
      state.next_heartbeat = now() + frame.heartbeat.next * 1000
    end
    return frame
  end
  if reason == "closed" then
    return nil, "closed"
  end
  if interval_ms > 0 and now() >= state.next_heartbeat then
    self:heartbeat({
      game_id = opts.game_id or "",
      back_ground = opts.back_ground or false,
      changed = opts.changed or false,
    })
    state.next_heartbeat = now() + interval_ms
  end
  return nil, "timeout"
end

local function state_for(opts)
  local interval_ms = opts.interval_ms
  if interval_ms == nil then
    interval_ms = 30000
  end
  local now = opts.now or core.now_ms
  return {
    interval_ms = interval_ms,
    timeout_ms = opts.timeout_ms or 5000,
    next_heartbeat = now() + interval_ms,
    stop_at = opts.duration_ms and (now() + opts.duration_ms) or nil,
  }
end

--- Yield frames until the channel closes or the handler returns `false`.
---
--- Options: `timeout_ms` per read (5000), `interval_ms` between heartbeats
--- (30000, `0` disables), `game_id` / `back_ground` / `changed` for the
--- heartbeat body, `duration_ms` to stop by the clock, and `now` (the clock,
--- for tests).
function Realtime:run(handler, opts)
  opts = opts or {}
  local state = state_for(opts)
  while true do
    local frame, reason = step(self, opts, state)
    if frame then
      if handler and handler(frame, self) == false then
        return nil, "stopped"
      end
    elseif reason == "closed" then
      return nil, "closed"
    elseif reason == "stopped" then
      return nil, "stopped"
    end
  end
end

--- Iterator form of `run`: `for frame in rt:frames(opts) do ... end`.
--- Timeouts are not the end of the channel: the iterator sends a heartbeat
--- when one is due and keeps waiting. Only a close ends the loop.
function Realtime:frames(opts)
  opts = opts or {}
  local state = state_for(opts)
  return function()
    while true do
      local frame, reason = step(self, opts, state)
      if frame then
        return frame
      end
      if reason == "closed" or reason == "stopped" then
        return nil
      end
    end
  end
end

function Realtime:close()
  self.closed = true
  self.socket:close()
end

return M
