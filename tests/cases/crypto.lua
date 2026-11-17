-- Primitives and the derivations built on them.

local core = require("hagolua.core")
local crypto = require("hagolua.crypto")

-- key = "0123456789abcdef01234567", iv = "01234567", pt = "1234567890"
-- openssl enc -des-ede3-cbc -K <keyhex> -iv <ivhex>
local VECTOR = "c45f11772d71c3c47cb5ae020d4ae09f"
local KEY = "0123456789abcdef01234567"
local IV = "01234567"

local function from_hex(text)
  return (text:gsub("%x%x", function(pair)
    return string.char(tonumber(pair, 16))
  end))
end

return {
  ["3DES matches openssl"] = function(t)
    t.equal(crypto.b64_encode(crypto.des3_cbc_encrypt(KEY, IV, "1234567890")),
      "xF8Rdy1xw8R8ta4CDUrgnw==")
  end,

  ["3DES decrypts back"] = function(t)
    local sealed = from_hex(VECTOR)
    t.equal(crypto.des3_cbc_decrypt(KEY, IV, sealed), "1234567890")
  end,

  ["3DES pads to the block size"] = function(t)
    t.equal(#crypto.des3_cbc_encrypt(KEY, IV, ""), 8)
    t.equal(#crypto.des3_cbc_encrypt(KEY, IV, "12345678"), 16)
  end,

  ["3DES rejects a short key"] = function(t)
    t.fail(function()
      crypto.des3_cbc_encrypt("short", IV, "x")
    end, "24 bytes")
  end,

  ["md5 digests match the reference"] = function(t)
    t.equal(crypto.md5_hex("abc"), "900150983cd24fb0d6963f7d28e17f72")
    t.equal(crypto.md5_hex(""), "d41d8cd98f00b204e9800998ecf8427e")
  end,

  ["sha256 digests match the reference"] = function(t)
    t.equal(crypto.sha256_hex("abc"),
      "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
    t.equal(#core.sha256_raw("abc"), 32)
  end,

  ["base64 roundtrips binary"] = function(t)
    local raw = "\0\1\2\255\254"
    t.equal(crypto.b64_decode(crypto.b64_encode(raw)), raw)
    t.equal(crypto.b64_encode("oi"), "b2k=")
  end,

  ["base64url drops padding and uses -_"] = function(t)
    local encoded = crypto.b64url("\251\255")
    t.equal(encoded:find("[+/=]"), nil)
  end,

  ["derive_key is the first 24 hex chars"] = function(t)
    local digest = crypto.sha256_hex("device-1")
    t.equal(crypto.derive_key("device-1"), digest:sub(1, 24))
    t.equal(#crypto.derive_key("device-1"), 24)
  end,

  ["derive_key is stable"] = function(t)
    t.equal(crypto.derive_key("x"), crypto.derive_key("x"))
    t.ok(crypto.derive_key("x") ~= crypto.derive_key("y"))
  end,

  ["sign_timestamp is base64 of the sealed digits"] = function(t)
    local signed = crypto.sign_timestamp("1758000000000", "device-1")
    local plain = crypto.des3_cbc_decrypt(crypto.derive_key("device-1"), crypto.IV,
      crypto.b64_decode(signed))
    t.equal(plain, "1758000000000")
  end,

  ["rand_bytes returns distinct strings"] = function(t)
    t.equal(#core.rand_bytes(16), 16)
    t.ok(core.rand_bytes(16) ~= core.rand_bytes(16))
  end,

  ["rand_bytes validates the length"] = function(t)
    t.fail(function()
      core.rand_bytes(0)
    end, "count")
    t.fail(function()
      core.rand_bytes(2048)
    end, "count")
  end,
}
