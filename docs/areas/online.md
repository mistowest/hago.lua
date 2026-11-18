# Area `online`

[← index](INDEX.md)

**5** classes under `sources/net/ihago/online` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.online.srv.online` | Online | 2 |

## Routes and messages

### `net.ihago.online.srv.online` — Online

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetOnlineStatus | `online.srv.online.get_online_status` | `GetOnlineStatusReq.java` | `GetOnlineStatusRes.java` | `?` |
| RandomGetOnlineUser | `online.srv.online.random_get_online_user` | `RandomGetOnlineUserReq.java` | `RandomGetOnlineUserRes.java` | `?` |

- `GetOnlineStatusReq` — `uids` (1, int64[])
- `GetOnlineStatusRes` — `result` (1, Result), `online_list` (2, OnlineStatus[])
- `RandomGetOnlineUserReq` — `limit` (1, int32)
- `RandomGetOnlineUserRes` — `online_list` (2, OnlineStatus[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
