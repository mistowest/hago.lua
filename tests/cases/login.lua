-- Login: form building, signatures, and turning a reply into a session.

local core = require("hagolua.core")
local config = require("hagolua.config")
local crypto = require("hagolua.crypto")
local login = require("hagolua.login")

local DEVICE = config.device({ device_id = "6d1f8e2a-0000-4000-8000-000000000001" })

--- Build a reply shaped like the real third-party login for a given device.
local function login_reply(device, uid)
  local info = core.json_encode({
    uuid = tonumber(uid),
    sSessionKey = "0123456789abcdefghijklmn", -- 24 bytes
    nick = "someone",
  })
  local sealed = crypto.des3_cbc_encrypt(crypto.derive_key(device.device_id), crypto.IV, info)
  return {
    result_code = "00000",
    uuid = uid,
    s_session = crypto.b64_encode(sealed),
    s_t = "s-t-value",
    nick = "someone",
    avatar = "http://example.invalid/a.png",
  }
end

return {
  ["thirdparty params carry the device identity"] = function(t)
    local params = login.thirdparty_params({
      platform = login.PLATFORM_GOOGLE,
      device = DEVICE,
      timestamp_ms = 1758000000000,
      access_token = "ya29.token",
      mail = "a@b.c",
    })
    t.equal(params.device_id, DEVICE.device_id)
    t.equal(params.dev_type, "11")
    t.equal(params.appId, "ikxd")
    t.equal(params.open_source, "6")
    t.equal(params.access_token, "ya29.token")
    t.equal(params.mail, "a@b.c")
    t.equal(params.open_id, "")
    t.equal(params.app, "")
  end,

  ["open_key defaults to the app's Google web client"] = function(t)
    local params = login.thirdparty_params({
      platform = login.PLATFORM_GOOGLE, device = DEVICE, access_token = "x",
    })
    t.equal(params.open_key, login.GOOGLE_WEB_CLIENT_ID)
  end,

  ["open_key is empty for other platforms"] = function(t)
    local params = login.thirdparty_params({
      platform = login.PLATFORM_FACEBOOK, device = DEVICE,
    })
    t.equal(params.open_key, "")
  end,

  ["ts is a 3DES seal of the timestamp"] = function(t)
    local params = login.thirdparty_params({
      device = DEVICE, platform = login.PLATFORM_GOOGLE, timestamp_ms = 1758000000000,
    })
    local plain = crypto.des3_cbc_decrypt(crypto.derive_key(DEVICE.device_id), crypto.IV,
      crypto.b64_decode(params.ts))
    t.equal(plain, "1758000000000")
  end,

  ["nonce is md5(ts .. timestamp)"] = function(t)
    local params = login.thirdparty_params({
      device = DEVICE, platform = login.PLATFORM_GOOGLE, timestamp_ms = 1758000000000,
    })
    t.equal(params.nonce, crypto.md5_hex(params.ts .. "1758000000000"))
  end,

  ["signatures differ per device"] = function(t)
    local other = config.device({ device_id = "6d1f8e2a-0000-4000-8000-000000000002" })
    local a = login.thirdparty_params({ device = DEVICE, platform = 6, timestamp_ms = 1 })
    local b = login.thirdparty_params({ device = other, platform = 6, timestamp_ms = 1 })
    t.ok(a.ts ~= b.ts)
    t.ok(a.nonce ~= b.nonce)
  end,

  ["country fields are upper case"] = function(t)
    local params = login.thirdparty_params({ device = DEVICE, platform = 6, timestamp_ms = 1 })
    t.equal(params.sim_country, "BR")
    t.equal(params.sys_country, DEVICE.region:upper())
    t.equal(params.network_country, DEVICE.region:upper())
    t.equal(params.sys_lang, DEVICE.lang)
    t.equal(params.vpn, "0")
  end,

  ["guest params omit the third party"] = function(t)
    local params = login.guest_params({ device = DEVICE, timestamp_ms = 1758000000000 })
    t.equal(params.timestamp, "1758000000000")
    t.equal(params.device_id, DEVICE.device_id)
    t.equal(params.access_token, nil)
    t.equal(params.nonce, nil)
  end,

  ["encode_form is sorted and encodes everything"] = function(t)
    local form = login.encode_form({ b = "2", a = "1 2", c = "x/y" })
    t.equal(form, "a=1%202&b=2&c=x%2Fy")
  end,

  ["c_auth seals the uuid and timestamp"] = function(t)
    local sealed = login.client_auth("0123456789abcdefghijklmn", "42", 1758000000000)
    local plain = crypto.des3_cbc_decrypt("0123456789abcdefghijklmn", crypto.IV,
      crypto.b64_decode(sealed))
    t.equal(plain, '{"uuid":42,"timestamp":1758000000000}')
  end,

  ["c_auth rejects a wrong-size key"] = function(t)
    t.fail(function()
      login.client_auth("short", "1", 1)
    end, "24 bytes")
  end,

  ["a login reply becomes a session"] = function(t)
    local session = login.session_from_reply(login_reply(DEVICE, "77"), DEVICE)
    t.equal(session.uid, "77")
    t.equal(session.nickname, "someone")
    t.equal(session.device, DEVICE)
    -- token = quote(c_auth .. "," .. s_t)
    local first, second = session.token:match("^([^,]+),(.+)$")
    t.ok(first ~= nil, "token has two halves")
    t.equal(second, "s-t-value")
    local plain = crypto.des3_cbc_decrypt("0123456789abcdefghijklmn", crypto.IV,
      crypto.b64_decode(first))
    t.ok(plain:find('"uuid":77', 1, true) ~= nil)
  end,

  ["business errors carry their code"] = function(t)
    local ok, err = pcall(login.session_from_reply, { result_code = "20453" }, DEVICE)
    t.equal(ok, false)
    t.equal(err.kind, "login")
    t.equal(err.code, "20453")
    t.ok(err.message ~= "")
  end,

  ["a reply without credentials fails"] = function(t)
    local ok, err = pcall(login.session_from_reply,
      { result_code = "00000", uuid = "", token = "" }, DEVICE)
    t.equal(ok, false)
    t.equal(err.code, "00000")
  end,

  ["s_session must decrypt under the device key"] = function(t)
    local ok = pcall(login.decrypt_s_session, crypto.b64_encode("garbage!"), DEVICE)
    t.equal(ok, false)
  end,

  ["jwt claims are decoded without verification"] = function(t)
    local claims = login.jwt_claims("x." .. crypto.b64url('{"sub":"123","email":"a@b.c"}') .. ".y")
    t.equal(claims.sub, "123")
    t.equal(claims.email, "a@b.c")
    t.same(login.jwt_claims("nope"), {})
  end,
}
