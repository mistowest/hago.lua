# Area `share`

[← index](INDEX.md)

**6** classes under `sources/net/ihago/share` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.share.api.promoter` | Promoter | 2 |

## Routes and messages

### `net.ihago.share.api.promoter` — Promoter

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetConfig | `share.api.promoter.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetEntry | `share.api.promoter.get_entry` | `GetEntryReq.java` | `GetEntryRes.java` | `?` |

- `GetConfigRes` — `result` (1, Result)
- `GetEntryReq` — `f179148id` (1, string), `last_red_time` (2, int64), `list` (11, GetEntryReq$Item[])
- `GetEntryRes` — `result` (1, Result), `list` (11, EntryItem[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
