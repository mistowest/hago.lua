# Area `medal`

[← index](INDEX.md)

**8** classes under `sources/net/ihago/medal` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.medal.srv.mgr` | Medal | 1 |

## Routes and messages

### `net.ihago.medal.srv.mgr` — Medal

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetMedal | `medal.srv.mgr.batch_get_medal` | `BatchGetMedalReq.java` | `BatchGetMedalRes.java` | `?` |

- `BatchGetMedalReq` — `uids` (1, int64[])
- `BatchGetMedalRes` — `result` (1, Result), `user_medal_infos_list` (10, UserMedalInfos[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
