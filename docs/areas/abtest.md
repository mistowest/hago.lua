# Area `abtest`

[← index](INDEX.md)

**4** classes under `sources/net/ihago/abtest` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.abtest.srv.info` | Info | 1 |

## Routes and messages

### `net.ihago.abtest.srv.info` — Info

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetGroupInfoByUID | `abtest.srv.info.get_group_info_by_uid` | `GetGroupInfoByUIDReq.java` | — | `?` |

- `GetGroupInfoByUIDReq` — `appid` (1, string), `layerid` (2, string), `user` (3, UserInfo)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
