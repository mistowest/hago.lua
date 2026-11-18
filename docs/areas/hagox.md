# Area `hagox`

[← index](INDEX.md)

**3** classes under `sources/net/ihago/hagox` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.hagox.srv.tag` | WhitelistService | 1 |

## Routes and messages

### `net.ihago.hagox.srv.tag` — WhitelistService

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CheckMultiWhitelist | `hagox.srv.tag.check_multi_whitelist` | `CheckMultiWhitelistReq.java` | `CheckMultiWhitelistRes.java` | `?` |

- `CheckMultiWhitelistReq` — `scene_id` (1, string), `resources` (2, Resource[]), `subject_id` (3, string)
- `CheckMultiWhitelistRes` — `result` (1, Result), `is_members` (10, bool[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
