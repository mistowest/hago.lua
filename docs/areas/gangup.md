# Area `gangup`

[← index](INDEX.md)

**5** classes under `sources/net/ihago/gangup` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.gangup.api.mission` | GupMission | 1 |

## Routes and messages

### `net.ihago.gangup.api.mission` — GupMission

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetEntry | `gangup.api.mission.get_entry` | `GetEntryReq.java` | `GetEntryRes.java` | `?` |

- `GetEntryReq` — `entry_type` (1, int32)
- `GetEntryRes` — `result` (1, Result), `show` (10, bool), `icon` (11, string), `jump_url` (12, string), `title` (13, string), `btn_txt` (14, string), `show_limit` (15, int64)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
