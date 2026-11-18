# Area `recommend`

[← index](INDEX.md)

**49** classes under `sources/net/ihago/recommend` · **2** services · **16** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.recommend.api.discovery` | Discovery | 11 |
| `net.ihago.recommend.api.family` | RecFamily | 5 |

## Routes and messages

### `net.ihago.recommend.api.discovery` — Discovery

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetConfig | `recommend.api.discovery.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetFirstPageMasters | `recommend.api.discovery.get_first_page_masters` | `GetFirstPageMastersReq.java` | `GetFirstPageMastersRes.java` | `?` |
| GetFirstPageRankLists | `recommend.api.discovery.get_first_page_rank_lists` | `GetFirstPageRankListsReq.java` | `GetFirstPageRankListsRes.java` | `?` |
| GetGameMasters | `recommend.api.discovery.get_game_masters` | `GetGameMastersReq.java` | `GetGameMastersRes.java` | `?` |
| GetInteractiveModuleTabs | `recommend.api.discovery.get_interactive_module_tabs` | `GetInteractiveModuleTabsReq.java` | `GetInteractiveModuleTabsRes.java` | `?` |
| GetKtvMasters | `recommend.api.discovery.get_ktv_masters` | `GetKtvMastersReq.java` | `GetKtvMastersRes.java` | `?` |
| GetPartyMasters | `recommend.api.discovery.get_party_masters` | `GetPartyMastersReq.java` | `GetPartyMastersRes.java` | `?` |
| GetRankList | `recommend.api.discovery.get_rank_list` | `GetRankListReq.java` | `GetRankListRes.java` | `?` |
| GetUserRank | `recommend.api.discovery.get_user_rank` | `GetUserRankReq.java` | `GetUserRankRes.java` | `?` |
| ListDiscoverUsers | `recommend.api.discovery.list_discover_users` | `ListDiscoverUsersReq.java` | `ListDiscoverUsersRes.java` | `?` |
| ListMasters | `recommend.api.discovery.list_masters` | `ListMastersReq.java` | `ListMastersRes.java` | `?` |

- `GetConfigRes` — `result` (1, Result), `types` (10, int32[]), `countries` (11, CountryItem[]), `modules` (12, int32[])
- `GetFirstPageMastersReq` — `filter_uids` (1, int64[])
- `GetFirstPageMastersRes` — `result` (1, Result), `game_masters` (10, GameMaster[]), `party_masters` (11, PartyMaster[]), `ktv_masters` (12, KtvMaster[]), `act_masters` (13, ActDetail[])
- `GetFirstPageRankListsRes` — `result` (1, Result), `game_ranks` (10, RankUser[]), `party_ranks` (11, RankUser[]), `ktv_ranks` (12, RankUser[]), `x3d_ranks` (13, RankUser[]), `activity_ranks` (14, RankUser[])
- `GetGameMastersReq` — `country` (1, string), `page` (10, Page)
- `GetGameMastersRes` — `result` (1, Result), `game_masters` (10, GameMaster[]), `page` (11, Page)
- `GetInteractiveModuleTabsRes` — `result` (1, Result), `tabs` (10, Tab[])
- `GetKtvMastersReq` — `country` (1, string), `page` (10, Page)
- `GetKtvMastersRes` — `result` (1, Result), `ktv_masters` (10, KtvMaster[]), `page` (11, Page)
- `GetPartyMastersReq` — `country` (1, string), `page` (10, Page)
- `GetPartyMastersRes` — `result` (1, Result), `party_masters` (10, PartyMaster[]), `page` (11, Page)
- `GetRankListReq` — `type` (1, int32), `date` (2, string), `page` (10, Page)
- `GetRankListRes` — `result` (1, Result), `ranks` (10, RankUser[]), `page` (11, Page)
- `GetUserRankReq` — `uid` (1, int64), `date` (2, string), `types` (3, int32[])
- `GetUserRankRes` — `result` (1, Result)
- `ListDiscoverUsersReq` — `page` (1, Page)
- `ListDiscoverUsersRes` — `result` (1, Result), `users` (10, DiscoverUser[]), `page` (11, Page), `token` (20, string)
- `ListMastersReq` — `module_type` (1, int32), `his_uids` (2, int64[]), `country` (3, string), `page` (4, Page)
- `ListMastersRes` — `result` (1, Result), `module_type` (10, int32), `ktv_masters` (11, KtvMaster[]), `game_masters` (12, GameMaster[]), `party_masters` (13, PartyMaster[]), `page` (20, Page)

### `net.ihago.recommend.api.family` — RecFamily

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetAllFamilyTabs | `recommend.api.family.get_all_family_tabs` | `GetAllFamilyTabsReq.java` | `GetAllFamilyTabsRes.java` | `?` |
| GetLabels | `recommend.api.family.get_labels` | `GetLabelsReq.java` | `GetLabelsRes.java` | `?` |
| GetTabFamily | `recommend.api.family.get_tab_family` | `GetTabFamilyReq.java` | `GetTabFamilyRes.java` | `?` |
| ListRecommendedFamilies | `recommend.api.family.list_recommended_families` | `ListRecommendedFamiliesReq.java` | `ListRecommendedFamiliesRes.java` | `?` |
| NotifySendGift | `recommend.api.family.notify_send_gift` | `NotifySendGiftReq.java` | `NotifySendGiftRes.java` | `?` |

- `GetAllFamilyTabsRes` — `result` (1, Result), `tabs` (10, TabInfo[])
- `GetLabelsReq` — `fid` (1, string[])
- `GetLabelsRes` — `result` (1, Result), `labels` (2, Family[])
- `GetTabFamilyReq` — `tid` (1, int32), `page` (2, Page)
- `GetTabFamilyRes` — `result` (1, Result), `families` (10, Family[]), `page` (11, Page)
- `ListRecommendedFamiliesReq` — `page` (1, Page), `show_on_first_page` (2, bool)
- `ListRecommendedFamiliesRes` — `result` (1, Result), `page` (2, Page), `family` (3, Family[])
- `NotifySendGiftReq` — `fid` (1, string), `uid` (2, int64), `diamond_count` (3, int32), `score` (4, int32)
- `NotifySendGiftRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
