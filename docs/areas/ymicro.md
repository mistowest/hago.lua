# Area `ymicro`

[← index](INDEX.md)

**375** classes under `sources/net/ihago/ymicro` · **11** services · **116** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.ymicro.api.hmmatch` | Hmmatch | 18 |
| `net.ihago.ymicro.api.hmtagmgr` | Hmtagmgr | 10 |
| `net.ihago.ymicro.api.interactivegamematch` | Interactivegamematch | 14 |
| `net.ihago.ymicro.api.pkgameactivity` | Pkgameactivity | 14 |
| `net.ihago.ymicro.api.revenue` | Turnover | 38 |
| `net.ihago.ymicro.srv.adstrategy` | AdStrategy | 1 |
| `net.ihago.ymicro.srv.cpadvanced` | Cpadvanced | 5 |
| `net.ihago.ymicro.srv.fmgrowup` | Fmgrowup | 2 |
| `net.ihago.ymicro.srv.gamemall` | GameMallConf | 7 |
| `net.ihago.ymicro.srv.greetchat` | Greetchat | 3 |
| `net.ihago.ymicro.srv.uaasadmin` | UaasCSClient | 4 |

## Routes and messages

### `net.ihago.ymicro.api.hmmatch` — Hmmatch

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BuyGiftPackage | `ymicro.api.hmmatch.buy_gift_package` | `BuyGiftPackageReq.java` | `BuyGiftPackageRes.java` | `?` |
| BuyMatchCount | `ymicro.api.hmmatch.buy_match_count` | `BuyMatchCountReq.java` | `BuyMatchCountRes.java` | `?` |
| CheckUsersMatchHistory | `ymicro.api.hmmatch.check_users_match_history` | `CheckUsersMatchHistoryReq.java` | `CheckUsersMatchHistoryRes.java` | `?` |
| ConsumeVoiceMatchTime | `ymicro.api.hmmatch.consume_voice_match_time` | `ConsumeVoiceMatchTimeRequest.java` | `ConsumeVoiceMatchTimeResponse.java` | `?` |
| GetAllMatchTimes | `ymicro.api.hmmatch.get_all_match_times` | `GetAllMatchTimesReq.java` | `GetAllMatchTimesRes.java` | `?` |
| GetBuyHistory | `ymicro.api.hmmatch.get_buy_history` | `GetBuyHistoryReq.java` | `GetBuyHistoryRes.java` | `?` |
| GetGuideRoom | `ymicro.api.hmmatch.get_guide_room` | `GetGuideRoomRequest.java` | `GetGuideRoomResponse.java` | `?` |
| GetMatchHistory | `ymicro.api.hmmatch.get_match_history` | `GetMatchHistoryRequest.java` | `GetMatchHistoryResponse.java` | `?` |
| GetMatchInfo | `ymicro.api.hmmatch.get_match_info` | `GetMatchInfoRequest.java` | `GetMatchInfoResponse.java` | `?` |
| GetMatchPrice | `ymicro.api.hmmatch.get_match_price` | `GetMatchPriceReq.java` | `GetMatchPriceRes.java` | `?` |
| GetRecommendFilterConf | `ymicro.api.hmmatch.get_recommend_filter_conf` | `GetRecommendFilterConfReq.java` | `GetRecommendFilterConfRes.java` | `?` |
| GetRecommendList | `ymicro.api.hmmatch.get_recommend_list` | `GetRecommendListRequest.java` | `GetRecommendListResponse.java` | `?` |
| GetUserMatchHistory | `ymicro.api.hmmatch.get_user_match_history` | `GetUserMatchHistoryReq.java` | `GetUserMatchHistoryRes.java` | `?` |
| GetUserTwoWayMatchHistory | `ymicro.api.hmmatch.get_user_two_way_match_history` | `GetUserTwoWayMatchHistoryReq.java` | `GetUserTwoWayMatchHistoryRes.java` | `?` |
| MatchByMask | `ymicro.api.hmmatch.match_by_mask` | `MatchByMaskRequest.java` | `MatchByMaskResponse.java` | `?` |
| MatchByNearby | `ymicro.api.hmmatch.match_by_nearby` | `MatchByNearbyRequest.java` | `MatchByNearResponse.java` | `?` |
| MatchBySoul | `ymicro.api.hmmatch.match_by_soul` | `MatchBySoulRequest.java` | `MatchBySoulResponse.java` | `?` |
| ThrowMessageBottle | `ymicro.api.hmmatch.throw_message_bottle` | `ThrowMessageBottleRequest.java` | `ThrowMessageBottleResponse.java` | `?` |

- `BuyGiftPackageReq` — `gift_id` (1, int64)
- `BuyGiftPackageRes` — `result` (1, Result)
- `BuyMatchCountReq` — `level_id` (1, int64), `buy_type` (2, int32)
- `BuyMatchCountRes` — `result` (1, Result)
- `CheckUsersMatchHistoryReq` — `target` (1, int64)
- `CheckUsersMatchHistoryRes` — `result` (1, Result), `item` (10, MatchHistoryItem)
- `ConsumeVoiceMatchTimeResponse` — `result` (1, Result), `remaining_free_times` (11, int32), `remaining_payment_times` (12, int32), `remaining_about_to_expire_times` (13, int32)
- `GetAllMatchTimesReq` — `open_id` (1, string)
- `GetAllMatchTimesRes` — `result` (1, Result), `match_times` (10, MatchTimes[])
- `GetBuyHistoryReq` — `page` (1, Page), `match_type` (2, int32)
- `GetBuyHistoryRes` — `result` (1, Result), `page` (2, Page), `left_count` (10, int64), `expire_count` (11, int64), `history` (12, BuyHistory[])
- `GetGuideRoomResponse` — `result` (1, Result), `cid` (10, string), `background` (11, string)
- `GetMatchHistoryResponse` — `result` (1, Result), `match_user` (1, UserInfo), `be_matched_user` (2, UserInfo), `used_package` (3, bool), `history` (10, GetMatchHistoryResponse$MatchItem[])
- `GetMatchInfoResponse` — `result` (1, Result), `match_list` (10, MatchCard[]), `has_auth` (11, bool)
- `GetMatchPriceRes` — `result` (1, Result), `voice_price` (10, RewardItem[]), `recommend_price` (11, RewardItem[]), `nearby_price` (12, RewardItem[]), `soul_price` (13, RewardItem[]), `gift_package` (14, GiftPackage[]), `buy_tips` (15, string), `buy_icon` (16, string), `day_free_count` (17, int64)
- `GetRecommendFilterConfRes` — `result` (1, Result), `min_age` (10, int32), `max_age` (11, int32), `tags` (12, int32[]), `hot_locations` (13, LocationInfo[]), `all_locations` (14, LocationInfo[])
- `GetRecommendListRequest` — `openid` (1, string), `gender` (2, int64), `min_age` (3, int32), `max_age` (4, int32), `location_id` (5, string), `tags` (6, int32[]), `refresh` (20, bool)
- `GetRecommendListResponse` — `result` (1, Result), `list` (10, RecommendListItem[]), `remaining_times` (11, int32), `about_to_expire_times` (12, int32), `has_auth` (13, bool)
- `GetUserMatchHistoryReq` — `match_type` (1, int32), `cursor_time` (2, int64)
- `GetUserMatchHistoryRes` — `result` (1, Result), `list` (10, MatchHistoryItem[]), `cursor_time` (11, int64)
- `GetUserTwoWayMatchHistoryReq` — `match_type` (1, int32), `cursor_time` (2, int64)
- `GetUserTwoWayMatchHistoryRes` — `result` (1, Result), `list` (10, MatchHistoryItem[]), `cursor_time` (11, int64)
- `MatchByMaskRequest` — `select_sex` (1, int64)
- `MatchByMaskResponse` — `result` (1, Result), `user` (10, UserInfo), `remaining_free_times` (11, int32), `remaining_payment_times` (12, int32), `remaining_about_to_expire_times` (13, int32), `next_match_pay_type` (14, int32)
- `MatchByNearbyRequest` — `select_sex` (1, int64)
- `MatchByNearResponse` — `result` (1, Result), `user` (10, UserInfo), `remaining_free_times` (11, int32), `remaining_payment_times` (12, int32), `remaining_about_to_expire_times` (13, int32), `next_match_pay_type` (14, int32)
- `MatchBySoulRequest` — `select_sex` (1, int64)
- `MatchBySoulResponse` — `result` (1, Result), `user` (10, UserInfo), `remaining_free_times` (11, int32), `remaining_payment_times` (12, int32), `remaining_about_to_expire_times` (13, int32), `next_match_pay_type` (14, int32)
- `ThrowMessageBottleRequest` — `msg` (1, string), `target_gender` (2, int32)
- `ThrowMessageBottleResponse` — `result` (1, Result), `remaining_free_times` (11, int32), `remaining_payment_times` (12, int32), `remaining_about_to_expire_times` (13, int32), `next_match_pay_type` (14, int32)

### `net.ihago.ymicro.api.hmtagmgr` — Hmtagmgr

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetUserTags | `ymicro.api.hmtagmgr.batch_get_user_tags` | `BatchGetUserTagsReq.java` | `BatchGetUserTagsRes.java` | `?` |
| GetIMCard | `ymicro.api.hmtagmgr.get_im_card` | `GetIMCardReq.java` | `GetIMCardRes.java` | `?` |
| GetMTIMCard | `ymicro.api.hmtagmgr.get_mtim_card` | `GetMTIMCardReq.java` | `GetMTIMCardRes.java` | `?` |
| GetMultiLangTagConf | `ymicro.api.hmtagmgr.get_multi_lang_tag_conf` | `GetMultiLangTagConfReq.java` | `GetMultiLangTagConfRes.java` | `?` |
| GetQuestionnaireInfo | `ymicro.api.hmtagmgr.get_questionnaire_info` | `GetQuestionnaireInfoReq.java` | `GetQuestionnaireInfoRes.java` | `?` |
| GetQuestionnaireResult | `ymicro.api.hmtagmgr.get_questionnaire_result` | `GetQuestionnaireResultReq.java` | `GetQuestionnaireResultRes.java` | `?` |
| GetTagConf | `ymicro.api.hmtagmgr.get_tag_conf` | `GetTagConfReq.java` | `GetTagConfRes.java` | `?` |
| ReportQuestionnaire | `ymicro.api.hmtagmgr.report_questionnaire` | `ReportQuestionnaireReq.java` | `ReportQuestionnaireRes.java` | `?` |
| SetUserTag | `ymicro.api.hmtagmgr.set_user_tag` | `SetUserTagReq.java` | `SetUserTagRes.java` | `?` |
| UpdateMTTags | `ymicro.api.hmtagmgr.update_mt_tags` | `UpdateMTTagsReq.java` | `UpdateMTTagsRes.java` | `?` |

- `BatchGetUserTagsReq` — `uids` (1, int64[])
- `BatchGetUserTagsRes` — `result` (1, Result), `user_tags` (10, UserTagInfo[])
- `GetIMCardReq` — `open_id` (1, string), `uid` (2, int64)
- `GetIMCardRes` — `result` (1, Result), `user_card` (10, UserInfo)
- `GetMTIMCardReq` — `open_id` (1, string), `lang` (2, string), `from_open_id` (3, string)
- `GetMTIMCardRes` — `result` (1, Result), `user_card` (10, UserInfo)
- `GetMultiLangTagConfRes` — `result` (1, Result), `tags` (10, TagMultiLangInfo[])
- `GetQuestionnaireInfoRes` — `result` (1, Result), `Title` (10, string), `questions` (11, QuestionnaireInfo[])
- `GetQuestionnaireResultRes` — `result` (1, Result), `has_finished` (10, bool), `tags` (11, TagInfo[])
- `GetTagConfRes` — `result` (1, Result), `tags` (10, TagInfo[])
- `ReportQuestionnaireReq` — `answers` (1, ReportAnswer[])
- `ReportQuestionnaireRes` — `result` (1, Result), `tags` (10, TagInfo[])
- `SetUserTagReq` — `user_tags` (1, UserTagInfo[])
- `SetUserTagRes` — `result` (1, Result)
- `UpdateMTTagsReq` — `open_id` (1, string), `charm_values` (2, int64), `tag_type` (3, int32), `book_name` (4, string), `msg_num` (5, int32), `tags` (10, TagMultiLangInfo[])
- `UpdateMTTagsRes` — `result` (1, Result)

### `net.ihago.ymicro.api.interactivegamematch` — Interactivegamematch

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AcceptInvitation | `ymicro.api.interactivegamematch.accept_invitation` | `AcceptInvitationReq.java` | `AcceptInvitationRes.java` | `?` |
| CancelInvitation | `ymicro.api.interactivegamematch.cancel_invitation` | `CancelInvitationReq.java` | `CancelInvitationRes.java` | `?` |
| CancelRandomMatch | `ymicro.api.interactivegamematch.cancel_random_match` | `CancelRandomMatchReq.java` | `CancelRandomMatchRes.java` | `?` |
| GetBarrageConf | `ymicro.api.interactivegamematch.get_barrage_conf` | `GetBarrageConfReq.java` | `GetBarrageConfRes.java` | `?` |
| GetFriends | `ymicro.api.interactivegamematch.get_friends` | `GetFriendsReq.java` | `GetFriendsRes.java` | `?` |
| GetGiftConf | `ymicro.api.interactivegamematch.get_gift_conf` | `GetGiftConfReq.java` | `GetGiftConfRes.java` | `?` |
| GetMyRoomState | `ymicro.api.interactivegamematch.get_my_room_state` | `GetMyRoomStateReq.java` | `GetMyRoomStateRes.java` | `?` |
| GetRecomRoom | `ymicro.api.interactivegamematch.get_recom_room` | `GetRecomRoomReq.java` | `GetRecomRoomRes.java` | `?` |
| GetRoomState | `ymicro.api.interactivegamematch.get_room_state` | `GetRoomStateReq.java` | `GetRoomStateRes.java` | `?` |
| GetUserReadyInfo | `ymicro.api.interactivegamematch.get_user_ready_info` | `GetUserReadyInfoReq.java` | `GetUserReadyInfoRes.java` | `?` |
| InviteFriend | `ymicro.api.interactivegamematch.invite_friend` | `InviteFriendReq.java` | `InviteFriendRes.java` | `?` |
| RandomMatch | `ymicro.api.interactivegamematch.random_match` | `RandomMatchReq.java` | `RandomMatchRes.java` | `?` |
| RejectInvitation | `ymicro.api.interactivegamematch.reject_invitation` | `RejectInvitationReq.java` | `RejectInvitationRes.java` | `?` |
| ReportGameState | `ymicro.api.interactivegamematch.report_game_state` | `ReportGameStateReq.java` | `ReportGameStateRes.java` | `?` |

- `AcceptInvitationReq` — `inviter_uid` (1, int64), `invite_id` (2, string), `gid` (3, string), `cid` (4, string)
- `AcceptInvitationRes` — `result` (1, Result), `inviter_uid` (10, int64), `inviter_cid` (11, string)
- `CancelInvitationReq` — `invite_id` (1, string), `gid` (2, string), `invitee_uid` (3, int64), `cid` (4, string)
- `CancelInvitationRes` — `result` (1, Result)
- `CancelRandomMatchReq` — `gid` (1, string), `cid` (2, string)
- `CancelRandomMatchRes` — `result` (1, Result)
- `GetBarrageConfRes` — `result` (1, Result), `infos` (10, BarrageInfo[])
- `GetFriendsRes` — `result` (1, Result), `users` (10, UserInfo[])
- `GetGiftConfReq` — `gid` (1, string)
- `GetGiftConfRes` — `result` (1, Result), `gifts` (10, GiftInfo[])
- `GetMyRoomStateRes` — `result` (1, Result), `unoccupied` (10, bool)
- `GetRecomRoomReq` — `gid` (1, string)
- `GetRecomRoomRes` — `result` (1, Result), `cid` (10, string), `user` (11, UserInfo)
- `GetRoomStateRes` — `result` (1, Result), `room_infos` (10, RoomStateInfo[])
- `GetUserReadyInfoReq` — `gid` (1, string)
- `GetUserReadyInfoRes` — `result` (1, Result), `state` (10, int32), `self_cid` (11, string), `opposite_uid` (12, int64), `opposite_cid` (13, string), `match_type` (14, int32), `red_team_uid` (15, int64)
- `InviteFriendReq` — `invitee_uid` (1, int64), `gid` (2, string), `cid` (3, string)
- `InviteFriendRes` — `result` (1, Result), `invite_id` (10, string)
- `RandomMatchReq` — `gid` (1, string), `cid` (2, string)
- `RandomMatchRes` — `result` (1, Result)
- `RejectInvitationReq` — `inviter_uid` (1, int64), `invite_id` (2, string), `gid` (3, string), `reply_code` (4, int32)
- `RejectInvitationRes` — `result` (1, Result)
- `ReportGameStateReq` — `state` (1, int32), `gid` (2, string), `self_cid` (3, string), `opposite_uid` (4, int64), `opposite_cid` (5, string), `match_type` (6, int32), `red_team_uid` (7, int64), `winner` (8, int32)
- `ReportGameStateRes` — `result` (1, Result)

### `net.ihago.ymicro.api.pkgameactivity` — Pkgameactivity

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetUserDan | `ymicro.api.pkgameactivity.batch_get_user_dan` | `BatchGetUserDanReq.java` | `BatchGetUserDanRes.java` | `?` |
| CheckDropProps | `ymicro.api.pkgameactivity.check_drop_props` | `CheckDropPropsReq.java` | `CheckDropPropsRes.java` | `?` |
| FinishTask | `ymicro.api.pkgameactivity.finish_task` | `FinishTaskReq.java` | `FinishTaskRes.java` | `?` |
| GetDanConf | `ymicro.api.pkgameactivity.get_dan_conf` | `GetDanConfReq.java` | `GetDanConfRes.java` | `?` |
| GetDropProps | `ymicro.api.pkgameactivity.get_drop_props` | `GetDropPropsReq.java` | `GetDropPropsRes.java` | `?` |
| GetGameResult | `ymicro.api.pkgameactivity.get_game_result` | `GetGameResultReq.java` | `GetGameResultRes.java` | `?` |
| GetIntegralRecords | `ymicro.api.pkgameactivity.get_integral_records` | `GetIntegralRecordsReq.java` | `GetIntegralRecordsRes.java` | `?` |
| GetMatchPageInfo | `ymicro.api.pkgameactivity.get_match_page_info` | `GetMatchPageInfoReq.java` | `GetMatchPageInfoRes.java` | `?` |
| GetRankList | `ymicro.api.pkgameactivity.get_rank_list` | `GetRankListReq.java` | `GetRankListRes.java` | `?` |
| GetReward | `ymicro.api.pkgameactivity.get_reward` | `GetRewardReq.java` | `GetRewardRes.java` | `?` |
| GetUserActivityInfo | `ymicro.api.pkgameactivity.get_user_activity_info` | `GetUserActivityInfoReq.java` | `GetUserActivityInfoRes.java` | `?` |
| GetUserDanInfo | `ymicro.api.pkgameactivity.get_user_dan_info` | `GetUserDanInfoReq.java` | `GetUserDanInfoRes.java` | `?` |
| GetUserTasks | `ymicro.api.pkgameactivity.get_user_tasks` | `GetUserTasksReq.java` | `GetUserTasksRes.java` | `?` |
| PayForPKGame | `ymicro.api.pkgameactivity.pay_for_pk_game` | `PayForPKGameReq.java` | `PayForPKGameRes.java` | `?` |

- `BatchGetUserDanReq` — `uids` (1, int64[])
- `BatchGetUserDanRes` — `result` (1, Result), `dans` (10, int32[])
- `CheckDropPropsReq` — `scene_type` (1, int32), `room_id` (2, string)
- `CheckDropPropsRes` — `result` (1, Result), `card` (10, CardInfo), `watch_ads` (11, bool), `room_id` (12, string)
- `FinishTaskReq` — `task_type` (1, int32), `double_reward` (2, bool), `finish_uid` (3, int64)
- `FinishTaskRes` — `result` (1, Result), `reward` (10, Reward)
- `GetDanConfRes` — `result` (1, Result), `dans` (10, DanInfo[]), `coin_for_pk` (11, int64)
- `GetDropPropsReq` — `f179182id` (1, int64), `scene_type` (2, int32), `room_id` (3, string)
- `GetDropPropsRes` — `result` (1, Result), `issue_ok` (10, bool)
- `GetGameResultReq` — `gid` (1, string), `room_id` (2, string)
- `GetGameResultRes` — `result` (1, Result), `is_win` (10, bool), `current_integral` (11, int64), `next_dan_integral` (12, int64), `win_streak` (13, int64), `use_prop` (14, CardInfo), `dan` (15, DanInfo), `this_game_integral` (16, int64), `dan_diff` (17, int64), `win_rate` (18, int64)
- `GetIntegralRecordsReq` — `page` (12, Page)
- `GetIntegralRecordsRes` — `result` (1, Result), `integral` (10, IntegralInfo[]), `page` (20, Page)
- `GetMatchPageInfoRes` — `result` (1, Result), `card` (10, CardInfo)
- `GetRankListReq` — `page` (1, Page)
- `GetRankListRes` — `result` (1, Result), `ranks` (10, RankInfo[]), `my_rank` (11, RankInfo), `page` (12, Page)
- `GetRewardReq` — `task_type` (1, int32), `double_reward` (2, bool)
- `GetRewardRes` — `result` (1, Result), `reward` (11, Reward)
- `GetUserActivityInfoRes` — `result` (1, Result), `my_rank` (10, RankInfo), `coin_for_pk` (11, int64), `is_free` (12, bool), `countdown` (13, int64), `items` (14, GameItem[]), `start_time` (15, int64), `stop_time` (16, int64), `daily_coin_limit` (17, int64), `init_coin` (18, int64), `coin_amount` (19, int64), `get_initial_reward` (20, bool), `ad_id` (21, int64), `activity_id` (22, int64), `win_rate` (23, int64), `pkgame_tab_id` (24, int64)
- `GetUserDanInfoRes` — `result` (1, Result), `dan` (10, DanInfo)
- `GetUserTasksRes` — `result` (1, Result), `tasks` (10, TaskInfo[]), `global_task_all_count` (11, int32), `golbal_task_finished_count` (12, int32), `global_task_rewards` (13, GlobalTaskReward[])
- `PayForPKGameReq` — `room_id` (1, string), `uids` (2, int64[])
- `PayForPKGameRes` — `result` (1, Result), `pay_ok` (10, bool)

### `net.ihago.ymicro.api.revenue` — Turnover

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddCustomizedGift | `ymicro.api.revenue.add_customized_gift` | `AddCustomizedGiftReq.java` | `AddCustomizedGiftRes.java` | `?` |
| AddGlobalCoupon | `ymicro.api.revenue.add_global_coupon` | — | — | `?` |
| AddNoRevenueCurrencyType | `ymicro.api.revenue.add_no_revenue_currency_type` | `AddNoRevenueCurrencyTypeReq.java` | `AddNoRevenueCurrencyTypeRes.java` | `?` |
| AddOrUpdateActivityConfig | `ymicro.api.revenue.add_or_update_activity_config` | — | — | `?` |
| CheckPropsUsedCountryStat | `ymicro.api.revenue.check_props_used_country_stat` | `CheckPropsUsedCountryStatReq.java` | `CheckPropsUsedCountryStatRes.java` | `?` |
| CheckShowCouponModal | `ymicro.api.revenue.check_show_coupon_modal` | `CheckShowCouponModalReq.java` | `CheckShowCouponModalRes.java` | `?` |
| ConvertAmount | `ymicro.api.revenue.convert_amount` | `ConvertAmountReq.java` | `ConvertAmountRes.java` | `?` |
| DirectWithdraw | `ymicro.api.revenue.direct_withdraw` | — | — | `?` |
| GetCustomizedGiftSelfShow | `ymicro.api.revenue.get_customized_gift_self_show` | `GetCustomizedGiftSelfShowReq.java` | `GetCustomizedGiftSelfShowRes.java` | `?` |
| GetCustomizedGiftTemplates | `ymicro.api.revenue.get_customized_gift_templates` | `GetCustomizedGiftTemplatesReq.java` | `GetCustomizedGiftTemplatesRes.java` | `?` |
| GetFirstChargeTimeWithGift | `ymicro.api.revenue.get_first_charge_time_with_gift` | — | `GetFirstChargeTimeWithGiftRes.java` | `?` |
| GetIssueCurrencyAmount | `ymicro.api.revenue.get_issue_currency_amount` | `GetIssueCurrencyAmountReq.java` | `GetIssueCurrencyAmountRes.java` | `?` |
| GetUser | `ymicro.api.revenue.get_user` | `GetUserReq.java` | `GetUserRes.java` | `?` |
| GetUserAccountHistoryMark | `ymicro.api.revenue.get_user_account_history_mark` | `GetUserReq.java` | `GetUserRes.java` | `?` |
| GetUserBalance | `ymicro.api.revenue.get_user_balance` | `GetUserBalanceReq.java` | `GetUserBalanceRes.java` | `?` |
| GetUserRechargeTimes | `ymicro.api.revenue.get_user_recharge_times` | `GetUserReq.java` | `GetUserRes.java` | `?` |
| HasAdPropsPermission | `ymicro.api.revenue.has_ad_props_permission` | `HasAdPropsPermissionReq.java` | — | `?` |
| IsFirstCharge | `ymicro.api.revenue.is_first_charge` | — | — | `?` |
| IsSuperBeansUser | `ymicro.api.revenue.is_super_beans_user` | `IsSuperBeansUserReq.java` | — | `?` |
| MsgConfirm | `ymicro.api.revenue.msg_confirm` | `MsgConfirmReq.java` | `MsgConfirmRes.java` | `?` |
| QueryChargeOrder | `ymicro.api.revenue.query_charge_order` | `QueryChargeOrderReq.java` | `QueryChargeOrderRes.java` | `?` |
| QueryConsumeCurrencyRate | `ymicro.api.revenue.query_consume_currency_rate` | `QueryConsumeCurrencyRateReq.java` | `QueryConsumeCurrencyRateRes.java` | `?` |
| QueryCouponSummary | `ymicro.api.revenue.query_coupon_summary` | `QueryCouponSummaryReq.java` | `QueryCouponSummaryRes.java` | `?` |
| QueryCustomerServiceCondition | `ymicro.api.revenue.query_customer_service_condition` | `QueryCustomerServiceConditionReq.java` | `QueryCustomerServiceConditionRes.java` | `?` |
| QueryNewestPropsUsedRecords | `ymicro.api.revenue.query_newest_props_used_records` | `QueryNewestPropsUsedRecordsReq.java` | `QueryNewestPropsUsedRecordsRes.java` | `?` |
| QueryRiskUIDList | `ymicro.api.revenue.query_risk_uid_list` | `QueryRiskUIDListReq.java` | `QueryRiskUIDListRes.java` | `?` |
| QueryUseNewCurrency | `ymicro.api.revenue.query_use_new_currency` | `QueryUseNewCurrencyReq.java` | `QueryUseNewCurrencyRes.java` | `?` |
| QueryUserAccountHistoryList | `ymicro.api.revenue.query_user_account_history_list` | `QueryUserAccountHistoryListReq.java` | `QueryUserAccountHistoryListRes.java` | `?` |
| QueryUserBalanceGlobal | `ymicro.api.revenue.query_user_balance_global` | — | — | `?` |
| QueryWithdraw | `ymicro.api.revenue.query_withdraw` | `QueryWithdrawReq.java` | `QueryWithdrawRes.java` | `?` |
| QueryWithdrawThirdAccount | `ymicro.api.revenue.query_withdraw_third_account` | `QueryWithdrawThirdAccountReq.java` | `QueryWithdrawThirdAccountRes.java` | `?` |
| ReadMessage | `ymicro.api.revenue.read_message` | `ReadMessageReq.java` | `ReadMessageRes.java` | `?` |
| SetCustomizedGiftSelfShow | `ymicro.api.revenue.set_customized_gift_self_show` | `SetCustomizedGiftSelfShowReq.java` | `SetCustomizedGiftSelfShowRes.java` | `?` |
| ShowCustomerService | `ymicro.api.revenue.show_customer_service` | `ShowCustomerServiceReq.java` | `ShowCustomerServiceRes.java` | `?` |
| UpdateCustomizedGift | `ymicro.api.revenue.update_customized_gift` | `UpdateCustomizedGiftReq.java` | `UpdateCustomizedGiftRes.java` | `?` |
| UpdateGlobalCoupon | `ymicro.api.revenue.update_global_coupon` | — | — | `?` |
| UpdateRiskUIDList | `ymicro.api.revenue.update_risk_uid_list` | `UpdateRiskUIDListReq.java` | `UpdateRiskUIDListRes.java` | `?` |
| ValidateRiskUser | `ymicro.api.revenue.validate_risk_user` | `ValidateRiskUserReq.java` | `ValidateRiskUserRes.java` | `?` |

- `AddCustomizedGiftReq` — `sequence` (1, string), `uid` (2, int64), `vid` (3, int64), `svip` (4, int32), `level` (5, int32), `template_id` (6, int64), `customized_resource` (7, CustomizedResource), `ultra` (8, int32)
- `AddCustomizedGiftRes` — `result` (1, Result), `prop_id` (2, int64)
- `AddNoRevenueCurrencyTypeReq` — `appid` (1, int64), `cn_currency_name` (2, string), `en_currency_name` (3, string), `f179186id` (4, int64)
- `AddNoRevenueCurrencyTypeRes` — `result` (1, Result)
- `CheckPropsUsedCountryStatReq` — `anchor_uid` (1, int64)
- `CheckPropsUsedCountryStatRes` — `result` (1, Result), `show_stat` (2, bool)
- `CheckShowCouponModalReq` — `commodity_type` (1, int64)
- `CheckShowCouponModalRes` — `result` (1, Result), `show` (2, bool), `coupon_id` (3, int64), `count` (4, int64), `acquire_time` (5, int64), `jump_url` (6, string)
- `ConvertAmountReq` — `uid` (1, int64), `appid` (2, int32), `amount` (3, int64), `sourceType` (4, int32), `targetType` (5, int32)
- `ConvertAmountRes` — `result` (1, Result), `currencyType` (2, int32), `amount` (3, int64)
- `GetCustomizedGiftSelfShowReq` — `sequence` (1, string), `prop_id` (2, int64)
- `GetCustomizedGiftSelfShowRes` — `result` (1, Result), `self_show` (2, bool)
- `GetCustomizedGiftTemplatesReq` — `sequence` (1, int64), `app_id` (2, int32), `language` (3, string)
- `GetCustomizedGiftTemplatesRes` — `result` (1, Result), `templates` (2, CustomizedGiftTemplate[])
- `GetFirstChargeTimeWithGiftRes` — `result` (1, Result), `first_charge_time` (2, int64)
- `GetIssueCurrencyAmountReq` — `externOrderId` (1, string)
- `GetIssueCurrencyAmountRes` — `result` (1, Result), `currencyType` (2, int32), `issueAmount` (3, int64), `chargeVirtCurrency` (4, int64), `bonusVirtCurrency` (5, int64)
- `GetUserReq` — `uid` (1, int64), `appid` (2, int32), `showProps` (3, bool), `showFrozenStatus` (4, bool), `showBeansType` (5, bool), `currencyTypes` (6, int32[])
- `GetUserRes` — `result` (1, Result), `accounts` (2, UserAccount[]), `userProps` (3, UserProps[]), `accountPeriods` (4, UserAccountPeriod[]), `useBeans` (5, int32)
- `GetUserReq` — `uid` (1, int64), `appid` (2, int32), `showProps` (3, bool), `showFrozenStatus` (4, bool), `showBeansType` (5, bool), `currencyTypes` (6, int32[])
- `GetUserRes` — `result` (1, Result), `accounts` (2, UserAccount[]), `userProps` (3, UserProps[]), `accountPeriods` (4, UserAccountPeriod[]), `useBeans` (5, int32)
- `GetUserBalanceReq` — `appid` (1, int32), `uid` (2, int64), `currency_types` (3, int32[])
- `GetUserBalanceRes` — `result` (1, Result), `account` (2, UserAccount[])
- `GetUserReq` — `uid` (1, int64), `appid` (2, int32), `showProps` (3, bool), `showFrozenStatus` (4, bool), `showBeansType` (5, bool), `currencyTypes` (6, int32[])
- `GetUserRes` — `result` (1, Result), `accounts` (2, UserAccount[]), `userProps` (3, UserProps[]), `accountPeriods` (4, UserAccountPeriod[]), `useBeans` (5, int32)
- `HasAdPropsPermissionReq` — `location_id` (1, int64), `expand` (2, string)
- `IsSuperBeansUserReq` — `appid` (1, int32), `uid` (2, int64)
- `MsgConfirmReq` — `uid` (1, int64), `source` (2, int32), `expand` (3, string)
- `MsgConfirmRes` — `result` (1, Result)
- `QueryChargeOrderReq` — `start_time` (1, int64), `end_time` (2, int64), `status` (3, int32[]), `page` (4, int32), `page_size` (5, int32), `extern_order_id` (6, string)
- `QueryChargeOrderRes` — `result` (1, Result), `orders` (2, ChargeOrder[])
- `QueryConsumeCurrencyRateReq` — `sourceCurrencyType` (1, int32), `targetCurrencyType` (2, int32)
- `QueryConsumeCurrencyRateRes` — `result` (1, Result), `rate` (2, int32)
- `QueryCouponSummaryReq` — `commodity_type` (1, int64), `need_msg_id` (2, bool), `game_id` (3, string), `lang` (4, string)
- `QueryCouponSummaryRes` — `result` (1, Result), `msg_notification` (2, bool), `items` (3, CouponSummaryItem[]), `gameTips` (4, string)
- `QueryCustomerServiceConditionRes` — `result` (1, Result), `mid_min` (2, double), `mid_max` (3, double), `mid_fail_threshold` (4, double), `high_min` (5, double), `high_max` (6, double), `high_fail_threshold` (7, double), `is_black` (8, bool), `backtrack_duration` (9, int64)
- `QueryNewestPropsUsedRecordsReq` — `anchorUid` (1, int64), `propId` (2, int32), `startTime` (3, int64), `limit` (4, int32)
- `QueryNewestPropsUsedRecordsRes` — `result` (1, Result), `records` (2, PropsUsedRecord[])
- `QueryRiskUIDListReq` — `appid` (1, int32)
- `QueryRiskUIDListRes` — `result` (1, Result)
- `QueryUseNewCurrencyReq` — `uid` (1, int64), `appid` (2, int32), `currencyType` (3, int32)
- `QueryUseNewCurrencyRes` — `result` (1, Result), `isUseNewCurrency` (2, bool), `origCurrencyType` (3, int32), `newCurrencyType` (4, int32)
- `QueryUserAccountHistoryListReq` — `page` (1, Page), `uid` (2, int64), `currency_type` (3, int64), `opt_types` (4, int64[]), `start_time` (5, int64), `end_time` (6, int64)
- `QueryUserAccountHistoryListRes` — `result` (1, Result), `page` (2, Page), `items` (3, UserHistoryItem[])
- `QueryWithdrawReq` — `uid` (1, int64), `seqId` (2, string)
- `QueryWithdrawRes` — `result` (1, Result), `item` (2, WithdrawItem)
- `QueryWithdrawThirdAccountReq` — `uid` (1, int64), `status` (2, string[])
- `QueryWithdrawThirdAccountRes` — `result` (1, Result), `items` (2, ThirdAcct[])
- `ReadMessageReq` — `commodity_type` (1, int64), `coupon_id_list` (2, int64[]), `msg_id_list` (3, int64[])
- `ReadMessageRes` — `result` (1, Result)
- `SetCustomizedGiftSelfShowReq` — `sequence` (1, string), `prop_id` (2, int64), `self_show` (3, bool)
- `SetCustomizedGiftSelfShowRes` — `result` (1, Result)
- `ShowCustomerServiceRes` — `result` (1, Result), `show` (2, bool), `app_order_id` (3, string), `fail_pay_channel` (4, string)
- `UpdateCustomizedGiftReq` — `sequence` (1, string), `prop_id` (2, int64), `uid` (3, int64), `customized_resource` (4, CustomizedResource), `level` (5, int32), `audit_status` (6, int32), `svip` (7, int32), `disable` (8, int32), `action` (9, UpdateCustomizedGiftAction), `vid` (10, int64), `ultra` (11, int32), `panel_shelf_action` (12, int32)
- `UpdateCustomizedGiftRes` — `result` (1, Result)
- `UpdateRiskUIDListReq` — `appid` (1, int32)
- `UpdateRiskUIDListRes` — `result` (1, Result)
- `ValidateRiskUserRes` — `result` (1, Result), `is_risk_user` (2, bool)

### `net.ihago.ymicro.srv.adstrategy` — AdStrategy

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetJointOpGameAdStategy | `ymicro.srv.adstrategy.get_joint_op_game_ad_stategy` | `GetJointOpGameAdStategyReq.java` | `GetJointOpGameAdStategyRes.java` | `?` |

- `GetJointOpGameAdStategyReq` — `current_gid` (1, string), `location_id` (2, int64)
- `GetJointOpGameAdStategyRes` — `result` (1, Result), `daily_play_limit` (10, int64), `play_interval` (11, int64), `no_need_to_play_ads` (13, bool), `ad_id` (14, string), `location_id` (15, int64)

### `net.ihago.ymicro.srv.cpadvanced` — Cpadvanced

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetCurrentFriendSign | `ymicro.srv.cpadvanced.batch_get_current_friend_sign` | `BatchGetCurrentFriendSignReq.java` | `BatchGetCurrentFriendSignRes.java` | `?` |
| GetCurrentFriendSign | `ymicro.srv.cpadvanced.get_current_friend_sign` | `GetCurrentFriendSignReq.java` | `GetCurrentFriendSignRes.java` | `?` |
| GetUserFriendSignConf | `ymicro.srv.cpadvanced.get_user_friend_sign_conf` | `GetUserFriendSignConfReq.java` | `GetUserFriendSignConfRes.java` | `?` |
| GetUserFriendSignDetail | `ymicro.srv.cpadvanced.get_user_friend_sign_detail` | `GetUserFriendSignDetailReq.java` | `GetUserFriendSignDetailRes.java` | `?` |
| SelectAFriendSign | `ymicro.srv.cpadvanced.select_a_friend_sign` | `SelectAFriendSignReq.java` | `SelectAFriendSignRes.java` | `?` |

- `BatchGetCurrentFriendSignReq` — `peer_uids` (1, int64[])
- `BatchGetCurrentFriendSignRes` — `result` (1, Result), `curr_friend_signs` (11, CurrFriendSignInfo[])
- `GetCurrentFriendSignReq` — `peer_uid` (1, int64)
- `GetCurrentFriendSignRes` — `result` (1, Result), `curr_friend_sign` (11, CurrFriendSignInfo)
- `GetUserFriendSignConfRes` — `result` (1, Result), `sign_confs` (3, SignTaskDetail[])
- `GetUserFriendSignDetailReq` — `peer_uid` (1, int64)
- `GetUserFriendSignDetailRes` — `result` (1, Result), `already_light_up` (2, int32), `sign_task_task_details` (3, SignTaskDetail[]), `current_wear_type` (4, int32)
- `SelectAFriendSignReq` — `peer_uid` (1, int64), `friend_sign_type` (11, int32), `is_take_off` (12, bool)
- `SelectAFriendSignRes` — `result` (1, Result)

### `net.ihago.ymicro.srv.fmgrowup` — Fmgrowup

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetFamilyGrowUpInfo | `ymicro.srv.fmgrowup.get_family_grow_up_info` | `GetFamilyGrowUpInfoReq.java` | `GetFamilyGrowUpInfoRes.java` | `?` |
| GetFmOfficialAttestationTag | `ymicro.srv.fmgrowup.get_fm_official_attestation_tag` | `GetFmOfficialAttestationTagReq.java` | `GetFmOfficialAttestationTagRes.java` | `?` |

- `GetFamilyGrowUpInfoReq` — `cid` (1, string)
- `GetFamilyGrowUpInfoRes` — `result` (1, Result), `growup_info` (10, GrowUpInfo), `is_official` (11, bool), `is_show` (12, bool)
- `GetFmOfficialAttestationTagReq` — `cid` (1, string), `attestation_types` (2, int32[])
- `GetFmOfficialAttestationTagRes` — `result` (1, Result), `fm_official_attestation_tags` (2, FmOfficialAttestationTag[])

### `net.ihago.ymicro.srv.gamemall` — GameMallConf

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BuyGameSkin | `ymicro.srv.gamemall.buy_game_skin` | `BuyGameSkinReq.java` | `BuyGameSkinRes.java` | `?` |
| CheckFakeStrategy | `ymicro.srv.gamemall.check_fake_strategy` | `CheckFakeStrategyReq.java` | `CheckFakeStrategyRes.java` | `?` |
| GetGamePropsConf | `ymicro.srv.gamemall.get_game_props_conf` | `GetGamePropsConfReq.java` | `GetGamePropsConfRes.java` | `?` |
| GetGameSkinConf | `ymicro.srv.gamemall.get_game_skin_conf` | `GetGameSkinConfReq.java` | `GetGameSkinConfRes.java` | `?` |
| GetSampleSkinConf | `ymicro.srv.gamemall.get_sample_skin_conf` | `GetSampleSkinConfReq.java` | `GetSampleSkinConfRes.java` | `?` |
| ReceiveSampleSkin | `ymicro.srv.gamemall.receive_sample_skin` | `ReceiveSampleSkinReq.java` | `ReceiveSampleSkinRes.java` | `?` |
| UseGameProp | `ymicro.srv.gamemall.use_game_prop` | `UseGamePropReq.java` | `UseGamePropRes.java` | `?` |

- `BuyGameSkinReq` — `gid` (1, string), `commodity_type` (2, int32), `commodity_id` (3, int64), `currency_type` (4, int32)
- `BuyGameSkinRes` — `result` (1, Result)
- `CheckFakeStrategyReq` — `gid` (1, string), `oppo_uid` (2, int64)
- `CheckFakeStrategyRes` — `result` (1, Result)
- `GetGamePropsConfRes` — `result` (1, Result), `props` (10, GameProp[]), `result_msg_show_duration` (11, int64), `props_show_order` (12, int64[]), `splash_ink_id` (13, int64)
- `GetGameSkinConfRes` — `result` (1, Result), `game_skins` (10, GameSkin[])
- `GetSampleSkinConfRes` — `result` (1, Result), `skins` (10, SampleInfo[]), `ad_id` (11, int64)
- `ReceiveSampleSkinReq` — `gid` (1, string), `commodity_type` (2, int32), `commodity_id` (3, int64)
- `ReceiveSampleSkinRes` — `result` (1, Result)
- `UseGamePropReq` — `commodity_type` (1, int32), `commodity_id` (2, int64), `to_uid` (3, int64), `gid` (4, string), `room_id` (5, string)
- `UseGamePropRes` — `result` (1, Result), `anim_url` (10, string)

### `net.ihago.ymicro.srv.greetchat` — Greetchat

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetUserGreetChatCond | `ymicro.srv.greetchat.get_user_greet_chat_cond` | `GetUserGreetChatCondReq.java` | `GetUserGreetChatCondRes.java` | `?` |
| ReportSceneEntryStageOne | `ymicro.srv.greetchat.report_scene_entry_stage_one` | `ReportSceneEntryStageOneReq.java` | `ReportSceneEntryStageOneRes.java` | `?` |
| ReportSceneEntryStageTwo | `ymicro.srv.greetchat.report_scene_entry_stage_two` | `ReportSceneEntryStageTwoReq.java` | `ReportSceneEntryStageTwoRes.java` | `?` |

- `GetUserGreetChatCondRes` — `result` (1, Result), `is_new_register_user` (11, bool), `interval_to_refresh_cond` (12, int64)
- `ReportSceneEntryStageOneRes` — `result` (1, Result), `next_report_interval_secs` (11, int64)
- `ReportSceneEntryStageTwoRes` — `result` (1, Result)

### `net.ihago.ymicro.srv.uaasadmin` — UaasCSClient

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CheckAccount | `ymicro.srv.uaasadmin.check_account` | `CheckAccountReq.java` | — | `?` |
| CreateAccountClaim | `ymicro.srv.uaasadmin.create_account_claim` | `CreateAccountClaimReq.java` | — | `?` |
| QueryAccountClaim | `ymicro.srv.uaasadmin.query_account_claim` | `QueryAccountClaimReq.java` | — | `?` |
| SendCode | `ymicro.srv.uaasadmin.send_code` | `SendCodeReq.java` | — | `?` |

- `CheckAccountReq` — `vid` (1, int64)
- `CreateAccountClaimReq` — `order` (2, WorkOrder), `evidence` (3, ClientEvidence), `sms_code` (4, string), `nonce` (5, string), `f179204ts` (6, string)
- `QueryAccountClaimReq` — `claim_no` (1, string), `lang` (2, string), `mobile` (3, string), `country_code` (4, string), `sms_code` (5, string), `nonce` (6, string), `f179206ts` (7, string)
- `SendCodeReq` — `order_no` (1, string), `verify_id` (2, string), `whatsapp_installed` (3, bool)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
