-- Loader for the Rust core (`hagolua/_lib/hago_core.so` on POSIX,
-- `hago_core.dll` on Windows).
--
-- The library is looked up next to this module, so cloning the repository and
-- running the build script (`./build.sh` or `./build.ps1`) is enough: no
-- LUA_CPATH setup. Both extensions stay in the path; the loader simply ignores
-- the one that does not exist.

local here = (debug.getinfo(1, "S").source:gsub("^@", ""))
local dir = here:match("^(.*)[/\\][^/\\]*$") or "."

local libdir = dir .. "/_lib"
package.cpath = package.cpath .. ";" .. libdir .. "/?.so;" .. libdir .. "/?.dll"

local native = require("hago_core")

local M = {}

M.native = native
M.version = native.version

M.post = native.post
M.get = native.get
M.sleep_ms = native.sleep_ms
M.serve_redirect = native.serve_redirect
M.des3_encrypt = native.des3_encrypt
M.des3_decrypt = native.des3_decrypt
M.md5_hex = native.md5_hex
M.sha256_hex = native.sha256_hex
M.sha256_raw = native.sha256_raw
M.rand_bytes = native.rand_bytes
M.b64_encode = native.b64_encode
M.b64_decode = native.b64_decode
M.json_encode = native.json_encode
M.json_decode = native.json_decode
M.now_ms = native.now_ms
M.uuid4 = native.uuid4
M.ws_open = native.ws_open
M.gunzip = native.gunzip

return M
