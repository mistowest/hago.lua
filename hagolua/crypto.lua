-- Crypto helpers the login needs.
--
-- The primitives live in the Rust core (OpenSSL-grade block cipher, MD5,
-- SHA-256); this module only knows the *derivations* the app uses.

local core = require("hagolua.core")

local M = {}

-- Fixed IV the native code passes to 3DES-CBC on every call.
M.IV = "01234567"

--- Key derivation used by the timestamp signature and by `s_session`.
--- The first 24 characters of the SHA-256 hex digest, used as ASCII bytes.
function M.derive_key(seed)
  return core.sha256_hex(tostring(seed)):sub(1, 24)
end

--- `ts` = Base64(3DES-CBC(str(now_ms))) under the device-derived key.
function M.sign_timestamp(timestamp_ms, seed)
  local sealed = core.des3_encrypt(M.derive_key(seed), M.IV, tostring(timestamp_ms))
  return core.b64_encode(sealed)
end

function M.des3_cbc_encrypt(key, iv, data)
  return core.des3_encrypt(key, iv or M.IV, data)
end

function M.des3_cbc_decrypt(key, iv, data)
  return core.des3_decrypt(key, iv or M.IV, data)
end

function M.md5_hex(data)
  return core.md5_hex(data)
end

function M.sha256_hex(data)
  return core.sha256_hex(data)
end

function M.sha256_raw(data)
  return core.sha256_raw(data)
end

function M.b64_encode(data)
  return core.b64_encode(data)
end

function M.b64_decode(data)
  return core.b64_decode(data)
end

--- Base64url without padding (JWT segments, PKCE challenges).
function M.b64url(data)
  return (core.b64_encode(data):gsub("+", "-"):gsub("/", "_"):gsub("=+$", ""))
end

return M
