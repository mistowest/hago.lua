-- Login: turn a third-party identity into a Hago session.
--
-- The server accepts JSON form POSTs under /uaas and answers JSON — not the
-- y-micro RPC. Google is platform 6; the credential it accepts is a Google
-- `access_token` (or an `id_token` minted for its own web client).
--
-- Two signatures go in the body, both derived from the device id:
--
--   ts    = Base64(3DES-CBC(str(now_ms)))  under  SHA256hex(device_id)[:24]
--   nonce = MD5(ts .. str(now_ms))
--
-- The reply for 5.56.2 carries `s_session` (3DES) and `s_t`; the token is
-- `quote(c_auth .. "," .. s_t)`, with `c_auth` sealed under the raw 24-char
-- `sSessionKey` that comes inside `s_session`.

local core = require("hagolua.core")
local config = require("hagolua.config")
local crypto = require("hagolua.crypto")

local M = {}

M.APP_ID = "ikxd"
M.DEV_TYPE = "11"
M.APP_NAME = "hago"

M.PLATFORM_GOOGLE = 6
M.PLATFORM_FACEBOOK = 4

M.LOGIN_HOST = "https://i.ihago.net/uaas"
M.TEST_LOGIN_HOST = "https://i-test.ihago.net/uaas"

M.PATH_THIRDPARTY = "/v4/api/thirdparty/login"
M.PATH_GUEST = "/v4/api/guest/login"
M.PATH_USER_CHECK = "/v4/api/userCheck"

M.OK_CODES = { ["0000"] = true, ["00000"] = true }

-- The Google *web* client id the app was built with. `open_key` must carry it:
-- an empty value makes the server answer 20453 even with a valid token.
M.GOOGLE_WEB_CLIENT_ID = "167520552197-mmtvho540jknh91gc5a90m2bgh2p3ckh.apps.googleusercontent.com"
M.GOOGLE_TOKEN_URL = "https://oauth2.googleapis.com/token"
M.GOOGLE_AUTH_URL = "https://accounts.google.com/o/oauth2/v2/auth"

local ERROR_MESSAGES = {
  ["20453"] = "Get the third party's openid failed",
  ["20405"] = "Incorrect password",
  ["10002"] = "parameter error",
}

local function fail(code, message, extra)
  local err = {
    kind = "login",
    code = tostring(code or "?"),
    message = message or ERROR_MESSAGES[tostring(code)] or "",
  }
  for key, value in pairs(extra or {}) do
    err[key] = value
  end
  error(err, 0)
end

--- urlencode a form (space as %20, like the app).
function M.encode_form(form)
  local fields = {}
  for name, value in pairs(form) do
    fields[#fields + 1] = config.percent_encode(name) .. "=" .. config.percent_encode(value)
  end
  table.sort(fields)
  return table.concat(fields, "&")
end

--- Headers the login POST needs: the device set plus a form content type.
function M.login_headers(device)
  local headers = device:header_map()
  headers["Content-Type"] = "application/x-www-form-urlencoded"
  headers["User-Agent"] = config.DEFAULT_USER_AGENT
  return headers
end

--- POST a form and decode the JSON reply. Raises `{kind="login"}` on failure.
function M.form_post(url, form, headers, timeout)
  local reply = core.post(url, M.encode_form(form), headers, math.floor((timeout or 20) * 1000))
  if reply.status ~= 200 then
    fail(tostring(reply.status), (reply.body or ""):sub(1, 200), { path = url })
  end
  local ok, decoded = pcall(core.json_decode, reply.body or "")
  if not ok then
    fail("bad-json", (reply.body or ""):sub(1, 200), { path = url })
  end
  return decoded
end

local function country_fields(device)
  return {
    sim_country = device.reg_country:upper(),
    sys_country = device.region:upper(),
    network_country = device.region:upper(),
    sys_lang = device.lang,
    vpn = "0",
  }
end

--- Body for `/v4/api/thirdparty/login` (key set mirrors the native builder).
function M.thirdparty_params(opts)
  local device = opts.device
  local ts_raw = tostring(opts.timestamp_ms or core.now_ms())
  local ts_signed = crypto.sign_timestamp(ts_raw, device.device_id)
  local nonce = crypto.md5_hex(ts_signed .. ts_raw)

  local open_key = opts.open_key
  if open_key == nil then
    open_key = opts.platform == M.PLATFORM_GOOGLE and M.GOOGLE_WEB_CLIENT_ID or ""
  end

  local params = {
    ts = ts_signed,
    open_id = opts.user_id or "",
    mail = opts.mail or "",
    open_source = tostring(opts.platform),
    access_token = opts.access_token or "",
    id_token = opts.id_token or "",
    open_key = open_key,
    device_id = device.device_id,
    dev_type = M.DEV_TYPE,
    appId = opts.app_id or M.APP_ID,
    nonce = nonce,
    app = opts.include_app and M.APP_NAME or "",
  }
  for name, value in pairs(country_fields(device)) do
    params[name] = value
  end
  return params
end

--- Body for `/v4/api/guest/login`.
function M.guest_params(opts)
  local device = opts.device
  local ts_raw = tostring(opts.timestamp_ms or core.now_ms())
  local params = {
    ts = crypto.sign_timestamp(ts_raw, device.device_id),
    device_id = device.device_id,
    dev_type = M.DEV_TYPE,
    timestamp = ts_raw,
    appId = M.APP_ID,
    app = M.APP_NAME,
  }
  for name, value in pairs(country_fields(device)) do
    params[name] = value
  end
  return params
end

--- Decrypt `s_session`: 3DES-CBC under the device-derived key.
function M.decrypt_s_session(raw, device)
  local ok, plain = pcall(crypto.des3_cbc_decrypt, crypto.derive_key(device.device_id),
    crypto.IV, crypto.b64_decode(raw))
  if not ok then
    fail("s_session", "cannot decode s_session: " .. tostring(plain))
  end
  local ok_json, info = pcall(core.json_decode, plain)
  if not ok_json then
    fail("s_session", "s_session is not JSON: " .. tostring(info))
  end
  return info
end

--- The `c_auth` half of the token: 3DES under the raw `sSessionKey`.
function M.client_auth(session_key, uid, timestamp_ms)
  if #session_key ~= 24 then
    fail("c_auth", string.format("session key must be 24 bytes, got %d", #session_key))
  end
  local stamp = tostring(timestamp_ms or core.now_ms())
  local payload = string.format('{"uuid":%d,"timestamp":%d}', tonumber(uid) or 0, tonumber(stamp) or 0)
  local ok, sealed = pcall(crypto.des3_cbc_encrypt, session_key, crypto.IV, payload)
  if not ok then
    fail("c_auth", "cannot build c_auth: " .. tostring(sealed))
  end
  return crypto.b64_encode(sealed)
end

--- Build a Session from a login reply; raises on a business error.
function M.session_from_reply(reply, device)
  local code = tostring(reply.result_code or "")
  if not M.OK_CODES[code] then
    fail(code ~= "" and code or "?", reply.result_desc)
  end

  if reply.s_session and reply.s_t then
    local info = M.decrypt_s_session(tostring(reply.s_session), device)
    local uid = tostring(info.uuid or reply.uuid or reply.h_open_id or "")
    local session_key = tostring(info.sSessionKey or "")
    if uid == "" or session_key == "" then
      fail(code, "login reply has no uuid/sSessionKey")
    end
    local token = M.client_auth(session_key, uid) .. "," .. tostring(reply.s_t)
    return config.session({
      uid = uid,
      token = token,
      nickname = reply.nick,
      avatar = reply.avatar,
      device = device,
    })
  end

  local uid = tostring(reply.uuid or reply.uid or "")
  local token = tostring(reply.token or "")
  if uid == "" or token == "" then
    fail(code, "login reply has no uuid/token")
  end
  return config.session({
    uid = uid, token = token, nickname = reply.nick, avatar = reply.avatar, device = device,
  })
end

--- POST `/v4/api/thirdparty/login` and return `{reply=, session=}`.
function M.thirdparty_login(opts)
  local device = opts.device or config.device()
  local form = M.thirdparty_params({
    platform = opts.platform,
    app_id = opts.app_id,
    access_token = opts.access_token,
    id_token = opts.id_token,
    user_id = opts.user_id,
    mail = opts.mail,
    device = device,
    open_key = opts.open_key,
  })
  local host = opts.host or M.LOGIN_HOST
  local reply = M.form_post(host .. M.PATH_THIRDPARTY, form, M.login_headers(device), opts.timeout)
  return { reply = reply, session = M.session_from_reply(reply, device) }
end

--- Log in with Google (platform 6) from tokens you already have.
function M.google_login(tokens, opts)
  opts = opts or {}
  return M.thirdparty_login({
    platform = M.PLATFORM_GOOGLE,
    user_id = "",
    access_token = tokens.access_token or "",
    id_token = tokens.id_token or "",
    mail = tokens.email or "",
    device = opts.device,
    host = opts.host,
    timeout = opts.timeout,
  })
end

--- POST `/v4/api/guest/login` and return `{reply=, session=}`.
function M.guest_login(opts)
  opts = opts or {}
  local device = opts.device or config.device()
  local form = M.guest_params({ device = device })
  local host = opts.host or M.LOGIN_HOST
  local reply = M.form_post(host .. M.PATH_GUEST, form, M.login_headers(device), opts.timeout)
  return { reply = reply, session = M.session_from_reply(reply, device) }
end

--- Claims of a JWT, decoded without verifying (it is our own credential).
function M.jwt_claims(token)
  local payload = tostring(token or ""):match("^[^.]+%.([^.]+)%.")
  if not payload then
    return {}
  end
  payload = payload:gsub("-", "+"):gsub("_", "/")
  payload = payload .. string.rep("=", (4 - #payload % 4) % 4)
  local ok, decoded = pcall(core.json_decode, crypto.b64_decode(payload))
  if not ok then
    return {}
  end
  return decoded
end

return M
