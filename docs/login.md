# Login

> For the two credentials a Google login produces, and when each one has to be
> renewed, read [session.md](session.md) first. This page is the server side of
> the exchange.

Hago has no password login. A session is created by handing the server a
third-party identity token; the reply carries everything needed to sign every
following request.

Two hosts are involved:

| Purpose | Host | Path |
| --- | --- | --- |
| Account RPCs | `https://i.ihago.net/uaas` | `/v4/api/thirdparty/login`, `/v4/api/guest/login` |
| Everything else | `https://api.ihago.net` | `/ymicro/api` |

The test environment swaps `i.ihago.net` for `i-test.ihago.net` and
`api.ihago.net` for `api-test.ihago.net` (`--env test`).

## What the request needs

`POST /v4/api/thirdparty/login` with `Content-Type: application/x-www-form-urlencoded`
and the usual device headers. Besides the identity, the body carries:

| Field | Value |
| --- | --- |
| `access_token` | the third-party token |
| `id_token` | a JWT, only when it matches the app's own client |
| `open_source` | platform number: Google `6`, Facebook `4` |
| `open_key` | the app's Google **web** client id, empty for other platforms |
| `open_id` | empty when logging in with a token |
| `mail` | e-mail address, if the identity has one |
| `device_id` | the device's UUID |
| `dev_type` | `11` |
| `appId` | `ikxd` |
| `app` | `hago` for the browser/mobile paths, empty otherwise |
| `ts` | signed timestamp, see below |
| `nonce` | `MD5(ts ++ timestamp)` |
| `sim_country`, `sys_country`, `network_country`, `sys_lang`, `vpn` | device locale, countries upper-cased, `vpn=0` |

`open_key` is not decoration: an empty value makes the server answer `20453`
even with a perfectly valid Google token, because it compares the token's
audience against that client id.

`open_id` must stay empty on token logins; a non-empty value is rejected with
`20405`.

## The timestamp signature

Both `ts` and `nonce` are derived from the device id, so a session is only good
for the device that created it:

```
key   = SHA256hex(device_id)[1..24]        -- 24 ASCII characters, not bytes
ts    = Base64( 3DES-CBC( str(now_ms) ) )  -- key above, IV "01234567", PKCS#7
nonce = MD5hex( ts ++ str(now_ms) )
```

`3DES-CBC` is three-key EDE. The IV is the fixed ASCII string `01234567`; the
key is the first 24 hex *characters* of the digest, used as ASCII bytes.

## The reply

A successful reply has `result_code` `00000` (older builds use `0000`) and
carries `s_session`, `s_t`, `uuid`, `nick`, `avatar`.

`s_session` is Base64(3DES-CBC(JSON)) under the same device-derived key, and the
JSON looks like:

```json
{"uuid": 1234567890, "sSessionKey": "24 ascii characters"}
```

`X-Auth-Token` is then built as:

```
c_auth = Base64(3DES-CBC('{"uuid":<uuid>,"timestamp":<now_ms>}'))   -- under sSessionKey
token  = c_auth .. "," .. s_t
```

The token is sent percent-encoded (`X-Auth-Token: <quote(token)>`). It expires:
when dispatch starts answering `20453`, log in again — the identity token is
still valid, so only `/v4/api/thirdparty/login` has to be repeated.

## Error codes

| Code | Meaning |
| --- | --- |
| `00000`, `0000` | success |
| `20453` | the third party's token/open_key was not accepted |
| `20405` | `open_id` was sent on a token login |
| `20454` | rate limited |
| `30000` | guest login refused: this build wants a challenge |
| `10002` | malformed parameters |

## Guest login

`/v4/api/guest/login` needs no identity: the device id plus the timestamp
signature are enough, and the server answers with a fresh `guest` account
(`nick` = `guest`, a stock avatar) and a session. It is the quickest way to
exercise the client, and the account is disposable.

```sh
luajit tools/login.lua --guest --write
```

## Google tokens without the app

Hago resolves the Google token server-side, so an `access_token` from any Google
OAuth client works with `open_key` set to the app's own web client id. There are
two ways to get one:

1. Bring a token from somewhere else (`--access-token`).
2. Run the loopback flow with an OAuth client you own.

For (2), the client must be of type *Desktop app* in a Google Cloud project,
with the loopback redirect allowed; the flow uses PKCE (S256) and a state
nonce, opens the consent page once, catches `http://127.0.0.1:<port>/`, and
stores the refresh token so later logins are browser-free.

The `id_token` of a foreign client carries that client as its audience, so Hago
rejects it with `20453`. Use the access token: `--access-token`, or the default
`prefer = "access_token"` inside `hagolua.oauth.google_tokens`.
