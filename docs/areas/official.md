# Area `official`

[← index](INDEX.md)

**9** classes under `sources/net/ihago/official` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.official.srv.group` | OfficialGroup | 2 |

## Routes and messages

### `net.ihago.official.srv.group` — OfficialGroup

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetGroupInfoByGid | `official.srv.group.get_group_info_by_gid` | `GetGroupInfoByGidReq.java` | `GetGroupInfoByGidRes.java` | `?` |
| JoinGroup | `official.srv.group.join_group` | `JoinGroupReq.java` | `JoinGroupRes.java` | `?` |

- `GetGroupInfoByGidReq` — `group_id` (1, string)
- `GetGroupInfoByGidRes` — `result` (1, Result), `theme_id` (13, string), `theme_name` (14, string), `bg_url` (18, string), `top_bg` (19, string), `bottom_bg` (20, string), `avatar` (21, string)
- `JoinGroupReq` — `group_id` (1, string)
- `JoinGroupRes` — `result` (1, Result)

## Known evidence

`official.srv.group.GetGroupInfoByGid` answers HTTP 404 on this host; **discarded**.

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
