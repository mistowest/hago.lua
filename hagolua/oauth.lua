-- Google OAuth: loopback redirect + PKCE, with an OAuth client you own.
--
-- Hago's own web client cannot be used in a browser flow, so the no-app path
-- needs a client of your own (type "Desktop app"). The authorization happens
-- once in a browser; the refresh token is stored so later logins need no
-- browser.
--
-- Hago accepts the `access_token` from that client (it resolves the token at
-- Google) but rejects the `id_token` of a foreign client, because the JWT
-- audience is checked against the app's own web client.

local core = require("hagolua.core")
local config = require("hagolua.config")
local crypto = require("hagolua.crypto")
local login = require("hagolua.login")
local platform = require("hagolua.platform")

local M = {}

M.DEFAULT_STORE = ".google-oauth.json"
M.SCOPE = "openid email profile"

local function random_bytes(count)
  local ok, raw = pcall(core.rand_bytes, count)
  if not ok then
    error("cannot get randomness: " .. tostring(raw), 0)
  end
  return raw
end

--- PKCE verifier/challenge pair (S256).
function M.pkce_pair()
  local verifier = crypto.b64url(random_bytes(32))
  local challenge = crypto.b64url(core.sha256_raw(verifier))
  return verifier, challenge
end

--- Build the consent URL. `prompt` is "consent" to force a refresh token.
function M.authorize_url(opts)
  local params = {
    client_id = assert(opts.client_id, "client_id is required"),
    redirect_uri = opts.redirect_uri,
    response_type = "code",
    scope = opts.scope or M.SCOPE,
    state = opts.state,
    code_challenge = opts.code_challenge,
    code_challenge_method = "S256",
    access_type = "offline",
    prompt = opts.prompt or "consent",
    include_granted_scopes = "true",
  }
  if opts.login_hint and opts.login_hint ~= "" then
    params.login_hint = opts.login_hint
  end
  return login.GOOGLE_AUTH_URL .. "?" .. login.encode_form(params)
end

--- Normalise a Google token reply: expiry in ms, claims pulled from the JWT.
function M.tokens_from_reply(reply)
  local claims = login.jwt_claims(reply.id_token or "")
  local expires_in = tonumber(reply.expires_in) or 0
  return {
    access_token = reply.access_token or "",
    id_token = reply.id_token or "",
    refresh_token = reply.refresh_token or "",
    token_type = reply.token_type or "",
    scope = reply.scope or "",
    expires_at = expires_in > 0 and (core.now_ms() + expires_in * 1000) or 0,
    email = claims.email or "",
    user_id = tostring(claims.sub or ""),
  }
end

--- Exchange an authorization code for tokens.
function M.exchange(opts)
  local form = {
    grant_type = "authorization_code",
    client_id = assert(opts.client_id, "client_id is required"),
    code = assert(opts.code, "code is required"),
    redirect_uri = opts.redirect_uri,
    code_verifier = opts.code_verifier,
  }
  if opts.client_secret and opts.client_secret ~= "" then
    form.client_secret = opts.client_secret
  end
  local reply = login.form_post(login.GOOGLE_TOKEN_URL, form, {
    ["Content-Type"] = "application/x-www-form-urlencoded",
  }, opts.timeout)
  return M.tokens_from_reply(reply)
end

--- Refresh an access token from a stored refresh token.
function M.refresh(opts)
  local form = {
    grant_type = "refresh_token",
    client_id = assert(opts.client_id, "client_id is required"),
    refresh_token = assert(opts.refresh_token, "refresh_token is required"),
  }
  if opts.client_secret and opts.client_secret ~= "" then
    form.client_secret = opts.client_secret
  end
  local reply = login.form_post(login.GOOGLE_TOKEN_URL, form, {
    ["Content-Type"] = "application/x-www-form-urlencoded",
  }, opts.timeout)
  local tokens = tokens_from_reply(reply)
  if tokens.refresh_token == "" then
    tokens.refresh_token = opts.refresh_token
  end
  return tokens
end

--- Full browser flow: open the consent page, catch the redirect, exchange.
function M.login(opts)
  local port = opts.port or 8080
  local redirect_uri = opts.redirect_uri or string.format("http://127.0.0.1:%d/", port)
  local verifier = crypto.b64url(random_bytes(32))
  local challenge = crypto.b64url(core.sha256_raw(verifier))
  local state = crypto.b64url(random_bytes(16))

  local url = M.authorize_url({
    client_id = opts.client_id,
    redirect_uri = redirect_uri,
    state = state,
    code_challenge = challenge,
    prompt = opts.prompt,
    login_hint = opts.login_hint,
  })

  io.stderr:write("Opening the consent page:\n", url, "\n")
  if opts.open_browser ~= false then
    platform.open_url(url)
  end
  io.stderr:write(string.format("Waiting for the redirect on %s ...\n", redirect_uri))

  local captured = core.serve_redirect(port, math.floor((opts.timeout or 300) * 1000))
  if captured.error ~= "" then
    error(string.format("Google returned %s", captured.error), 0)
  end
  if captured.state ~= state then
    error("state mismatch - aborting", 0)
  end
  if captured.code == "" then
    error("no code in the redirect", 0)
  end

  return M.exchange({
    client_id = opts.client_id,
    client_secret = opts.client_secret,
    code = captured.code,
    redirect_uri = redirect_uri,
    code_verifier = verifier,
  })
end

-- -- store ---------------------------------------------------------------

--- Persist client credentials and tokens as 0600 where the platform has POSIX
--- modes; on Windows the file inherits the ACL of the profile directory.
function M.save_store(path, store)
  path = path or M.DEFAULT_STORE
  local handle = assert(io.open(path, "w"))
  handle:write(core.json_encode(store), "\n")
  handle:close()
  platform.restrict(path)
  return path
end

function M.load_store(path)
  path = path or M.DEFAULT_STORE
  local handle = io.open(path, "r")
  if not handle then
    return nil
  end
  local raw = handle:read("*a")
  handle:close()
  local ok, store = pcall(core.json_decode, raw)
  if not ok or type(store) ~= "table" then
    return nil
  end
  return store
end

--- Tokens shaped for `hagolua.login.google_login` (`prefer` = id_token|access_token).
function M.google_tokens(tokens, prefer)
  prefer = prefer or "access_token"
  local shaped = {
    id_token = prefer == "id_token" and (tokens.id_token or "") or "",
    access_token = prefer == "access_token" and (tokens.access_token or "") or "",
    email = tokens.email or "",
    user_id = tokens.user_id or "",
  }
  if shaped.id_token == "" and shaped.access_token == "" then
    error("no " .. prefer .. " available", 0)
  end
  return shaped
end

--- Refresh if the access token expired, otherwise reuse it.
function M.ensure_tokens(store)
  local tokens = store.tokens or {}
  local expires_at = tonumber(tokens.expires_at) or 0
  local expired = expires_at <= core.now_ms() + 30000
  if tokens.access_token and tokens.access_token ~= "" and not expired then
    return tokens, false
  end
  if not tokens.refresh_token or tokens.refresh_token == "" then
    error("no refresh token in the store; run the browser flow again", 0)
  end
  local renewed = M.refresh({
    client_id = store.client_id,
    client_secret = store.client_secret,
    refresh_token = tokens.refresh_token,
  })
  store.tokens = renewed
  return renewed, true
end

return M
