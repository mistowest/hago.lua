# Area `google`

[← index](INDEX.md)

**3** classes under `sources/net/ihago/google` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.google.api.conversion` | Conversion | 1 |

## Routes and messages

### `net.ihago.google.api.conversion` — Conversion

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| App | `google.api.conversion.app` | `AppReq.java` | — | `?` |

- `AppReq` — `secret` (1, string), `app_event_type` (2, string), `id_type` (3, string), `lat` (4, int64), `app_version` (5, string), `sdk_version` (6, string), `os_version` (7, string), `hdid` (8, string), `rdid` (9, string), `campaign_name` (10, string)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
