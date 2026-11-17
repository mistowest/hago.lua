-- Realtime channel: framing, headers, sequencing and the read loops.
--
-- Nothing here opens a socket: `connect` accepts an injected one, so the whole
-- module runs offline with hand-built frames.

local hago = require("hagolua")
local protocol = hago.protocol
local realtime = hago.realtime

-- One toast frame, as the server would send it: header{sname}, uri=11, body.
local TOAST_FRAME = "\10\15\10\13ikxd_cproxy_d\16\11Z\4\10\2hi"

-- The same frame after gzip.
local TOAST_GZIP = "\31\139\8\0\0\0\0\0\2\255\227\226\231\226\205\204\174H\137O.("
  .. "\202\175\168\140O\17\224\142b\225b\202\200\4\0,\253\8u\25\0\0\0"

local function session(env)
  return hago.session({
    uid = "17214523902",
    token = "abc,def",
    env = env or "prod",
    device = hago.device({ device_id = "d1" }),
  })
end

--- Socket stand-in. `frames` items are raw strings, `false` for a timeout or
--- the string `"closed"` for a close. Each `recv` may also bump a clock.
local function fake_socket(frames, clock)
  local socket = { sent = {}, frames = frames or {}, index = 0, closed = false }
  function socket:send(bytes)
    self.sent[#self.sent + 1] = bytes
  end
  function socket:recv()
    if clock then
      clock.value = clock.value + (clock.step or 5000)
    end
    self.index = self.index + 1
    local item = self.frames[self.index]
    if item == nil or item == false then
      return nil, "timeout"
    end
    if item == "closed" then
      return nil, "closed"
    end
    return item
  end
  function socket:close()
    self.closed = true
  end
  function socket:url()
    return "wss://example.invalid/ikxd_cproxy?token=1"
  end
  function socket:alive()
    return not self.closed
  end
  return socket
end

local function connected(frames, opts, clock)
  opts = opts or {}
  opts.socket = fake_socket(frames, clock)
  local rt = realtime.connect(session(), opts)
  return rt, rt.socket
end

return {
  ["the url is wss and carries the uid"] = function(t)
    t.equal(realtime.url(session()), "wss://api.ihago.net/ikxd_cproxy?token=17214523902")
    t.equal(realtime.url(session("test")),
      "wss://api-test.ihago.net/ikxd_cproxy?token=17214523902")
    t.equal(realtime.url(nil, { host = "http://127.0.0.1:8080", uid = "7" }),
      "ws://127.0.0.1:8080/ikxd_cproxy?token=7")
  end,

  ["the handshake carries the device and the token"] = function(t)
    local headers = realtime.headers(session())
    t.equal(headers["X-DeviceId"], "d1")
    t.equal(headers["X-Auth-Token"], "abc%2Cdef")
    t.equal(headers["X-App-Ver"], "55602")
    t.ok(headers["User-Agent"]:find("Mozilla", 1, true))
    t.ok(tonumber(headers["X-Request-WsId"]) > 0)
  end,

  ["a toast frame round-trips"] = function(t)
    local body = protocol.encode(protocol.TOAST_NOTIFY, { msg = "hi", toast = "t" })
    local frame = realtime.encode({ sname = "ikxd_cproxy_d", seqid = 3 }, 11, body)
    local decoded = realtime.decode(frame)
    t.equal(decoded.uri, 11)
    t.equal(decoded.kind, "toast_notify")
    t.equal(decoded.header.sname, "ikxd_cproxy_d")
    t.equal(decoded.header.seqid, 3)
    t.equal(decoded.toast.msg, "hi")
    t.equal(decoded.toast.toast, "t")
    t.equal(#decoded.body, #body)
  end,

  ["an unknown uri still exposes the raw body"] = function(t)
    local frame = realtime.encode({ sname = "x" }, 42, "raw-body")
    local decoded = realtime.decode(frame)
    t.equal(decoded.uri, 42)
    t.equal(decoded.kind, nil)
    t.equal(decoded.body, "raw-body")
  end,

  ["an unroutable frame comes back as an ack"] = function(t)
    -- What the server sends for an unknown uri: empty body, code 4, and the
    -- seqid of the frame it refused.
    local frame = realtime.encode({ sname = "ikxd_cproxy_d", seqid = 2, code = 4 }, 0, "")
    local decoded = realtime.decode(frame)
    t.equal(decoded.uri, 0)
    t.equal(decoded.kind, "ack")
    t.equal(decoded.header.code, 4)
    t.equal(decoded.header.seqid, 2)
    t.equal(decoded.body, "")
  end,

  ["gzip frames are expanded first"] = function(t)
    local decoded = realtime.decode(TOAST_GZIP)
    t.equal(decoded.uri, 11)
    t.equal(decoded.toast.msg, "hi")
    t.equal(decoded.body, realtime.decode(TOAST_FRAME).body)
  end,

  ["connect wraps an injected socket"] = function(t)
    local rt = connected()
    t.equal(rt.url, "wss://example.invalid/ikxd_cproxy?token=1")
    t.equal(rt.lang, "en_br")
    t.equal(rt.version, "55602")
    t.equal(rt.seq, 0)
    t.equal(rt:alive(), true)
  end,

  ["join enters the room and numbers the frame"] = function(t)
    local rt, socket = connected()
    t.equal(rt:join("C_1_V2_BR_0_BR"), 1)
    local decoded = realtime.decode(socket.sent[1])
    t.equal(decoded.uri, protocol.CPROXY_URI.join_room_req)
    t.equal(decoded.header.seqid, 1)
    t.equal(decoded.header.sname, protocol.CPROXY_SNAME)
    t.equal(decoded.header.msgtype, 1)
    t.equal(decoded.header.lang, "en_br")
    t.equal(decoded.header.version, "55602")
    local body = protocol.decode(protocol.JOIN_ROOM_REQ, decoded.body)
    t.equal(body.room_id, "C_1_V2_BR_0_BR")
  end,

  ["leave and heartbeat keep the sequence moving"] = function(t)
    local rt, socket = connected()
    rt:join("r")
    rt:leave("r")
    rt:heartbeat({ game_id = "g", back_ground = true })
    t.equal(rt.seq, 3)
    t.equal(#socket.sent, 3)
    t.equal(realtime.decode(socket.sent[2]).uri, protocol.CPROXY_URI.leave_room_req)
    local beat = realtime.decode(socket.sent[3])
    t.equal(beat.uri, protocol.CPROXY_URI.heartbeat_req)
    local body = protocol.decode(protocol.HEARTBEAT_REQ, beat.body)
    t.equal(body.game_id, "g")
    t.equal(body.back_ground, true)
    t.ok(not body.changed)
  end,

  ["header peeks without sending"] = function(t)
    local rt, socket = connected()
    local header = rt:header({ roomid = "r" })
    t.equal(header.seqid, 1)
    t.equal(header.roomid, "r")
    t.equal(#socket.sent, 0)
  end,

  ["recv reports frames, timeouts and closes"] = function(t)
    local rt = connected({ TOAST_FRAME, false, "closed" })
    local frame = rt:recv(1)
    t.equal(frame.uri, 11)
    t.equal(frame.toast.msg, "hi")
    local none, reason = rt:recv(1)
    t.equal(none, nil)
    t.equal(reason, "timeout")
    t.equal(rt:alive(), true)
    none, reason = rt:recv(1)
    t.equal(none, nil)
    t.equal(reason, "closed")
    t.equal(rt:alive(), false)
  end,

  ["run stops when the handler says so"] = function(t)
    local rt = connected({ TOAST_FRAME, TOAST_FRAME })
    local seen = 0
    local _, reason = rt:run(function(frame)
      seen = seen + 1
      t.equal(frame.uri, 11)
      return false
    end)
    t.equal(seen, 1)
    t.equal(reason, "stopped")
  end,

  ["the iterator ends only on a close"] = function(t)
    local rt = connected({ false, TOAST_FRAME, false, "closed" })
    local count = 0
    for frame in rt:frames({ interval_ms = 0 }) do
      count = count + 1
      t.equal(frame.uri, 11)
    end
    t.equal(count, 1)
    t.equal(rt:alive(), false)
  end,

  ["run sends a heartbeat when one is due"] = function(t)
    local clock = { value = 0, step = 5000 }
    local rt, socket = connected({ false, "closed" }, { interval_ms = 1000 },
      clock)
    local _, reason = rt:run(nil, {
      interval_ms = 1000,
      now = function() return clock.value end,
    })
    t.equal(reason, "closed")
    t.equal(#socket.sent, 1)
    t.equal(realtime.decode(socket.sent[1]).uri, protocol.CPROXY_URI.heartbeat_req)
  end,

  ["the heartbeat interval comes from the reply"] = function(t)
    local beat = realtime.encode({ sname = "ikxd_cproxy_d" },
      protocol.CPROXY_URI.heartbeat_res,
      protocol.encode(protocol.HEARTBEAT_RES, { next = 9 }))
    local clock = { value = 0, step = 50000 }
    local rt, socket = connected({ beat, "closed" }, { interval_ms = 1000 }, clock)
    local _, reason = rt:run(nil, {
      interval_ms = 1000,
      now = function() return clock.value end,
    })
    t.equal(reason, "closed")
    t.equal(#socket.sent, 0)
  end,

  ["run stops at its own deadline"] = function(t)
    local clock = { value = 0, step = 5000 }
    local rt, socket = connected({ false }, { interval_ms = 30000 }, clock)
    local _, reason = rt:run(nil, {
      interval_ms = 0,
      duration_ms = 1000,
      now = function() return clock.value end,
    })
    t.equal(reason, "stopped")
    t.equal(#socket.sent, 0)
  end,

  ["close marks the channel closed"] = function(t)
    local rt, socket = connected()
    rt:close()
    t.equal(socket.closed, true)
    t.equal(rt:alive(), false)
  end,
}
