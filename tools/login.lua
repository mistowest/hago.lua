#!/usr/bin/env luajit
-- Log in to Hago and (optionally) write a session file.
--
--   luajit tools/login.lua --oauth-login --client-id ID [--write]
--   luajit tools/login.lua --oauth-refresh [--write]
--   luajit tools/login.lua --guest [--write]
--   luajit tools/login.lua --access-token TOKEN [--id-token JWT] [--write]
--
-- The device identity is the one in the existing session file, so re-login
-- keeps working against the account's registered device. Use --new-device to
-- start from a fresh identity.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = {
  session = ".session.json",
  store = ".google-oauth.json",
  env = "prod",
  port = 8080,
  timeout = 300,
  prefer = "access_token",
  browser = true,
}

local USAGE = {
  { "--oauth-login", "browser flow, then the Hago session (needs --client-id)" },
  { "--google-only", "stop after the browser flow (OAuth session only)" },
  { "--oauth-refresh", "renew the access token from the stored refresh token" },
  { "--guest", "guest login, no third party" },
  { "--access-token TOKEN", "log in with a token you already have" },
  { "--id-token JWT", "use the id_token instead of the access_token" },
  { "--open-key VALUE", "override the open_key sent to the server" },
  { "--client-id ID", "OAuth client id (desktop app type)" },
  { "--client-secret SECRET", "OAuth client secret, if the client has one" },
  { "--port N", "loopback port for the browser redirect (default 8080)" },
  { "--timeout N", "seconds to wait for the redirect (default 300)" },
  { "--session FILE", "session file to read/write (default .session.json)" },
  { "--store FILE", "OAuth store file (default .google-oauth.json)" },
  { "--env NAME", "prod (default) or test" },
  { "--new-device", "ignore the device in the existing session" },
  { "--no-browser", "print the URL instead of opening a browser" },
  { "--write", "save the resulting session" },
  { "--json", "print the result as JSON" },
}

local function usage()
  io.write("usage: luajit tools/login.lua [options]\n\n")
  for _, row in ipairs(USAGE) do
    io.write(string.format("  %-22s %s\n", row[1], row[2]))
  end
end

local index = 1
while index <= #arg do
  local name = arg[index]
  local function value()
    local next_value = arg[index + 1]
    if not next_value then
      io.stderr:write(name, " needs a value\n")
      os.exit(2)
    end
    index = index + 2
    return next_value
  end

  if name == "--oauth-login" then
    opts.oauth_login = true
    index = index + 1
  elseif name == "--google-only" then
    opts.google_only = true
    index = index + 1
  elseif name == "--oauth-refresh" then
    opts.oauth_refresh = true
    index = index + 1
  elseif name == "--guest" then
    opts.guest = true
    index = index + 1
  elseif name == "--access-token" then
    opts.access_token = value()
  elseif name == "--id-token" then
    opts.id_token = value()
    opts.prefer = "id_token"
  elseif name == "--open-key" then
    opts.open_key = value()
  elseif name == "--client-id" then
    opts.client_id = value()
  elseif name == "--client-secret" then
    opts.client_secret = value()
  elseif name == "--port" then
    opts.port = tonumber(value())
  elseif name == "--timeout" then
    opts.timeout = tonumber(value())
  elseif name == "--session" then
    opts.session = value()
  elseif name == "--store" then
    opts.store = value()
  elseif name == "--env" then
    opts.env = value()
  elseif name == "--new-device" then
    opts.new_device = true
    index = index + 1
  elseif name == "--no-browser" then
    opts.browser = false
    index = index + 1
  elseif name == "--write" then
    opts.write = true
    index = index + 1
  elseif name == "--json" then
    opts.json = true
    index = index + 1
  elseif name == "--help" or name == "-h" then
    usage()
    os.exit(0)
  else
    io.stderr:write("unknown option ", name, "\n")
    usage()
    os.exit(2)
  end
end

local mode_count = 0
for _, flag in ipairs({ "oauth_login", "oauth_refresh", "guest" }) do
  if opts[flag] then
    mode_count = mode_count + 1
  end
end
if opts.access_token or opts.id_token then
  mode_count = mode_count + 1
end
if mode_count ~= 1 then
  io.stderr:write("pick exactly one login mode\n")
  usage()
  os.exit(2)
end

-- -- device identity -------------------------------------------------------

local device
if not opts.new_device then
  local ok, saved = pcall(hago.load_session, opts.session)
  if ok then
    device = saved.device
    opts.env = saved.env or opts.env
  end
end
device = device or hago.device({})

local login_host = opts.env == "test" and hago.login.TEST_LOGIN_HOST or hago.login.LOGIN_HOST

-- -- run -------------------------------------------------------------------

local session, reply

if opts.oauth_login then
  if not opts.client_id then
    io.stderr:write("--oauth-login needs --client-id\n")
    os.exit(2)
  end
  local tokens = hago.oauth.login({
    client_id = opts.client_id,
    client_secret = opts.client_secret,
    port = opts.port,
    timeout = opts.timeout,
    open_browser = opts.browser,
  })
  local store = hago.oauth.load_store(opts.store) or {}
  store.client_id = opts.client_id
  store.client_secret = opts.client_secret or store.client_secret or ""
  store.tokens = tokens
  hago.oauth.save_store(opts.store, store)
  io.stderr:write(string.format("oauth session saved to %s (refresh token: %s)\n",
    opts.store, tokens.refresh_token ~= "" and "yes" or "no"))

  if opts.google_only then
    -- step 1 only: no Hago session yet
    local payload = {
      store = opts.store,
      email = tokens.email,
      user_id = tokens.user_id,
      expires_at = tokens.expires_at,
      refresh_token = tokens.refresh_token ~= "",
    }
    if opts.json then
      print(hago.core.json_encode(payload))
    else
      print(string.format("store      %s", opts.store))
      print(string.format("email      %s", tokens.email ~= "" and tokens.email or "-"))
      print(string.format("expires_at %d", tokens.expires_at))
      print(string.format("refresh    %s", payload.refresh_token and "stored" or "missing"))
    end
    os.exit(0)
  end

  local result = hago.login.thirdparty_login({
    platform = hago.login.PLATFORM_GOOGLE,
    access_token = tokens.access_token,
    id_token = opts.prefer == "id_token" and tokens.id_token or "",
    mail = tokens.email,
    device = device,
    host = login_host,
    timeout = 60,
  })
  session, reply = result.session, result.reply

elseif opts.oauth_refresh then
  local store = hago.oauth.load_store(opts.store)
  if not store then
    io.stderr:write("no OAuth store at ", opts.store, "\n")
    os.exit(1)
  end
  local tokens, refreshed = hago.oauth.ensure_tokens(store)
  hago.oauth.save_store(opts.store, store)
  io.stderr:write(refreshed and "access token refreshed\n" or "access token still valid\n")
  local result = hago.login.thirdparty_login({
    platform = hago.login.PLATFORM_GOOGLE,
    access_token = tokens.access_token,
    id_token = opts.prefer == "id_token" and tokens.id_token or "",
    mail = tokens.email,
    device = device,
    host = login_host,
    timeout = 60,
  })
  session, reply = result.session, result.reply

elseif opts.guest then
  local result = hago.login.guest_login({ device = device, host = login_host, timeout = 60 })
  session, reply = result.session, result.reply

else
  local result = hago.login.thirdparty_login({
    platform = hago.login.PLATFORM_GOOGLE,
    access_token = opts.access_token or "",
    id_token = opts.id_token or "",
    open_key = opts.open_key,
    device = device,
    host = login_host,
    timeout = 60,
  })
  session, reply = result.session, result.reply
end

session.env = opts.env

-- -- output ----------------------------------------------------------------

if opts.json then
  local payload = {
    uid = session.uid,
    nick = session.nickname,
    avatar = session.avatar,
    env = session.env,
    device_id = session.device.device_id,
    token_prefix = session.token:sub(1, 12) .. "...",
    reply_code = tostring(reply.result_code or ""),
    reply_desc = tostring(reply.result_desc or ""),
  }
  print(hago.core.json_encode(payload))
else
  print(string.format("uid       %s", session.uid))
  if session.nickname then
    print(string.format("nick      %s", session.nickname))
  end
  print(string.format("env       %s", session.env))
  print(string.format("device_id %s", session.device.device_id))
  print(string.format("token     %s...", session.token:sub(1, 12)))
end

if opts.write then
  local path = session:save(opts.session)
  io.stderr:write("session written to ", path, "\n")
end
