# Area `space`

[← index](INDEX.md)

**20** classes under `sources/net/ihago/space` · **1** services · **5** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.space.ktv.popularity` | Popularity | 5 |

## Routes and messages

### `net.ihago.space.ktv.popularity` — Popularity

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetRoomPopRankSimpleInfo | `space.ktv.popularity.get_room_pop_rank_simple_info` | `GetRoomPopRankSimpleInfoReq.java` | `GetRoomPopRankSimpleInfoRes.java` | `?` |
| GetUserPopDetailPage | `space.ktv.popularity.get_user_pop_detail_page` | `GetUserPopDetailPageReq.java` | `GetUserPopDetailPageRes.java` | `?` |
| GetUserPopInfoAndConfig | `space.ktv.popularity.get_user_pop_info_and_config` | `GetUserPopInfoAndConfigReq.java` | `GetUserPopInfoAndConfigRes.java` | `?` |
| GetUserPopSubRankPage | `space.ktv.popularity.get_user_pop_sub_rank_page` | `GetUserPopSubRankPageReq.java` | `GetUserPopSubRankPageRes.java` | `?` |
| GetUserRankPage | `space.ktv.popularity.get_user_rank_page` | `GetUserRankPageReq.java` | `GetUserRankPageRes.java` | `?` |

- `GetRoomPopRankSimpleInfoRes` — `result` (1, Result), `user_images` (11, string[]), `rank_detail` (15, string)
- `GetUserPopDetailPageReq` — `uid` (1, int64), `cid` (2, string)
- `GetUserPopDetailPageRes` — `result` (1, Result), `image` (11, string), `nick` (12, string), `total_pop_score` (13, int64), `daily_rank_num` (20, int32), `level_score_configs` (25, PolLevelConfig[]), `panels` (30, PopStageThemePreviewPane[])
- `GetUserPopInfoAndConfigReq` — `uid` (1, int64)
- `GetUserPopInfoAndConfigRes` — `result` (1, Result), `current_pop` (10, int64), `level_score_configs` (11, PolLevelConfig[]), `pop_link` (15, string)
- `GetUserPopSubRankPageReq` — `uid` (1, int64), `rank_type` (2, int32), `room_id` (3, string), `page` (11, Page)
- `GetUserPopSubRankPageRes` — `result` (1, Result), `page` (10, Page), `rank_items` (21, RankItem[]), `f179156me` (22, RankItem)
- `GetUserRankPageReq` — `uid` (1, int64), `rank_type` (2, int32), `room_id` (3, string), `page` (11, Page)
- `GetUserRankPageRes` — `result` (1, Result), `page` (2, Page), `remain_secs` (11, int64), `rank_items` (21, RankItem[]), `f179158me` (22, RankItem)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
