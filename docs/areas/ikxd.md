# Area `ikxd`

[← index](INDEX.md)

**11** classes under `sources/net/ihago/ikxd` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.ikxd.srv.like` | LikeUser | 1 |

## Routes and messages

### `net.ihago.ikxd.srv.like` — LikeUser

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CancelLike | `ikxd.srv.like.cancel_like` | `CancelLikeReq.java` | `CancelLikeRes.java` | `?` |

- `CancelLikeReq` — `target_uid` (1, int64)
- `CancelLikeRes` — `result` (1, Result), `like_num` (10, int64)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
