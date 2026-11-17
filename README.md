# hago.lua

An unofficial Hago client written in LuaJIT, with the pieces Lua is bad at done
in Rust and loaded through [mlua](https://docs.rs/mlua).

The whole protocol is HTTP: one POST to a dispatch path, the service and method
in headers, a protobuf body, a protobuf reply that always carries a
`common.Result`. Logging in is a JSON form POST to a second host, with two
signatures derived from the device id. This project reimplements both sides, so
a script can log in, walk the route table and call any RPC the app calls.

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
| Client | `hagolua/client.lua` | namespaced access: `client.base.api.entry.get` |
| Login | `hagolua/login.lua`, `hagolua/oauth.lua` | third-party/guest login, Google loopback + PKCE |
| Session | `hagolua/config.lua` | device identity, hosts, 0600 session files |

Only the native core needs to know about TLS and ciphers; everything else is
plain Lua and easy to read or change.

## Requirements

- LuaJIT 2.1 (the code uses `ffi` and `bit`)
- LuaJIT headers to build the core (`luajit-devel`, or a copy under
  `.deps/luajit/include`)
- A Rust toolchain (`cargo`)

`build.sh` looks for the headers in `$LUA_INC`, then `.deps/luajit/include`,
then the usual system prefixes; `$LUA_LIB` and `$LUA_LIB_NAME` work the same
way.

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

## Quick start

```lua
local hago = require("hagolua")

local session = hago.load_session(".session.json")   -- written by tools/login.lua
local client = hago.client(session)

local reply = client.base.api.entry.get:response("\8\1")
print(reply:ok(), reply:code())                      -- true  0
```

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

## Login

Hago only accepts third-party identities (Google, Facebook, Apple, phone), so
there is no password to store: a session is a `uid` plus the `X-Auth-Token`
returned by the login RPC, bound to the device id that asked for it.

The simplest path is to bring a Google token you already have:

```sh
luajit tools/login.lua --access-token "$ACCESS_TOKEN" --write
```

For a browser flow with an OAuth client you own (type *Desktop app*):

```sh
luajit tools/login.lua --oauth-login --client-id "$CLIENT_ID" --write
luajit tools/login.lua --oauth-refresh --write      # later, no browser
```

`tools/login.lua --help` lists the rest (guest login, `--env test`, `--json`,
`--new-device`). The session lands in `.session.json` with mode `0600`; the
OAuth refresh token in `.google-oauth.json`, also `0600`. Both are in
`.gitignore`.

Hago resolves the Google token at Google, so any client's `access_token` works.
The `id_token` is audience-checked against Hago's own client id and is rejected
with `20453` when it comes from another client — pass `--access-token`.

See [docs/login.md](docs/login.md) for the signatures and the error codes, and
[docs/protocol.md](docs/protocol.md) for the wire format.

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
core/                        Rust crate (cdylib, loaded by mlua)
hagolua/                     Lua modules; the only entry point is require("hagolua")
hagolua/_lib/                build output (gitignored)
hagolua/endpoints.lua        generated route table
tools/gen_endpoints.lua      route-table generator
tools/login.lua              login CLI
tests/                       self-contained test runner and cases
docs/                        protocol and login notes
```

The Lua modules are nested under `hagolua/` rather than `lua/`, so the
repository root *is* the module root: no path juggling, and the native library
sits next to the code that loads it.

## Status

Works for login and for arbitrary RPCs. The message specs cover the few
messages the client itself decodes; callers can define more with
`hagolua.proto.define` without touching this repository. Server-side pushes
(websocket/`ikxd_cproxy`) are not implemented.

## License

MIT — see [LICENSE](LICENSE).
