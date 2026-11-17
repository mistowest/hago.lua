# Two sessions

Logging in with Google produces **two** independent credentials, and keeping
them apart is what makes the flow pleasant:

```
   browser                     this client                Hago
      │                            │                       │
      │  1. consent (PKCE)         │                       │
      │ ──────────────────────────►│                       │
      │      code                  │                       │
      │ ◄──────────────────────────│                       │
      │                            │  2. code → tokens     │
      │                            │ ─────────────────────►│ Google
      │                            │     access_token      │
      │                            │  ← ───────────────────│
      │                            │                       │
      │                            │  .google-oauth.json   │  ← OAuth session
      │                            │  (access + refresh)   │
      │                            │                       │
      │                            │  3. thirdparty/login  │
      │                            │ ─────────────────────►│ Hago
      │                            │  s_session → c_auth   │
      │                            │                       │
      │                            │  .session.json        │  ← Hago session
```

| | Google session | Hago session |
| --- | --- | --- |
| Answers | "who are you to Google" | "who are you to Hago" |
| File | `.google-oauth.json` | `.session.json` |
| Lives for | access token ~1 h, refresh token until revoked | the server's token lifetime |
| Renewed by | a refresh call, no browser | the login RPC, using a Google token |
| Can be shared | never (it is your Google identity) | never (it is your account) |

The client only ever sends the Hago session. The Google session exists to
obtain the next Hago session without a browser.

## Stage 1 — the Google session

```sh
luajit tools/login.lua --oauth-login --client-id "$CLIENT_ID" --google-only
```

This opens the consent page with PKCE (`S256`), catches the redirect on
`http://127.0.0.1:<port>/`, exchanges the code and writes:

```json
{
  "client_id": "<your desktop-app client id>",
  "client_secret": "",
  "tokens": {
    "access_token": "...",
    "id_token": "...",
    "refresh_token": "...",
    "expires_at": 1794936012000,
    "email": "you@example.com",
    "user_id": "1234567890",
    "token_type": "Bearer",
    "scope": "openid email profile"
  }
}
```

`expires_at` is a Unix timestamp in **milliseconds**. `refresh_token` is only
present because the flow asks for `access_type=offline` and `prompt=consent`;
without it every login would need a browser.

The Google client must be your own project's, of type *Desktop app*, with the
loopback redirect allowed. Hago's own client cannot be used for this: Google
rejects loopback redirects for web clients, and a foreign `id_token` is
rejected by Hago anyway (see [login.md](login.md)).

## Stage 2 — the Hago session

```sh
luajit tools/login.lua --oauth-refresh --write
```

`--oauth-refresh` reads `.google-oauth.json`, refreshes the access token if it
is about to expire, calls `/v4/api/thirdparty/login`, and writes the session:

```json
{
  "uid": "17214523902",
  "token": "<c_auth>,<s_t>",
  "env": "prod",
  "lang": "en_br",
  "device_id": "6d1f8e2a...",
  "device_type": "DesktopECHO Ika Android",
  "app_ver": "55602",
  "pcid": "..."
}
```

`token` is stored **raw**. It is percent-encoded only when it goes on the wire
(`Session:header_token()`), so the file can be inspected and compared without
decoding escapes.

The device identity is stored with the token because the server binds them: a
token presented from a different `X-DeviceId` is refused. Both stages read the
device from an existing session file, which is why re-login keeps the same
account and the same device. `--new-device` starts from a fresh identity.

## Both at once

`--oauth-login` without `--google-only` does stage 1 and stage 2 in one go:

```sh
luajit tools/login.lua --oauth-login --client-id "$CLIENT_ID" --write
```

That is the first run. After it, stage 2 alone is enough.

## When each one expires

| Symptom | What expired | What to run |
| --- | --- | --- |
| `--oauth-refresh` prints `access token refreshed` | the Google access token, refresh token still good | nothing else, it already ran |
| dispatch answers `20453` (`Get the third party's openid failed`) | the **Hago** token | `luajit tools/login.lua --oauth-refresh --write` |
| `--oauth-refresh` fails with `no refresh token` or Google says `invalid_grant` | the Google refresh token (revoked, password changed, project rotated) | stage 1 again with a browser |

A quick way to ask whether a session still works:

```sh
luajit tools/session.lua            # what the file says
luajit tools/session.lua --check    # one live call
```

The dispatch host answers `408`/`5xx` now and then, so `--check` retries
transient failures (`rest.transient` knows which ones) before giving up. It is
deliberately limited to reads: retrying `SendMsg` would post the message twice.

## Where they live

Both files are written with mode `0600` and are in `.gitignore`. On Windows the
mode does not exist: the files inherit the ACL of the profile directory, so the
same rule applies — keep them out of the repository. They are credentials: do
not commit them, do not paste them in an issue, and delete them when you are
done with the account. `--session FILE` and `--store FILE` move them somewhere
else, which is handy for keeping several accounts apart:

```sh
luajit tools/login.lua --oauth-refresh --store .acct-b-oauth.json --session .acct-b.json --write
```

## In code

The CLI is a thin layer over the library; the same two stages are:

```lua
local hago = require("hagolua")

-- stage 1: Google (browser once)
local tokens = hago.oauth.login({ client_id = CLIENT_ID, port = 8080 })
local store = { client_id = CLIENT_ID, tokens = tokens }
hago.oauth.save_store(".google-oauth.json", store)

-- stage 2: Hago
local tokens_now = hago.oauth.ensure_tokens(store)          -- refreshes if needed
local result = hago.login.google_login(tokens_now)         -- platform 6
result.session:save(".session.json")

-- later, and everywhere else
local client = hago.client(hago.load_session(".session.json"))
local reply = client.base.api.entry.get:response("\8\1")
```

`hago.oauth.login` needs a browser; everything else is non-interactive, which is
why the first run is the only one that has to be supervised.
