# Area `anchor`

[← index](INDEX.md)

**5** classes under `sources/net/ihago/anchor` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.anchor.api.broker2` | AppService | 1 |

## Routes and messages

### `net.ihago.anchor.api.broker2` — AppService

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetEntranceConfig | `anchor.api.broker2.get_entrance_config` | `GetEntranceConfigReq.java` | `GetEntranceConfigRes.java` | `?` |

- `GetEntranceConfigRes` — `result` (1, Result), `has` (2, bool), `url` (3, string), `title` (4, string), `icon` (5, string), `has_red_point` (6, bool), `creator_center` (10, CreatorCenterEntrance)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
