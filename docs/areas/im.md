# Area `im`

[← index](INDEX.md)

**26** classes under `sources/net/ihago/im` · **3** services · **7** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.im.api.imcheck` | ImCheck | 1 |
| `net.ihago.im.srv.emoji` | Emoji | 5 |
| `net.ihago.im.srv.limited` | LimitedIM | 1 |

## Routes and messages

### `net.ihago.im.api.imcheck` — ImCheck

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CheckUseCim | `im.api.imcheck.check_use_cim` | `CheckUseCimRequest.java` | `CheckUseCimResponse.java` | `?` |

- `CheckUseCimRequest` — `log_id` (1, int64), `self_uid` (2, int64), `cim_sdk_version` (3, string), `hago_app_version` (4, string), `os_type` (5, string), `os_version` (6, string), `model_name` (7, string)
- `CheckUseCimResponse` — `log_id` (1, int64), `is_use_cim` (2, bool)

### `net.ihago.im.srv.emoji` — Emoji

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddFavor | `im.srv.emoji.add_favor` | `AddFavorReq.java` | `AddFavorRes.java` | `?` |
| CreateFavor | `im.srv.emoji.create_favor` | `CreateFavorReq.java` | `CreateFavorRes.java` | `?` |
| GetFavors | `im.srv.emoji.get_favors` | `GetFavorsReq.java` | `GetFavorsRes.java` | `?` |
| GetHotEmoji | `im.srv.emoji.get_hot_emoji` | `GetHotEmojReq.java` | `GetHotEmojRes.java` | `?` |
| RemFavors | `im.srv.emoji.rem_favors` | `RemFavorsReq.java` | `RemFavorsRes.java` | `?` |

- `AddFavorReq` — `favorID` (1, string), `url` (2, string), `uid` (3, int64), `rank` (4, int32), `source` (5, int32)
- `AddFavorRes` — `result` (1, Result), `version` (10, int32)
- `CreateFavorReq` — `items` (1, FavorItem[])
- `CreateFavorRes` — `result` (1, Result), `version` (10, int32), `items` (11, FavorItem[])
- `GetFavorsReq` — `version` (1, int32)
- `GetFavorsRes` — `result` (1, Result), `version` (10, int32), `items` (11, FavorItem[])
- `GetHotEmojReq` — `page` (1, Page)
- `GetHotEmojRes` — `result` (1, Result), `showHotEmoji` (9, bool), `version` (10, int32), `items` (11, HotEmoji[]), `page` (12, Page)
- `RemFavorsReq` — `favorIDs` (1, string[])
- `RemFavorsRes` — `result` (1, Result), `version` (10, int32)

### `net.ihago.im.srv.limited` — LimitedIM

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| SendMsg | `im.srv.limited.send_msg` | `SendMsgReq.java` | `SendMsgRes.java` | `?` |

- `SendMsgReq` — `group_type` (1, int32), `group_id` (2, string), `seq_id` (11, string), `sections` (12, IMMsgSection[]), `nick` (20, string), `avatar` (21, string)
- `SendMsgRes` — `result` (1, Result), `msg` (10, IMMsgItem)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
