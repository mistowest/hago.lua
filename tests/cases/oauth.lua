-- OAuth helpers: PKCE, the consent URL, token shaping and the token store.

local hago = require("hagolua")
local core = hago.core
local crypto = hago.crypto
local oauth = hago.oauth

local CLIENT_ID = "1234-example.apps.googleusercontent.com"

local function mode_of(path)
  local pipe = io.popen("stat -c %a '" .. path .. "' 2>/dev/null")
  local mode = pipe:read("*l")
  pipe:close()
  return mode
end

return {
  ["pkce challenge is the sha256 of the verifier"] = function(t)
    local verifier, challenge = oauth.pkce_pair()
    t.ok(#verifier >= 43 and #verifier <= 128, "verifier length")
    t.equal(verifier:find("[^A-Za-z0-9%-._~]"), nil, "verifier alphabet")
    t.equal(challenge, crypto.b64url(core.sha256_raw(verifier)))
  end,

  ["every pkce pair is fresh"] = function(t)
    t.ok(oauth.pkce_pair() ~= oauth.pkce_pair())
  end,

  ["the consent url asks for offline access"] = function(t)
    local url = oauth.authorize_url({
      client_id = CLIENT_ID,
      redirect_uri = "http://127.0.0.1:8080/",
      state = "st",
      code_challenge = "ch",
    })
    t.ok(url:find("https://accounts.google.com/o/oauth2/v2/auth?", 1, true) == 1, url)
    t.ok(url:find("client_id=" .. CLIENT_ID, 1, true) ~= nil, url)
    t.ok(url:find("code_challenge_method=S256", 1, true) ~= nil, url)
    t.ok(url:find("access_type=offline", 1, true) ~= nil, url)
    t.ok(url:find("response_type=code", 1, true) ~= nil, url)
    t.ok(url:find("redirect_uri=http%3A%2F%2F127.0.0.1%3A8080%2F", 1, true) ~= nil, url)
  end,

  ["the consent url can pin an account"] = function(t)
    local url = oauth.authorize_url({
      client_id = CLIENT_ID, redirect_uri = "http://127.0.0.1:1/",
      state = "s", code_challenge = "c", login_hint = "a@b.c",
    })
    t.ok(url:find("login_hint=a%40b.c", 1, true) ~= nil, url)
  end,

  ["access tokens are shaped from the store"] = function(t)
    local tokens = {
      access_token = "at", id_token = "it", email = "a@b.c", user_id = "7",
    }
    local shaped = oauth.google_tokens(tokens, "access_token")
    t.equal(shaped.access_token, "at")
    t.equal(shaped.id_token, "")
    t.equal(shaped.email, "a@b.c")
    t.equal(shaped.user_id, "7")
  end,

  ["id tokens can be preferred instead"] = function(t)
    local shaped = oauth.google_tokens({ access_token = "at", id_token = "it" }, "id_token")
    t.equal(shaped.id_token, "it")
    t.equal(shaped.access_token, "")
  end,

  ["a missing credential fails loudly"] = function(t)
    t.fail(function()
      oauth.google_tokens({ access_token = "", id_token = "" }, "access_token")
    end, "no access_token")
  end,

  ["the store round trips and stays private"] = function(t)
    local path = os.tmpname()
    os.remove(path)
    local store = {
      client_id = CLIENT_ID,
      client_secret = "",
      tokens = { access_token = "at", refresh_token = "rt", expires_at = core.now_ms() + 60000 },
    }
    oauth.save_store(path, store)
    local loaded = oauth.load_store(path)
    local mode = mode_of(path)
    os.remove(path)

    t.equal(loaded.client_id, CLIENT_ID)
    t.equal(loaded.tokens.refresh_token, "rt")
    t.equal(mode, "600")
  end,

  ["a missing or broken store is nil"] = function(t)
    local path = os.tmpname()
    os.remove(path)
    t.equal(oauth.load_store(path), nil)

    local handle = assert(io.open(path, "w"))
    handle:write("not json")
    handle:close()
    t.equal(oauth.load_store(path), nil)
    os.remove(path)
  end,

  ["a valid access token is reused"] = function(t)
    local store = {
      tokens = { access_token = "at", expires_at = core.now_ms() + 3600000 },
    }
    local tokens, refreshed = oauth.ensure_tokens(store)
    t.equal(tokens.access_token, "at")
    t.equal(refreshed, false)
  end,

  ["an expired token without a refresh token fails"] = function(t)
    local store = { tokens = { access_token = "at", expires_at = core.now_ms() - 1000 } }
    t.fail(function()
      oauth.ensure_tokens(store)
    end, "no refresh token")
  end,

  ["a token reply becomes an expiring token set"] = function(t)
    local id_token = "x." .. crypto.b64url('{"email":"a@b.c","sub":"42"}') .. ".y"
    local before = core.now_ms()
    local tokens = oauth.tokens_from_reply({
      access_token = "at",
      id_token = id_token,
      refresh_token = "rt",
      token_type = "Bearer",
      scope = "openid email profile",
      expires_in = 3600,
    })
    t.equal(tokens.access_token, "at")
    t.equal(tokens.refresh_token, "rt")
    t.equal(tokens.email, "a@b.c")
    t.equal(tokens.user_id, "42")
    t.equal(tokens.expires_at >= before + 3600 * 1000, true, "expiry in ms")
    t.equal(tokens.expires_at <= core.now_ms() + 3600 * 1000, true, "expiry in ms")
  end,

  ["a reply without expires_in has no expiry"] = function(t)
    local tokens = oauth.tokens_from_reply({ access_token = "at" })
    t.equal(tokens.expires_at, 0)
    t.equal(tokens.email, "")
  end,
}
