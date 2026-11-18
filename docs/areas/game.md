# Area `game`

[← index](INDEX.md)

**93** classes under `sources/net/ihago/game` · **7** services · **32** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.game.api.cp` | Cp | 6 |
| `net.ihago.game.api.growthtask` | Growthtask | 2 |
| `net.ihago.game.api.lianyunshare` | LianyunShareApi | 1 |
| `net.ihago.game.api.reactivatedusersreward` | Reactivatedusersreward | 4 |
| `net.ihago.game.api.recommend` | Recommend | 2 |
| `net.ihago.game.srv.gameinfo` | GameInfo | 6 |
| `net.ihago.game.srv.result` | GameResult | 11 |

## Routes and messages

### `net.ihago.game.api.cp` — Cp

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| DecryptOpenUID | `game.api.cp.decrypt_open_uid` | `DecryptOpenUIDReq.java` | `DecryptOpenUIDRes.java` | `?` |
| EndFigureGame | `game.api.cp.end_figure_game` | `EndFigureGameReq.java` | `EndFigureGameRes.java` | `?` |
| GetCoin | `game.api.cp.get_coin` | `GetCoinReq.java` | `GetCoinRes.java` | `?` |
| GetOpenID | `game.api.cp.get_open_id` | `GetOpenIDReq.java` | `GetOpenIDRes.java` | `?` |
| GetToken | `game.api.cp.get_token` | `GetTokenReq.java` | `GetTokenRes.java` | `?` |
| StartFigureGame | `game.api.cp.start_figure_game` | `StartFigureGameReq.java` | `StartFigureGameRes.java` | `?` |

- `DecryptOpenUIDReq` — `open_uid` (1, string)
- `DecryptOpenUIDRes` — `result` (1, Result), `uid` (10, int64)
- `EndFigureGameReq` — `game_id` (1, string), `cid` (2, string)
- `EndFigureGameRes` — `result` (1, Result), `seq_no` (10, string)
- `GetCoinRes` — `result` (1, Result), `coin` (10, int64)
- `GetOpenIDReq` — `cid` (1, string), `uid` (2, int64), `game_id` (10, string)
- `GetOpenIDRes` — `result` (1, Result), `open_info` (10, OpenIDData)
- `GetTokenReq` — `cp_type` (1, int32), `game_id` (2, string)
- `GetTokenRes` — `result` (1, Result), `token` (10, string), `open_info` (11, OpenIDData)
- `StartFigureGameReq` — `game_id` (1, string), `cid` (2, string), `from_mini_window` (3, bool)
- `StartFigureGameRes` — `result` (1, Result), `seq_no` (10, string), `token` (11, string), `open_info` (20, OpenIDData), `app_auth` (21, CpAppAuth)

### `net.ihago.game.api.growthtask` — Growthtask

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetActBanner | `game.api.growthtask.get_act_banner` | `GetActBannerReq.java` | `GetActBannerRes.java` | `?` |
| ReportInviteFriendTask | `game.api.growthtask.report_invite_friend_task` | `ReportInviteFriendTaskReq.java` | `ReportInviteFriendTaskRes.java` | `?` |

- `GetActBannerRes` — `result` (1, Result), `grade` (10, int32), `medal_icon` (11, string), `current_experience` (12, int64), `next_grade_experience` (13, int64), `act_url` (14, string), `no_permission` (20, bool)
- `ReportInviteFriendTaskReq` — `gid` (1, string), `friend_uid` (2, int64), `session_id` (3, string)
- `ReportInviteFriendTaskRes` — `result` (1, Result)

### `net.ihago.game.api.lianyunshare` — LianyunShareApi

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetConfig | `game.api.lianyunshare.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |

- `GetConfigReq` — `game_id` (1, string)
- `GetConfigRes` — `result` (1, Result), `config` (2, ShareConfig)

### `net.ihago.game.api.reactivatedusersreward` — Reactivatedusersreward

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CheckEntryPermission | `game.api.reactivatedusersreward.check_entry_permission` | `CheckEntryPermissionReq.java` | `CheckEntryPermissionRes.java` | `?` |
| GetDdlNewGameUserRewardAndPop | `game.api.reactivatedusersreward.get_ddl_new_game_user_reward_and_pop` | `GetDdlNewGameUserRewardAndPopReq.java` | `GetDdlNewGameUserRewardAndPopRes.java` | `?` |
| GetUserRewardInfo | `game.api.reactivatedusersreward.get_user_reward_info` | `GetUserRewardInfoReq.java` | `GetUserRewardInfoRes.java` | `?` |
| PlayGameEvent | `game.api.reactivatedusersreward.play_game_event` | `PlayGameEventReq.java` | `PlayGameEventRes.java` | `?` |

- `CheckEntryPermissionRes` — `result` (1, Result), `has` (10, bool)
- `GetDdlNewGameUserRewardAndPopReq` — `ddl` (1, string), `gid` (2, string)
- `GetDdlNewGameUserRewardAndPopRes` — `result` (1, Result), `pop_url` (10, string)
- `GetUserRewardInfoRes` — `result` (1, Result), `is_reactivated_user` (10, bool), `rewards` (11, RewardItem[]), `game_id` (12, string), `game_name` (13, string), `game_mode` (14, int32)
- `PlayGameEventReq` — `gid` (1, string), `uids` (2, int64[])
- `PlayGameEventRes` — `result` (1, Result)

### `net.ihago.game.api.recommend` — Recommend

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetGameConf | `game.api.recommend.get_game_conf` | `GetGameConfReq.java` | `GetGameConfRsp.java` | `?` |
| GetRecommendGames | `game.api.recommend.get_recommend_games` | `GetRecommendGamesReq.java` | `GetRecommendGamesRsp.java` | `?` |

- `GetGameConfRsp` — `result` (1, Result), `game_id` (1, string), `threshold` (2, uint32), `trigger_when_exist` (3, bool), `options` (11, GetGameConfRsp$Option[])
- `GetRecommendGamesReq` — `game_id` (1, string), `filter_cids` (2, string[]), `history_cids` (3, string[]), `limit` (4, int64)
- `GetRecommendGamesRsp` — `result` (1, Result), `infos` (11, GameInfo[]), `cinfos` (12, ChannelInfo[]), `is_new_user` (13, bool)

### `net.ihago.game.srv.gameinfo` — GameInfo

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetRecentlyPlayed | `game.srv.gameinfo.batch_get_recently_played` | `BatchGetRecentlyPlayedReq.java` | `BatchGetRecentlyPlayedRes.java` | `?` |
| GetHotGames | `game.srv.gameinfo.get_hot_games` | `GetHotGamesReq.java` | `GetHotGamesRes.java` | `?` |
| GetOperateGames | `game.srv.gameinfo.get_operate_games` | `GetOperateGamesReq.java` | `GetOperateGamesRes.java` | `?` |
| GetPlayTogetherUsers | `game.srv.gameinfo.get_play_together_users` | `GetPlayTogetherUsersReq.java` | `GetPlayTogetherUsersRes.java` | `?` |
| GetRecentlyPlayed | `game.srv.gameinfo.get_recently_played` | `GetRecentlyPlayedReq.java` | `GetRecentlyPlayedRes.java` | `?` |
| GetUserLastGameExtraInfo | `game.srv.gameinfo.get_user_last_game_extra_info` | `GetUserLastGameExtraInfoReq.java` | `GetUserLastGameExtraInfoRes.java` | `?` |

- `BatchGetRecentlyPlayedReq` — `uids` (1, int64[])
- `BatchGetRecentlyPlayedRes` — `result` (1, Result), `game_infos` (10, UserRecentlyGames[])
- `GetHotGamesRes` — `result` (1, Result), `game_infos` (10, UserGameInfo[])
- `GetOperateGamesReq` — `tabs` (1, GameTab[])
- `GetOperateGamesRes` — `result` (1, Result), `tabs` (10, OperateGamesTabInfo[])
- `GetPlayTogetherUsersRes` — `result` (1, Result), `users` (10, PlayTogetherUserInfo[]), `new_user_count` (11, int64)
- `GetRecentlyPlayedReq` — `uid` (1, int64)
- `GetRecentlyPlayedRes` — `result` (1, Result), `game_infos` (10, GameInfoItem[])
- `GetUserLastGameExtraInfoReq` — `gids` (1, string[])
- `GetUserLastGameExtraInfoRes` — `result` (1, Result), `infos` (10, GameExtraInfo[])

### `net.ihago.game.srv.result` — GameResult

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GameMatchReport | `game.srv.result.game_match_report` | `GameMatchReportReq.java` | `GameMatchReportRes.java` | `?` |
| GetGameStatusFromChannel | `game.srv.result.get_game_status_from_channel` | `GetGameStatusFromChannelReq.java` | — | `?` |
| GetRecentlyOpposite | `game.srv.result.get_recently_opposite` | `GetRecentlyOppositeReq.java` | `GetRecentlyOppositeRes.java` | `?` |
| GetUserPlayedTags | `game.srv.result.get_user_played_tags` | `GetUserPlayedTagsReq.java` | `GetUserPlayedTagsRes.java` | `?` |
| GetUserWinStreak | `game.srv.result.get_user_win_streak` | `GetUserWinStreakReq.java` | `GetUserWinStreakRes.java` | `?` |
| GetWinStreakUsersByGID | `game.srv.result.get_win_streak_users_by_gid` | `GetWinStreakUsersByGIDReq.java` | `GetWinStreakUsersByGIDRes.java` | `?` |
| RecomGameUsers | `game.srv.result.recom_game_users` | `RecomGameUsersReq.java` | `RecomGameUsersRes.java` | `?` |
| ReportGameInnerStatus | `game.srv.result.report_game_inner_status` | `ReportGameInnerStatusReq.java` | `ReportGameInnerStatusRes.java` | `?` |
| ReportPKInvitation | `game.srv.result.report_pk_invitation` | `ReportPKInvitationReq.java` | `ReportPKInvitationRes.java` | `?` |
| ResultReport | `game.srv.result.result_report` | `ResultReportReq.java` | `ResultReportRes.java` | `?` |
| SendGameResultToKafka | `game.srv.result.send_game_result_to_kafka` | `SendGameResultToKafkaReq.java` | `SendGameResultToKafkaRes.java` | `?` |

- `GameMatchReportReq` — `uids` (1, int64[]), `roomId` (2, string), `oppositeUid` (3, int64), `gameId` (4, string)
- `GameMatchReportRes` — `result` (1, Result)
- `GetGameStatusFromChannelReq` — `cRoomId` (1, string), `gid` (2, string)
- `GetRecentlyOppositeReq` — `page` (1, Page)
- `GetRecentlyOppositeRes` — `result` (1, Result), `uids` (10, int64[])
- `GetUserPlayedTagsReq` — `uid` (1, int64), `limit` (2, int32)
- `GetUserPlayedTagsRes` — `result` (1, Result), `tags` (10, string[])
- `GetUserWinStreakReq` — `uid` (1, int64), `gameId` (2, string)
- `GetUserWinStreakRes` — `result` (1, Result), `userWinStreak` (10, UserWinStreak)
- `GetWinStreakUsersByGIDReq` — `gid` (1, string), `page` (2, Page)
- `GetWinStreakUsersByGIDRes` — `result` (1, Result), `page` (2, Page), `uidWinstreak` (10, UserWinStreak[])
- `RecomGameUsersReq` — `game_mode` (1, int32), `gid` (2, string)
- `RecomGameUsersRes` — `result` (1, Result), `users` (10, GameUserInfo[])
- `ReportGameInnerStatusReq` — `gInnerStatus` (1, int64), `gId` (2, string), `gRoomId` (3, string), `cRoomId` (4, string), `players` (5, int64[]), `paid` (6, bool), `ExpParam` (7, string)
- `ReportGameInnerStatusRes` — `result` (1, Result)
- `ReportPKInvitationReq` — `invitee_uid` (1, int64)
- `ReportPKInvitationRes` — `result` (1, Result)
- `ResultReportReq` — `roomId` (1, string), `gameId` (2, string), `result` (3, string)
- `ResultReportRes` — `result` (1, Result)
- `SendGameResultToKafkaReq` — `roomid` (1, string), `gameid` (2, string), `uids` (3, int64[]), `fuids` (4, int64[]), `f178700ts` (5, int64)
- `SendGameResultToKafkaRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
