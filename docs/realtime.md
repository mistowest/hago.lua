# Realtime channel

Dispatch calls are request/response: one POST, one reply. Party chat, notices
and kicks also travel on a second connection that stays open, a WebSocket at
`/ikxd_cproxy`. `hagolua.realtime` owns that socket.

The channel is **experimental**. Some networks see the server answer the
upgrade with a plain HTTP status instead of `101 Switching Protocols`, and the
client raises. Everything else in this repository (login, RPCs, `SendMsg`) works
without it, so treat realtime as an extra, not a requirement.

## URL and handshake

```
wss://api.ihago.net/ikxd_cproxy?token=<uid>
```

`https` becomes `wss` and `http` becomes `ws`; the host comes from the session
(`api.ihago.net` for `prod`, `api-test.ihago.net` for `test`). Only the **uid**
goes in the query string — the auth token rides in a header.

The handshake repeats the dispatch identity and adds the token:

| Header | Value |
| --- | --- |
| `X-Auth-Token` | percent-encoded session token (same as dispatch) |
| `X-DeviceId`, `X-DeviceType`, `X-App-Ver`, `X-Lang`, `X-OsType`, … | device identity |
| `User-Agent` | the app's webview agent |
| `X-Request-WsId` | request id, milliseconds |

`hagolua.realtime.headers(session)` builds that table and
`hagolua.realtime.url(session)` the URL, if you want to open the socket
yourself.

## Frame envelope

Each message is one protobuf `ikxd.cproxy.CProxy`:

```
ikxd.cproxy.CProxy {
  common.Header header = 1;   // routing tuple
  int32 uri = 2;              // what the body is
  bytes body = <uri>;         // field number == uri
}
```

The body field number is the uri value itself, so the envelope is uniform:
`uri = 11` puts the toast body in field 11, `uri = 16` the heartbeat in field
16. A client that does not know a uri still reads its bytes — `decode` looks the
body up in the preserved unknown fields.

`uri` values used here:

| uri | Name | Body |
| --- | --- | --- |
| 11 | `toast_notify` | `ToastNotify` — message, logout, multi-app, kick reason |
| 12 | `join_room_req` | `JoinRoomReq` — `room_id` |
| 13 | `join_room_res` | `JoinRoomRes` |
| 14 | `leave_room_req` | `LeaveRoomReq` |
| 15 | `leave_room_res` | `LeaveRoomRes` |
| 16 | `heartbeat_req` | `HeartbeatReq` — game id, changed, background |
| 17 | `heartbeat_res` | `HeartbeatRes` — `next` in seconds |
| 18 | `probe_notify` | `ProbeNotify` — timestamp |

There is also `ikxd.cproxy.InnerV2` in `hagolua.protocol`, an older envelope
with a fixed `payload` field. The framing above is what the app uses on this
path.

`decode` returns the header, the uri, the raw `body`, a `kind` name, and — when
the body has a spec — the decoded message under a short name:

```lua
local hago = require("hagolua")

local frame = hago.realtime.decode(bytes)
print(frame.uri)            --> 11
print(frame.kind)           --> "toast_notify"
print(frame.toast.msg)      --> "…"
print(#frame.body)          --> byte length, always available
```

Frames that arrive gzipped (magic `\31\139`) are expanded before decoding.

## Sending

Outgoing frames carry a header with `sname = "ikxd_cproxy_d"`, a `seqid` that
starts at 1 and grows per frame, the client `lang` and app `version`, and
`msgtype = 1`. The three helpers encode the body and do not wait for a reply:

```lua
local rt = hago.realtime.connect(hago.client(session))

rt:join(room.cid)           -- uri 12
rt:leave(room.cid)          -- uri 14
rt:heartbeat({ changed = true })   -- uri 16
```

`send(uri, body, extra_header)` is the raw form; it returns the `seqid` it used.
`header(extra)` builds the next header without sending, which is handy when a
request needs `roomid` or `biz` filled in.

## Receiving

`recv(timeout_ms)` reads one frame and returns it, or `nil` plus `"timeout"` /
`"closed"`:

```lua
local frame, reason = rt:recv(5000)
if frame and frame.uri == hago.protocol.CPROXY_URI.heartbeat_res then
  print(frame.heartbeat.next)
end
```

Heartbeats matter: the server sends `HeartbeatRes.next` in **seconds**, and a
silent socket is eventually dropped. Two loops do that for you.

`run(handler)` calls `handler(frame, rt)` per frame until the handler returns
`false` (it then returns `nil, "stopped"`) or the socket closes (`"closed"`).
Timeouts are not the end — they are when the heartbeat is sent:

```lua
rt:run(function(frame)
  if frame.uri == hago.protocol.CPROXY_URI.toast_notify then
    print("toast:", frame.toast.msg)
    if frame.toast.logout then
      return false
    end
  end
end, { interval_ms = 30000 })
```

`frames(opts)` is the iterator form, with the same clock:

```lua
for frame in rt:frames() do
  print(frame.uri, #frame.body)
end
```

Options for both: `timeout_ms` per read (5000), `interval_ms` between
heartbeats (30000, `0` disables), `game_id` / `back_ground` / `changed` for the
heartbeat body. `now` replaces the clock in tests.

## Closing

`rt:close()` sends the close frame and clears the handle; repeated calls are
harmless. `rt:alive()` tells whether the socket is still open. Close codes the
server uses are listed in `protocol.WS_CLOSE` (`kick_off = 4000`,
`disconnect = 4001`, `banned = 4002`, `version_not_supported = 4003`,
`multi_app = 4004`, `token_invalid = 4101`, `token_not_authorized = 4102`).

## Tests

`tests/cases/realtime.lua` runs the whole module offline: `connect` accepts an
injected `socket`, so URL building, headers, framing, gzip, sequencing, both
read loops and the heartbeat clock are checked without a network.
