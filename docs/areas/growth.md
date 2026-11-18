# Area `growth`

[← index](INDEX.md)

**24** classes under `sources/net/ihago/growth` · **1** services · **5** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.growth.srv.influence` | Influence | 5 |

## Routes and messages

### `net.ihago.growth.srv.influence` — Influence

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetUserMedalByMedalID | `growth.srv.influence.batch_get_user_medal_by_medal_id` | `BatchGetUserMedalByMedalIDReq.java` | `BatchGetUserMedalByMedalIDRes.java` | `?` |
| GetMePageAchieve | `growth.srv.influence.get_me_page_achieve` | `GetMePageAchieveReq.java` | `GetMePageAchieveRes.java` | `?` |
| GetPageConfig | `growth.srv.influence.get_page_config` | `GetPageConfigReq.java` | `GetPageConfigRes.java` | `?` |
| GetPageRealData | `growth.srv.influence.get_page_real_data` | `GetPageRealDataReq.java` | `GetPageRealDataRes.java` | `?` |
| GetRecentlyDailyTaskDetail | `growth.srv.influence.get_recently_daily_task_detail` | `GetRecentlyDailyTaskDetailReq.java` | `GetRecentlyDailyTaskDetailRes.java` | `?` |

- `BatchGetUserMedalByMedalIDReq` — `uids` (1, int64[]), `medal_id` (2, int32)
- `BatchGetUserMedalByMedalIDRes` — `result` (1, Result), `uMedalInfos` (2, UserMedalInfo[])
- `GetMePageAchieveReq` — `uid` (1, int64), `filter_unlight` (5, bool)
- `GetMePageAchieveRes` — `result` (1, Result), `achieve_infos` (11, CAchieveInfo[])
- `GetPageConfigRes` — `result` (1, Result), `achieve_cfgs` (5, AchieveConfig[])
- `GetPageRealDataReq` — `uid` (1, int64), `medal_id` (2, int32), `highest_level` (3, bool)
- `GetPageRealDataRes` — `result` (1, Result), `visible_ids` (2, int32[]), `medal_id` (3, int32), `level` (11, int32), `score` (12, int64), `show_level_up` (13, bool), `show_honor` (19, bool), `show_rank` (20, bool), `head_five` (21, RankItem[]), `my_self` (22, RankItem)
- `GetRecentlyDailyTaskDetailReq` — `uid` (1, int64), `medal_id` (2, int32), `page` (3, Page)
- `GetRecentlyDailyTaskDetailRes` — `result` (1, Result), `page` (2, Page), `begin_date` (3, string), `end_date` (4, string), `details` (11, TaskDetailDaily[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
