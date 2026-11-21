# hago.lua

An unofficial Hago client written in LuaJIT, with the pieces Lua is bad at done
in Rust and loaded through [mlua](https://docs.rs/mlua).

The whole protocol is HTTP: one POST to a dispatch path, the service and method
in headers, a protobuf body, a protobuf reply that always carries a
`common.Result`. Logging in is a JSON form POST to a second host, with two
signatures derived from the device id.

This is the whole client surface, not a login sample: the wire codec, the full
route table, the transport, replies and typed errors, sessions, the Google flow,
party (channel) messaging, model views and pacing. Anything the app calls over
y-micro can be called from here.

> Unofficial and unsupported. Not affiliated with Hago. Automated use may break
> the terms of service and get accounts limited or banned — use it on an account
> you can afford to lose.

## How it is built

| Layer | Where | What it does |
| --- | --- | --- |
| Native core | `core/src/lib.rs` (Rust, cdylib) | HTTPS with a connection pool, 3DES-CBC, MD5, SHA-256, base64, JSON, one-shot loopback server |
| Wire codec | `hagolua/proto.lua` | protobuf encode/decode from field tables (no `.proto` needed) |
| Message specs | `hagolua/protocol.lua` | the messages this client decodes, plus the success magic |
| Route table | `hagolua/endpoints.lua` | 1840 service/method pairs, generated from the app |
| Transport | `hagolua/transport.lua` | device headers, auth token, dispatch POST |
| Replies | `hagolua/rest.lua` | `common.Result` parsing, typed errors |
| Client | `hagolua/client.lua` | namespaced access, batch, route discovery |
| Login | `hagolua/login.lua`, `hagolua/oauth.lua` | third-party/guest login, Google loopback + PKCE |
| Session | `hagolua/config.lua` | device identity, hosts, 0600 session files (ACL on Windows) |
| Platform | `hagolua/platform.lua` | browser opener and file restriction for the host OS |
| Parties | `hagolua/party.lua` | ref/link resolution, passcode, `Enter`, `Leave`, `SendMsg` |
| Realtime | `hagolua/realtime.lua` | cproxy WebSocket: frame codec, join/leave, heartbeat |
| Views | `hagolua/model.lua` | stable names over decoded rooms, messages, users |
| Helpers | `hagolua/util.lua` | sequence ids, pacing, retry, percent decoding |

Only the native core needs to know about TLS and ciphers; everything else is
plain Lua and easy to read or change. [docs/core.md](docs/core.md) lists what the
core exports and how the socket handle behaves.

## Requirements

- LuaJIT 2.1 (the code uses `ffi` and `bit`)
- LuaJIT headers to build the core on POSIX (`luajit-devel`, or a copy under
  `.deps/luajit/include`)
- A Rust toolchain (`cargo`)

Python 3 is used only by `tools/scan_apk.py` to regenerate the documentation
inventory; the client does not import it.

`build.sh` looks for the headers in `$LUA_INC`, then `.deps/luajit/include`,
then the usual system prefixes; `$LUA_LIB` and `$LUA_LIB_NAME` work the same
way. The Windows build (`build.ps1`) needs none of that, as described below.

## Build

```sh
git clone <repository-url> hago.lua
cd hago.lua
./build.sh
```

That produces `hagolua/_lib/hago_core.so`. Nothing else has to be installed:
`hagolua/core.lua` appends that directory to `package.cpath` when it loads, so
`require("hagolua")` works from the repository root without `LUA_PATH`/`LUA_CPATH`
settings.

### Windows

The core is a LuaJIT module. mlua generates the import table for `lua51.dll`
itself, so building it needs neither headers nor an import library — only
Rust:

```powershell
git clone <repository-url> hago.lua
cd hago.lua
.\build.ps1
```

That writes `hagolua\_lib\hago_core.dll`. At load time the DLL resolves the Lua
API from `lua51.dll`, which is the library your `luajit.exe` already uses; keep
it next to the executable or on `PATH`. A LuaJIT 2.1 build from source produces
both (`msvcbuild.bat` in `src\`), and prebuilt 2.1 packages ship the same pair.

The Rust side is the default Windows toolchain (MSVC), which links the DLL with
the Visual Studio C++ Build Tools — `rustup` offers to install them on first
use.

If PowerShell refuses to run the script:

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
```

For a toolchain older than raw-dylib (Rust < 1.71), or to link against an
explicit import library:

```powershell
.\build.ps1 -Link -LuaJit C:\luajit
```

That sets `LUA_LIB` and `LUA_LIB_NAME` (default `lua51`) for the build, exactly
as on POSIX.

## Quick start

```lua
local hago = require("hagolua")

local session = hago.load_session(".session.json")   -- written by tools/login.lua
local client = hago.client(session)

local reply = client.base.api.entry.get:response("\8\1")
print(reply:ok(), reply:code())                      -- true  0
```

From the shell, the same check is `luajit tools/session.lua --check`.

Three ways to fire a call, from raw to strict. `:try` is the safe one: it
returns a `Response` whose `:ok()`, `:code()`, `:message()` and `:error()`
describe whatever happened, and it never throws.

```lua
local payload = client.base.api.entry.get:raw("\8\1")      -- status/body/elapsed_ms, never raises
local reply   = client.base.api.entry.get:try("\8\1")      -- Response, never raises
local reply   = client.base.api.entry.get:response("\8\1")  -- Response, raises on any failure
```

Or by dotted key, which is handy when the route comes from a config file:

```lua
local reply = client:call("base.api.entry.get", "\8\1")
```

Requests are raw protobuf bytes. Build them with the specs in
`hagolua.protocol`:

```lua
local protocol = hago.protocol
local body = protocol.encode(protocol.GET_CINFO_REQ, { cid = "123" })
local reply = client.channel.srv.mgr.get_cinfo:response(body)
print(reply:decode(protocol.CHANNEL_INFO_RES).cinfo.name)
```

Several calls in one go, with no exception escaping:

```lua
local replies = client:batch({
  { key = "base.api.entry.get", body = "\8\1" },
  { key = "channel.srv.mgr.get_my_joined", body = "\32\1" },
})
for _, reply in ipairs(replies) do
  print(reply.route, reply:ok(), reply:error() and reply:error().kind)
end
```

`batch` runs the specs in order and returns one `Response` per entry; a failed
call is a Response with `:error()` set, not a raised error. A spec may name the
route by `key`, by `route`, or by the `service`/`method` tuple (looked up in
`hagolua/endpoints.lua`). LuaJIT has one thread per client, so this is
sequencing, not the parallel batch a threaded client can offer.

The route table is readable without touching the network:

```lua
local namespaces = hago.namespaces()          -- {["base.api.entry"] = {"get", ...}, ...}
local service, method, module = hago.endpoint("base.api.entry.get")
```

## Login

Hago only accepts third-party identities (Google, Facebook, Apple, phone), so
there is no password to store: a session is a `uid` plus the `X-Auth-Token`
returned by the login RPC, bound to the device id that asked for it.

The simplest path is to bring a Google token you already have:

```sh
luajit tools/login.lua --access-token "$ACCESS_TOKEN" --write
```

For a browser flow with an OAuth client you own (type *Desktop app*), login
happens in two stages:

```sh
# 1. the Google session: consent once, tokens kept for later
luajit tools/login.lua --oauth-login --client-id "$CLIENT_ID" --google-only

# 2. the Hago session: no browser, reuses (and refreshes) the Google tokens
luajit tools/login.lua --oauth-refresh --write
```

`--oauth-login` without `--google-only` does both in one go, which is what the
first run usually wants:

```sh
luajit tools/login.lua --oauth-login --client-id "$CLIENT_ID" --write
```

Two files, two lifetimes: `.google-oauth.json` holds the OAuth tokens (0600),
`.session.json` holds the Hago token and the device identity it is bound to
(0600). On Windows there is no POSIX mode; both files inherit the ACL of the
profile directory. Both are in `.gitignore`. When dispatch starts answering
`20453`, run stage 2 again; a browser is only needed when the Google refresh
token is gone.

`tools/login.lua --help` lists the rest (guest login, `--env test`, `--json`,
`--new-device`, `--store`/`--session` to keep several accounts apart).

Hago resolves the Google token at Google, so any client's `access_token` works.
The `id_token` is audience-checked against Hago's own client id and is rejected
with `20453` when it comes from another client — pass `--access-token`.

Read [docs/session.md](docs/session.md) for the two sessions and their renewal,
[docs/login.md](docs/login.md) for the signatures and error codes, and
[docs/protocol.md](docs/protocol.md) for the wire format. The full list of
pages is in [docs/README.md](docs/README.md).

## Parties

A party is a channel reached by an invite ref or link; resolving, entering and
sending are three calls, wrapped in `hagolua.party`:

```lua
local header = hago.party.open_party(client, "https://…/d/abc123456") -- resolve + enter
local room = hago.model.room(header)
local message = hago.party.send(client, room.cid, "hello")
```

A locked party takes a passcode: `hago.party.password(client, cid)` reads it
with `Channel.GetCInfoDynamic`, and `open_party(..., { password = … })` forwards
it to `Channel.Enter`. `party.joined` lists the channels the account entered,
`party.leave` leaves one and `party.uid_from_vid` resolves a profile's short
`vid`. `party.current_room` answers the channel a uid is in right now.

`party.info` describes a party from either spelling — the canonical `cid` or
the short ref — and returns identity (`cid`, `vcid`, name, `creator`/`owner`),
type (`party`/`room`), passcode, online count, tags/groups and the relationships
(the `parent` party of a room, or the `rooms` of a party). The `owner` is the
owner's `uid`, and `owner_vid`/`owner_nickname` carry the short id and the
nickname, read from `GetUinfoByVer` — so the `vid` is there even when the owner
is offline. With `{ users = true }` (the default in the tool) it also lists the
people online with profile, role and seat:

```lua
local data = hago.party.info(client, "<cid or ref>")
print(data.cid, data.vcid, data.type, data.online)
print(data.owner, data.owner_vid)
for _, user in ipairs(data.users) do
  print(user.uid, user.vid, user.nickname, user.role_name)
end
```

```sh
luajit tools/party_info.lua <cid|ref>
luajit tools/party_info.lua <cid|ref> --json
```

```sh
luajit tools/send_msg.lua --to <ref|link|cid> --text "hello"
```

### Big emoji and the roulette

`BigEmoji.Send` posts the party draw emoji — dice (`touzi`), coin (`yingbi`) and
slot machine (`laohuji`) — and `BigEmoji.SendRoulette` spins the roulette. The
room rides in the `hago-room-id` header; the server draws the value and returns
it in `bcinfo.random_vals[].rand_val` (`result_N.png`). The request has no field
to choose the face:

```sh
luajit tools/send_emoji.lua --to <ref> --emoji touzi
luajit tools/send_emoji.lua --to <ref> --emoji yingbi --emoji touzi
luajit tools/send_emoji.lua --to <ref> --roulette
luajit tools/send_emoji.lua --catalog
```

The app drops the emoji broadcast when `from_uid` is the account itself, so a
bare `Send` shows nothing in the sender's chat. The tool therefore also posts an
`IST_RAND_EMOJI` (type 3000) section — that is what makes the emoji appear, even
on the same account. `--no-chat` keeps the RPC only.

Note: the server **re-draws** that section's value before delivering it, and the
`Channel.SendMsg` reply only echoes what was sent. The value in the chat is not
necessarily the `rand_val` returned by `BigEmoji.Send`.

### Where a user is right now

`Channel.GetCurrentRoomInfo` takes a `uid` and answers with the channel that
account is in at this moment — `cid`, `room_name`, `on_lines` (how many people
are there), `owner` and `is_video`. A uid that is not in a channel answers the
`result` only, with no `cid`; that is how "not in a room" is told apart from an
error:

```lua
local room = hago.party.current_room(client, 17213942706)
print(room.cid, room.room_name, room.on_lines)
```

The number the app shows on profiles and in share links is the short `vid`, not
the `uid`; `party.uid_from_vid` converts between them. The tool asks with the
number as a uid first and, when that finds no room, resolves it as a `vid` and
asks again:

```sh
luajit tools/current_room.lua 482579534           # vid
luajit tools/current_room.lua 17213942706 --json  # uid
```

`--json` prints `input`, `read_as` (`uid`/`vid`), `uid`, `vid`, `nickname`,
`cid`, `room_name`, `on_lines`, `owner` and `is_video`.

`tools/user_party.lua` joins that read with `party.info`: it finds the user's
room and, when there is one, prints the party card (owner, passcode, tags,
parent party, rooms and who is online) together with the user's own role and
mic seat. It stays read-only — nothing is entered or changed:

```sh
luajit tools/user_party.lua 482579534
luajit tools/user_party.lua 17215247464 --json
luajit tools/user_party.lua 17215247464 --no-users   # card without the online list
```

The JSON carries `user`, `room` and, when there is a room, `party` and
`position` (`role`, `role_name`, `seat`, `online`, `owner`). With no room,
`party` and `position` are absent.

### Mic seats

`party.seats` reads the seat map from `Channel.GetStatus` and splits it into
seats **open** to anyone and seats **blocked** by the owner. The `status` field
of a seat is not the `biz.SeatStatus` enum: it is a bitmask — `1` locks, `2`
marks game-ready, `4`/`8` close the mic and `64` freezes it:

```lua
local data = hago.party.seats(client, "<cid>")
print(data.total, table.concat(data.available, ","), table.concat(data.blocked, ","))
for _, row in ipairs(data.occupied) do
  print(row.seat, row.uid, row.nickname, row.vid)
end

local outcome = hago.party.take_seat(client, "<cid>", 3)  -- Channel.Sitdown
print(outcome.ok, outcome.code, outcome.error)
hago.party.stand(client, "<cid>")                          -- Channel.Standup, cid only
```

A locked seat answers `1500 SEAT_LOCKED` and the map does not change; an open
one returns the granted number in `SitdownRes.seat`. Moving between seats is a
different RPC (`Channel.ChangeSeat`): for an account that is not seated it
answers `1504 NOT_ON_SEAT`. Leaving uses `Channel.Standup` without `uid` — with
a `uid` it is the owner removing someone, and a guest gets `1003 NO_PERMIT`.

```sh
luajit tools/seats.lua --ref <cid|ref|link>        # lists and probes both cases
luajit tools/seats.lua --ref <ref> --seat 3        # tries one specific seat
luajit tools/seats.lua --ref <ref> --auto          # takes the first open seat
```

See [docs/party.md](docs/party.md) for the reference formats, the typed views
and the pacing helpers.

## Level rewards

The level centre pays EXP for simple tasks — enter a room, stay a while, send a
message, follow someone, create your first room. The page is a web app, so it
uses the JSON gateway with the WebView cookies (`uaasCookie` and `hagouid`)
instead of the protobuf dispatch:

```lua
local tasks = hago.level_rewards.new(session)
local status = tasks:status()
print(#hago.level_rewards.ready(status), "ready")

local results = tasks:claim_ready(status)   -- one call per ready task
```

```sh
luajit tools/level_rewards.lua               # what is ready (read-only)
luajit tools/level_rewards.lua --claim       # collect everything
luajit tools/level_rewards.lua --claim --limit 3 --json
```

Claims run one at a time with a pause, and a failed task is recorded without
dropping the rest. An empty `suc_list` is not taken as collected: the task list
is read again, and a task that is still ready is retried. The per-level rewards
and the badge preview on the same page
are granted when the level goes up — there is no claim call for them. The draw
tab spends tickets and is deliberately left out. Read
[docs/level-rewards.md](docs/level-rewards.md) for the bodies and the live
evidence.

## Realtime

Party chat also arrives on a WebSocket that stays open, `/ikxd_cproxy`, in
protobuf `ikxd.cproxy.CProxy` frames (header, uri, body at field number = uri).
`hagolua.realtime` owns the socket, the sequence numbers and the heartbeat:

```lua
local rt = hago.realtime.connect(client)
rt:join(room.cid)

rt:run(function(frame)
  if frame.kind == "toast_notify" then
    print(frame.toast.msg)
  elseif frame.uri == hago.protocol.CPROXY_URI.join_room_res then
    print("joined", frame.room.room_id)
  end
end)
```

`rt:frames(opts)` is the iterator form, `rt:recv(ms)` the single read, and
`rt:join` / `rt:leave` / `rt:heartbeat` build the bodies for you. `run` takes
`duration_ms` and sends the heartbeat on the interval the reply asks for
(`HeartbeatRes.next`, 15 s). Frames decode to a `kind` plus raw `body`; uris
without a spec still expose their bytes, and a frame the server could not route
comes back as `kind = "ack"` with `header.code`.

Verified live: the upgrade is a normal RFC 6455 handshake, `JoinRoomReq` is
accepted, and the server sends `ProbeNotify` on connect and `HeartbeatRes` after
each heartbeat. When a network answers the upgrade with a plain HTTP status
instead of `101`, `connect` raises and login/RPCs/`SendMsg` keep working.

```sh
luajit tools/realtime.lua --cid <ref|cid> --seconds 30
```

Read [docs/realtime.md](docs/realtime.md) for the frame layout, the uri table,
the acknowledgement rule and the close codes.

## Endpoints

`hagolua/endpoints.lua` is data, not code: every request type in the app is
registered with its routing tuple. Regenerate it after a client update from a
decompiled APK:

```sh
luajit tools/gen_endpoints.lua --decompiled /path/to/apk-decompiled
```

The generator reads the generated mapping class and derives the dotted key from
the service path plus the snake-cased method.

## Tests

```sh
luajit tests/run.lua            # everything
luajit tests/run.lua proto      # just the matching case files
```

The suite is self-contained (no framework, no network): wire codec vectors,
3DES vectors cross-checked against `openssl`, login parameters, session
handling, route-table sanity, and reply/error parsing.

## Layout

```
build.sh                     builds core/ and copies the .so into hagolua/_lib
build.ps1                    same on Windows, producing hago_core.dll
core/                        Rust crate (cdylib, loaded by mlua)
hagolua/                     Lua modules; the only entry point is require("hagolua")
hagolua/_lib/                build output (gitignored)
hagolua/endpoints.lua        generated route table
tools/gen_endpoints.lua      route-table generator
tools/scan_apk.py            dump inventory and per-area dossiers generator
tools/login.lua              login CLI
tools/session.lua            show/check the saved session
tools/realtime.lua           watch the realtime channel of a party
tools/send_msg.lua           party message CLI
tools/current_room.lua       the room a uid/vid is in right now
tools/user_party.lua         user, room and party card in one report
tools/send_emoji.lua         big-emoji CLI (dice, coin, slot) and the roulette
tools/party_info.lua         party card CLI (cid or ref, with the people online)
tools/seats.lua              seat map CLI (list, probe a blocked/open seat)
tools/level_rewards.lua      level task list/claim CLI
examples/                    runnable hello, send-to-party and realtime scripts
tests/                       self-contained test runner and cases
docs/                        protocol, login/session, party (card and seats), coverage and the rest
```

The Lua modules are nested under `hagolua/` rather than `lua/`, so the
repository root *is* the module root: no path juggling, and the native library
sits next to the code that loads it.

## Documentation

- [Index](docs/README.md) — every page in one place
- [Wire protocol](docs/protocol.md) — dispatch, headers, `Result`, errors
- [Login](docs/login.md) and [two sessions](docs/session.md)
- [Parties](docs/party.md) — ref/`cid`, card, people and seats
- [Realtime](docs/realtime.md) — `/ikxd_cproxy` and `InnerV2`
- [Decompiled-code coverage](docs/coverage.md) — what was read in the app, where,
  and what is still missing
- [APK inventory](docs/inventory/README.md) and [areas](docs/areas/INDEX.md) —
  every route, message, permission and native library the dump contains

## Status

Works for login (Google, guest), for arbitrary RPCs, for party
resolve/enter/send, and for the realtime channel (frames, join/leave,
heartbeat). The message specs cover the messages the client itself decodes;
callers can define more with `hagolua.proto.define` without touching this
repository. Realtime is the one part that depends on the network letting the
WebSocket upgrade through: when it does not, dispatch calls keep working and
replies still arrive for whatever you asked for.

## License

MIT — see [LICENSE](LICENSE).
