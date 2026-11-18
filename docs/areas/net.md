# Area `net`

[← index](INDEX.md)

**0** classes under `sources/net/ihago/net` · **4** services · **7** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.matrix.game.api.metadataproxy` | Metadataproxy | 2 |
| `net.matrix.game.api.statusbar` | Statusbar | 1 |
| `net.matrix.money.api.adreward` | Adreward | 1 |
| `net.matrix.money.api.adsfree` | Adsfree | 3 |

## Routes and messages

### `net.matrix.game.api.metadataproxy` — Metadataproxy

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetGameMetaDataForUser | `net.matrix.game.api.metadataproxy.batch_get_game_meta_data_for_user` | `BatchGetGameMetaDataForUserReq.java` | `BatchGetGameMetaDataForUserRes.java` | `?` |
| GetVendorList | `net.matrix.game.api.metadataproxy.get_vendor_list` | `GetVendorListReq.java` | `GetVendorListRes.java` | `?` |

- `BatchGetGameMetaDataForUserReq` — `page` (2, Page), `query_param` (12, MetaQueryParam)
- `BatchGetGameMetaDataForUserRes` — `result` (1, Result), `page` (2, Page), `meta_datas` (11, GameMetaData[])
- `GetVendorListReq` — `page` (2, Page)
- `GetVendorListRes` — `result` (1, Result), `page` (2, Page), `vendor_infos` (15, GameVendorInfo[])

### `net.matrix.game.api.statusbar` — Statusbar

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetGameList | `net.matrix.game.api.statusbar.get_game_list` | `GetGameListReq.java` | `GetGameListRes.java` | `?` |

- `GetGameListReq` — `gids` (1, string[])
- `GetGameListRes` — `result` (1, Result), `infos` (11, GameInfo[])

### `net.matrix.money.api.adreward` — Adreward

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetViewsByLocation | `net.matrix.money.api.adreward.get_views_by_location` | `GetViewsByLocationReq.java` | `GetViewsByLocationRes.java` | `?` |

- `GetViewsByLocationReq` — `location` (1, int32)
- `GetViewsByLocationRes` — `result` (1, Result), `views` (2, int64), `view_limit` (3, int64), `history_url` (4, string)

### `net.matrix.money.api.adsfree` — Adsfree

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddAdsfree | `net.matrix.money.api.adsfree.add_adsfree` | `AddAdsfreeReq.java` | `AddAdsfreeRes.java` | `?` |
| GetAdsfree | `net.matrix.money.api.adsfree.get_adsfree` | `GetAdsfreeReq.java` | `GetAdsfreeRes.java` | `?` |
| GetEntrance | `net.matrix.money.api.adsfree.get_entrance` | `GetEntranceReq.java` | `GetEntranceRes.java` | `?` |

- `AddAdsfreeReq` — `sname` (1, string), `seq_id` (2, string), `uid` (3, int64), `adsfree_time` (4, int64)
- `AddAdsfreeRes` — `result` (1, Result)
- `GetAdsfreeReq` — `uid` (1, int64), `adsfree_type` (2, int32)
- `GetAdsfreeRes` — `result` (1, Result), `valid` (10, bool), `renew_time` (11, int64), `expiry_time` (12, int64)
- `GetEntranceReq` — `uid` (1, int64)
- `GetEntranceRes` — `result` (1, Result), `show` (10, bool), `jump_url` (11, string), `entrances` (15, Entrance[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
