# The native core

`core/` is a Rust cdylib loaded by `hagolua/core.lua`. It exists so the Lua side
never has to deal with TLS, ciphers, JSON or a WebSocket framing state machine:
the protocol lives in Lua, the plumbing lives here.

```lua
local core = require("hagolua.core")

core.post(url, body, headers, timeout_ms)
```

`hagolua/core.lua` appends `hagolua/_lib` to `package.cpath` before requiring the
library, so `require("hagolua")` works after `./build.sh` with no environment
setup. Strings cross the boundary as byte strings; a failure on the Rust side
raises a Lua error with a readable message.

## Exports

| Function | Returns |
| --- | --- |
| `post(url, body?, headers?, timeout_ms?)` | `{status, body, headers, elapsed_ms, final_url}` |
| `get(url, headers?, timeout_ms?)` | same; follows redirects and reports `final_url` |
| `serve_redirect(port, timeout_ms?)` | the query parameters of one loopback request, plus `code`, `state`, `error` |
| `sleep_ms(ms)` | nothing; capped at 60 s |
| `des3_encrypt(key, iv, data)` | bytes (3DES-CBC, PKCS#7, 24-byte key) |
| `des3_decrypt(key, iv, data)` | bytes |
| `md5_hex(data)` / `sha256_hex(data)` | lowercase hex |
| `sha256_raw(data)` | 32 bytes |
| `rand_bytes(n)` | `n` bytes from the OS random source (1..1024) |
| `b64_encode(data)` / `b64_decode(text)` | text / bytes |
| `json_encode(value)` / `json_decode(text)` | text / Lua value |
| `now_ms()` | milliseconds since the epoch |
| `uuid4()` | a random UUID string |
| `ws_open(url, headers?, timeout_ms?)` | a socket handle (see below) |
| `gunzip(data)` | the inflated bytes |

`post` and `get` raise when the request never completes (DNS, TLS, timeout).
They do **not** raise for a non-200 status: the status is in the table, and
`hagolua.rest` is what turns it into a typed error. `get` keeps the connection
pool and follows up to 10 redirects.

`des3_encrypt`/`des3_decrypt` reject a key that is not 24 bytes, and
`b64_decode` rejects input that is not valid base64.

## The socket handle

`ws_open` returns a userdata, not a table:

| Method | Result |
| --- | --- |
| `send(bytes)` | nothing; sends a binary frame |
| `recv(timeout_ms?)` | bytes, or `nil, "timeout"` / `nil, "closed"` |
| `close()` | nothing; repeated calls are harmless |
| `url()` | the URL that was opened |
| `alive()` | whether the handle still holds a socket |

Notes:

- The handshake is blocking, with `timeout_ms` (default 15000) applied to
  connect and to later reads.
- A server `Ping` is answered with a `Pong`; a `Close` comes back as
  `nil, "closed"`.
- Text frames are returned as bytes; the caller decides what they mean.
- A handshake refused with a non-101 status raises
  `websocket handshake rejected: HTTP <status>`.
- The handle owns the socket. Dropping it without `close()` still closes the
  TCP connection (the Rust `Drop` runs), but `close()` is the explicit path.

## Building

```sh
./build.sh
```

`build.sh` asks Cargo for a release build of `core/`, then copies the shared
object into `hagolua/_lib/hago_core.so`. LuaJIT headers are looked up in
`$LUA_INC`, then `.deps/luajit/include`, then the usual system prefixes;
`$LUA_LIB` and `$LUA_LIB_NAME` work the same way for the linker. The output is
gitignored.

On Windows the same build is `build.ps1`: it produces `hagolua\_lib\hago_core.dll`
and is the reason `hagolua/core.lua` looks for both the `.so` and the `.dll`
name in `package.cpath`. The build itself needs no LuaJIT headers: mlua emits
the import table for `lua51.dll`, which is the copy `luajit.exe` loads at run
time. `README.md` covers the command and the explicit-link fallback.
