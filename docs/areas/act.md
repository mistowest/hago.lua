# Area `act`

[← index](INDEX.md)

**305** classes under `sources/net/ihago/act` · **5** services · **110** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.act.api.cointaskcenter` | CoinTaskCenterService | 3 |
| `net.ihago.act.api.goldcoingame` | GoldCoinGameService | 91 |
| `net.ihago.act.api.lowactive` | NewUserPath | 12 |
| `net.ihago.act.api.luckygift` | AppLuckyGift | 2 |
| `net.ihago.act.api.returnusers` | ReturnUsersServices | 2 |

## Routes and messages

### `net.ihago.act.api.cointaskcenter` — CoinTaskCenterService

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddSpecialTaskCoin | `act.api.cointaskcenter.add_special_task_coin` | `AddSpecialTaskCoinReq.java` | `AddSpecialTaskCoinRsp.java` | `?` |
| GetSpecialTaskInfo | `act.api.cointaskcenter.get_special_task_info` | `GetSpecialTaskInfoReq.java` | `GetSpecialTaskInfoRsp.java` | `?` |
| GetTaskFinishInfo | `act.api.cointaskcenter.get_task_finish_info` | `GetTaskFinishInfoReq.java` | `GetTaskFinishInfoRsp.java` | `?` |

- `AddSpecialTaskCoinReq` — `task_id` (1, ETaskID)
- `AddSpecialTaskCoinRsp` — `result` (1, Result), `balance` (2, int64)
- `GetSpecialTaskInfoReq` — `task_id` (1, ETaskID)
- `GetSpecialTaskInfoRsp` — `result` (1, Result), `is_finish` (2, bool), `coins` (3, int64)
- `GetTaskFinishInfoRsp` — `result` (1, Result), `all_times` (2, int32), `finish_times` (3, int32)

### `net.ihago.act.api.goldcoingame` — GoldCoinGameService

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddActivityConfig | `act.api.goldcoingame.add_activity_config` | `AddActivityConfigReq.java` | `AddActivityConfigRsp.java` | `?` |
| AddActivityJoinNum | `act.api.goldcoingame.add_activity_join_num` | `AddActivityJoinNumReq.java` | `AddActivityJoinNumRsp.java` | `?` |
| AddAwardUserInfo | `act.api.goldcoingame.add_award_user_info` | `AddAwardUserReq.java` | `AddAwardUserRsp.java` | `?` |
| AddLottoNumber | `act.api.goldcoingame.add_lotto_number` | `AddLottoNumberReq.java` | `AddLottoNumberRsp.java` | `?` |
| AddLudoBarrage | `act.api.goldcoingame.add_ludo_barrage` | `AddLudoBarrageReq.java` | `AddLudoBarrageRsp.java` | `?` |
| AddMallInfoConfig | `act.api.goldcoingame.add_mall_info_config` | `AddMallInfoConfigReq.java` | `AddMallInfoConfigRsp.java` | `?` |
| AddMoreCoin | `act.api.goldcoingame.add_more_coin` | `AddMoreCoinReq.java` | `AddMoreCoinRsp.java` | `?` |
| AddOfflineCoins | `act.api.goldcoingame.add_offline_coins` | `AddOfflineCoinsReq.java` | `AddOfflineCoinsRsp.java` | `?` |
| AddRedeemCode | `act.api.goldcoingame.add_redeem_code` | `AddRedeemCodeReq.java` | `AddRedeemCodeRsp.java` | `?` |
| AddTaskRecord | `act.api.goldcoingame.add_task_record` | `AddTaskRecordReq.java` | `AddTaskRecordRsp.java` | `?` |
| AddTreasureConfig | `act.api.goldcoingame.add_treasure_config` | `AddTreasureConfigReq.java` | `AddTreasureConfigRsp.java` | `?` |
| AddTreasureTicket | `act.api.goldcoingame.add_treasure_ticket` | `AddTreasureTicketReq.java` | `AddTreasureTicketRsp.java` | `?` |
| AwardWinnerInfo | `act.api.goldcoingame.award_winner_info` | `AwardWinnerInfoReq.java` | `AwardWinnerInfoRsp.java` | `?` |
| BatchGetUserCoinInfo | `act.api.goldcoingame.batch_get_user_coin_info` | `BatchGetUserCoinInfoReq.java` | `BatchGetUserCoinInfoRsp.java` | `?` |
| BatchGetUserCoinInfoV2 | `act.api.goldcoingame.batch_get_user_coin_info_v2` | `BatchGetUserCoinInfoV2Req.java` | `BatchGetUserCoinInfoRsp.java` | `?` |
| CheckSimplePhoneVeifyCode | `act.api.goldcoingame.check_simple_phone_veify_code` | `CheckSimplePhoneVeifyCodeReq.java` | `CheckSimplePhoneVeifyCodeRsp.java` | `?` |
| CheckUserAccount | `act.api.goldcoingame.check_user_account` | `CheckUserAccountReq.java` | `CheckUserAccountRsp.java` | `?` |
| ClickPopupMall | `act.api.goldcoingame.click_popup_mall` | `ClickPopupMallReq.java` | `ClickPopupMallRsp.java` | `?` |
| DecrUserCoin | `act.api.goldcoingame.decr_user_coin` | `DecrUserCoinReq.java` | `DecrUserCoinRsp.java` | `?` |
| DelActivityConfig | `act.api.goldcoingame.del_activity_config` | `DelActivityConfigReq.java` | `DelActivityConfigRsp.java` | `?` |
| ExchangeItem | `act.api.goldcoingame.exchange_item` | `ExchangeItemReq.java` | `ExchangeItemRsp.java` | `?` |
| GetActivity | `act.api.goldcoingame.get_activity` | `GetActivityReq.java` | `GetActivityRsp.java` | `?` |
| GetActivityConfig | `act.api.goldcoingame.get_activity_config` | `GetActivityConfigReq.java` | `GetActivityConfigRsp.java` | `?` |
| GetActivityConfigByID | `act.api.goldcoingame.get_activity_config_by_id` | `GetActivityConfigByIDReq.java` | `GetActivityConfigByIDRsp.java` | `?` |
| GetAwardUserInfo | `act.api.goldcoingame.get_award_user_info` | — | `GetAwardUserRsp.java` | `?` |
| GetBeanBubbleMall | `act.api.goldcoingame.get_bean_bubble_mall` | `GetBeanBubbleMallReq.java` | `GetBeanBubbleMallRsp.java` | `?` |
| GetCoinConfig | `act.api.goldcoingame.get_coin_config` | `GetCoinConfigReq.java` | `GetCoinConfigRsp.java` | `?` |
| GetDoubleProcessStatus | `act.api.goldcoingame.get_double_process_status` | `GetDoubleProcessStatusReq.java` | `GetDoubleProcessStatusRsp.java` | `?` |
| GetExchangeRecord | `act.api.goldcoingame.get_exchange_record` | `GetExchangeRecordReq.java` | `GetExchangeRecordRsp.java` | `?` |
| GetGlobalExchangeLogs | `act.api.goldcoingame.get_global_exchange_logs` | `GetGlobalExchangeLogsReq.java` | `GetGlobalExchangeLogsRsp.java` | `?` |
| GetGoldCoinGradeConfig | `act.api.goldcoingame.get_gold_coin_grade_config` | `GetGoldCoinGradeConfigReq.java` | `GetGoldCoinGradeConfigRes.java` | `?` |
| GetGoldCoinWithdraw | `act.api.goldcoingame.get_gold_coin_withdraw` | `GetGoldCoinWithdrawReq.java` | `GetGoldCoinWithdrawRes.java` | `?` |
| GetGoldCoinWorth | `act.api.goldcoingame.get_gold_coin_worth` | `GetGoldCoinWorthReq.java` | `GetGoldCoinWorthRes.java` | `?` |
| GetLottoActivityInfo | `act.api.goldcoingame.get_lotto_activity_info` | `GetLottoActivityInfoReq.java` | `GetLottoActivityInfoRsp.java` | `?` |
| GetLottoBarrage | `act.api.goldcoingame.get_lotto_barrage` | `GetLottoBarrageReq.java` | `GetLottoBarrageRsp.java` | `?` |
| GetLottoConfig | `act.api.goldcoingame.get_lotto_config` | `GetLottoConfigReq.java` | `GetLottoConfigRsp.java` | `?` |
| GetLottoEnterCardInfo | `act.api.goldcoingame.get_lotto_enter_card_info` | `GetLottoEnterCardInfoReq.java` | `GetLottoEnterCardInfoRsp.java` | `?` |
| GetLottoNumbers | `act.api.goldcoingame.get_lotto_numbers` | `GetLottoNumbersReq.java` | `GetLottoNumbersRsp.java` | `?` |
| GetLottoUserRecord | `act.api.goldcoingame.get_lotto_user_record` | `GetLottoUserRecordReq.java` | `GetLottoUserRecordRsp.java` | `?` |
| GetMallInfo | `act.api.goldcoingame.get_mall_info` | `GetMallInfoReq.java` | `GetMallInfoRsp.java` | `?` |
| GetMallInfoConfig | `act.api.goldcoingame.get_mall_info_config` | `GetMallInfoConfigReq.java` | `GetMallInfoConfigRsp.java` | `?` |
| GetMineCoinInfo | `act.api.goldcoingame.get_mine_coin_info` | `GetMineCoinInfoReq.java` | `GetMineCoinInfoRsp.java` | `?` |
| GetMineCoinLogs | `act.api.goldcoingame.get_mine_coin_logs` | `GetMineCoinLogsReq.java` | `GetMineCoinLogsRsp.java` | `?` |
| GetMoreCoin | `act.api.goldcoingame.get_more_coin` | `GetMoreCoinReq.java` | `GetMoreCoinRsp.java` | `?` |
| GetNewMall | `act.api.goldcoingame.get_new_mall` | `GetNewMallReq.java` | `GetNewMallRes.java` | `?` |
| GetNewTag | `act.api.goldcoingame.get_new_tag` | `GetNewTagReq.java` | `GetNewTagRsp.java` | `?` |
| GetPhoneVerifyCode | `act.api.goldcoingame.get_phone_verify_code` | `GetPhoneVerifyCodeReq.java` | `GetPhoneVerifyCodeRsp.java` | `?` |
| GetPlayGameCoinBubble | `act.api.goldcoingame.get_play_game_coin_bubble` | `GetPlayGameCoinBubbleReq.java` | `GetPlayGameCoinBubbleRsp.java` | `?` |
| GetPlayGameList | `act.api.goldcoingame.get_play_game_list` | `GetPlayGameListReq.java` | `GetPlayGameListRsp.java` | `?` |
| GetPopupMall | `act.api.goldcoingame.get_popup_mall` | `GetPopupMallReq.java` | `GetPopupMallRsp.java` | `?` |
| GetRechargePhoneRecord | `act.api.goldcoingame.get_recharge_phone_record` | `GetRechargePhoneRecordReq.java` | `GetRechargePhoneRecordRsp.java` | `?` |
| GetRedeemCodeInfo | `act.api.goldcoingame.get_redeem_code_info` | `GetRedeemCodeInfoReq.java` | `GetRedeemCodeInfoRsp.java` | `?` |
| GetSimilarBalanceUsers | `act.api.goldcoingame.get_similar_balance_users` | `GetSimilarBalanceUsersReq.java` | `GetSimilarBalanceUsersRsp.java` | `?` |
| GetSimplePhoneVerifyCode | `act.api.goldcoingame.get_simple_phone_verify_code` | `GetSimplePhoneVerifyCodeReq.java` | `GetSimplePhoneVerifyCodeRsp.java` | `?` |
| GetTaskRecords | `act.api.goldcoingame.get_task_records` | `GetTaskRecordsReq.java` | `GetTaskRecordsRsp.java` | `?` |
| GetTreasureConfig | `act.api.goldcoingame.get_treasure_config` | `GetTreasureConfigReq.java` | `GetTreasureConfigRsp.java` | `?` |
| GetTreasureIdInfo | `act.api.goldcoingame.get_treasure_id_info` | `GetTreasureIdInfoReq.java` | `GetTreasureIdInfoRsp.java` | `?` |
| GetTreasureInfo | `act.api.goldcoingame.get_treasure_info` | `GetTreasureInfoReq.java` | `GetTreasureInfoRsp.java` | `?` |
| GetUpdateTip | `act.api.goldcoingame.get_update_tip` | `GetUpdateTipReq.java` | `GetUpdateTipRsp.java` | `?` |
| GetUserCoinInfo | `act.api.goldcoingame.get_user_coin_info` | `GetUserCoinInfoReq.java` | `GetUserCoinInfoRsp.java` | `?` |
| GetUserResultCoinInfo | `act.api.goldcoingame.get_user_result_coin_info` | `GetUserResultCoinInfoReq.java` | `GetUserResultCoinInfoRsp.java` | `?` |
| HasFirstGold | `act.api.goldcoingame.has_first_gold` | `HasFirstGoldReq.java` | `HasFirstGoldRsp.java` | `?` |
| IncrUserCoin | `act.api.goldcoingame.incr_user_coin` | `IncrUserCoinReq.java` | `IncrUserCoinRsp.java` | `?` |
| IssueGoldCoin | `act.api.goldcoingame.issue_gold_coin` | `IssueGoldCoinReq.java` | `IssueGoldCoinRsp.java` | `?` |
| IssueUpdateCoin | `act.api.goldcoingame.issue_update_coin` | `IssueUpdateCoinReq.java` | `IssueUpdateCoinRsp.java` | `?` |
| ListActivityConfig | `act.api.goldcoingame.list_activity_config` | `ListActivityConfigReq.java` | `ListActivityConfigRsp.java` | `?` |
| ListMallInfoConfig | `act.api.goldcoingame.list_mall_info_config` | `ListMallInfoConfigReq.java` | `ListMallInfoConfigRsp.java` | `?` |
| ListTreasureConfig | `act.api.goldcoingame.list_treasure_config` | `ListTreasureConfigReq.java` | `ListTreasureConfigRsp.java` | `?` |
| MallBatchSendIMMsg | `act.api.goldcoingame.mall_batch_send_im_msg` | `MallBatchSendIMMsgReq.java` | `MallBatchSendIMMsgRsp.java` | `?` |
| PhoneVerifyCode | `act.api.goldcoingame.phone_verify_code` | `PhoneVerifyCodeReq.java` | `PhoneVerifyCodeRsp.java` | `?` |
| ReceiveLottoAward | `act.api.goldcoingame.receive_lotto_award` | `ReceiveLottoAwardReq.java` | `ReceiveLottoAwardRsp.java` | `?` |
| ReportNormalQuit | `act.api.goldcoingame.report_normal_quit` | `ReportNormalQuitReq.java` | `ReportNormalQuitRsp.java` | `?` |
| ReportUserLockStatus | `act.api.goldcoingame.report_user_lock_status` | `ReportUserLockStatusReq.java` | `ReportUserLockStatusRsp.java` | `?` |
| ReportUserLogin | `act.api.goldcoingame.report_user_login` | `ReportUserLoginReq.java` | `ReportUserLoginRsp.java` | `?` |
| ResetPhoneNumber | `act.api.goldcoingame.reset_phone_number` | `ResetPhoneNumberReq.java` | `ResetPhoneNumberRsp.java` | `?` |
| StartDoubleProcess | `act.api.goldcoingame.start_double_process` | `StartDoubleProcessReq.java` | `StartDoubleProcessRsp.java` | `?` |
| TestAwardLotto | `act.api.goldcoingame.test_award_lotto` | `TestAwardLottoReq.java` | `TestAwardLottoRsp.java` | `?` |
| TestAwardTreasure | `act.api.goldcoingame.test_award_treasure` | `TestAwardTreasureReq.java` | `TestAwardTreasureRsp.java` | `?` |
| TestDelDailyCoins | `act.api.goldcoingame.test_del_daily_coins` | `TestDelDailyCoinsReq.java` | `TestDelDailyCoinsRsp.java` | `?` |
| TestNewUserPush | `act.api.goldcoingame.test_new_user_push` | `TestNewUserPushReq.java` | `TestNewUserPushRsp.java` | `?` |
| TreasureCode | `act.api.goldcoingame.treasure_code` | `TreasureCodeReq.java` | `TreasureCodeRsp.java` | `?` |
| TreasureItem | `act.api.goldcoingame.treasure_item` | `TreasureItemReq.java` | `TreasureItemRsp.java` | `?` |
| TreasureItemRecord | `act.api.goldcoingame.treasure_item_record` | `TreasureItemRecordReq.java` | `TreasureItemRecordRsp.java` | `?` |
| TreasureUserCode | `act.api.goldcoingame.treasure_user_code` | `TreasureUserCodeReq.java` | `TreasureUserCodeRsp.java` | `?` |
| TreasureWinner | `act.api.goldcoingame.treasure_winner` | `TreasureWinnerReq.java` | `TreasureWinnerRsp.java` | `?` |
| TryGetGuestAward | `act.api.goldcoingame.try_get_guest_award` | `TryGetGuestAwardReq.java` | `TryGetGuestAwardRsp.java` | `?` |
| TryGetSystemAward | `act.api.goldcoingame.try_get_system_award` | `TryGetSystemAwardReq.java` | `TryGetSystemAwardRsp.java` | `?` |
| UpdateActivityConfig | `act.api.goldcoingame.update_activity_config` | `UpdateActivityConfigReq.java` | `UpdateActivityConfigRsp.java` | `?` |
| UpdateDoubleProcessStatus | `act.api.goldcoingame.update_double_process_status` | `UpdateDoubleProcessStatusReq.java` | `UpdateDoubleProcessStatusRsp.java` | `?` |
| UpdateMallInfoConfig | `act.api.goldcoingame.update_mall_info_config` | `UpdateMallInfoConfigReq.java` | `UpdateMallInfoConfigRsp.java` | `?` |
| UpdateTreasureConfig | `act.api.goldcoingame.update_treasure_config` | `UpdateTreasureConfigReq.java` | `UpdateTreasureConfigRsp.java` | `?` |

- `AddActivityConfigReq` — `base` (1, BaseReq), `activity` (2, ActivityConfig)
- `AddActivityConfigRsp` — `base` (1, BaseRsp)
- `AddActivityJoinNumReq` — `base` (1, BaseReq), `item_id` (2, int32)
- `AddActivityJoinNumRsp` — `base` (1, BaseRsp), `join_num` (2, int64)
- `AddAwardUserReq` — `base` (1, BaseReq), `name` (2, string), `phone_number` (3, string), `state` (4, string), `pay_tm` (5, string), `operator` (6, string)
- `AddAwardUserRsp` — `base` (1, BaseRsp)
- `AddLottoNumberReq` — `base` (1, BaseReq), `activity_id` (2, int64), `nums` (3, int32[])
- `AddLottoNumberRsp` — `base` (1, BaseRsp)
- `AddLudoBarrageReq` — `sign` (1, string), `barrage` (2, LudoBarrage[])
- `AddLudoBarrageRsp` — `base` (1, BaseRsp)
- `AddMallInfoConfigReq` — `base` (1, BaseReq), `goods` (2, MallInfoConfig)
- `AddMallInfoConfigRsp` — `base` (1, BaseRsp)
- `AddMoreCoinReq` — `base` (1, BaseReq), `coin_type` (2, MoreCoinType)
- `AddMoreCoinRsp` — `base` (1, BaseRsp), `coins` (2, int32), `balance` (3, int32)
- `AddOfflineCoinsReq` — `base` (1, BaseReq)
- `AddOfflineCoinsRsp` — `base` (1, BaseRsp)
- `AddRedeemCodeReq` — `base` (1, BaseReq), `redeemcode_remain_key` (2, string), `redeem_code` (3, string[])
- `AddRedeemCodeRsp` — `base` (1, BaseRsp), `add_count` (2, int32)
- `AddTaskRecordReq` — `base` (1, BaseReq), `task` (2, TaskRecord)
- `AddTaskRecordRsp` — `base` (1, BaseRsp)
- `AddTreasureConfigReq` — `base` (1, BaseReq), `goods` (2, TreasureConfig)
- `AddTreasureConfigRsp` — `base` (1, BaseRsp)
- `AddTreasureTicketReq` — `base` (1, BaseReq), `uid` (2, int64), `count` (3, int32)
- `AddTreasureTicketRsp` — `base` (1, BaseRsp)
- `AwardWinnerInfoReq` — `base` (1, BaseReq), `treasure_id` (2, int32), `name` (3, string), `phone_number` (4, string), `zip_code` (5, int64), `address` (6, string), `operator` (7, string)
- `AwardWinnerInfoRsp` — `base` (1, BaseRsp)
- `BatchGetUserCoinInfoReq` — `base` (1, BaseReq), `uids` (2, int64[])
- `BatchGetUserCoinInfoRsp` — `base` (1, BaseRsp)
- `BatchGetUserCoinInfoV2Req` — `base` (1, BaseReq), `uids` (2, int64[]), `game_id` (3, string), `sign` (4, string)
- `BatchGetUserCoinInfoRsp` — `base` (1, BaseRsp)
- `CheckSimplePhoneVeifyCodeReq` — `base` (1, BaseReq), `country_code` (2, string), `phone_number` (3, string), `code` (4, string)
- `CheckSimplePhoneVeifyCodeRsp` — `base` (1, BaseRsp)
- `CheckUserAccountReq` — `uid` (1, int64)
- `CheckUserAccountRsp` — `result` (1, Result), `exist` (2, bool)
- `ClickPopupMallReq` — `base` (1, BaseReq), `item_id` (2, int32)
- `ClickPopupMallRsp` — `base` (1, BaseRsp)
- `DecrUserCoinReq` — `uid` (1, int64), `amount` (2, int64), `game_id` (3, string), `item_id` (4, string), `seq_id` (5, string), `type` (6, int32), `sign` (7, string)
- `DecrUserCoinRsp` — `base` (1, BaseRsp), `balance` (2, int64)
- `DelActivityConfigReq` — `base` (1, BaseReq), `item_id` (2, int32)
- `DelActivityConfigRsp` — `base` (1, BaseRsp)
- `ExchangeItemReq` — `base` (1, BaseReq), `item_id` (2, int32), `type` (3, ItemType), `num` (4, int32)
- `ExchangeItemRsp` — `base` (1, BaseRsp), `item` (2, MallItem)
- `GetActivityReq` — `base` (1, BaseReq), `app_entry` (2, string)
- `GetActivityRsp` — `base` (1, BaseRsp), `activity` (2, ActivityInfo[])
- `GetActivityConfigReq` — `base` (1, BaseReq), `item_id` (2, int32)
- `GetActivityConfigRsp` — `base` (1, BaseRsp), `activity` (2, ActivityConfig)
- `GetActivityConfigByIDReq` — `act_id` (1, string)
- `GetActivityConfigByIDRsp` — `base` (1, BaseRsp), `info` (2, ActInfo)
- `GetAwardUserRsp` — `base` (1, BaseRsp), `name` (2, string), `phone_number` (3, string), `pay_tm` (4, string), `is_edit` (20, bool), `operator` (21, string)
- `GetBeanBubbleMallReq` — `base` (1, BaseReq)
- `GetBeanBubbleMallRsp` — `base` (1, BaseRsp), `is_popup` (2, bool), `pic_url` (3, string), `tip_txt` (4, string), `game_id` (5, string[]), `popup_number` (6, int32)
- `GetCoinConfigReq` — `base` (1, BaseReq)
- `GetCoinConfigRsp` — `base` (1, BaseRsp), `login_award_coins` (2, int32), `system_award_coins` (3, int32)
- `GetDoubleProcessStatusReq` — `base` (1, BaseReq), `version` (2, GoldCoinDoubleVersion)
- `GetDoubleProcessStatusRsp` — `base` (1, BaseRsp), `status` (2, DoubleProssStatus)
- `GetExchangeRecordReq` — `base` (1, BaseReq), `uid` (2, int64), `begin_time` (3, string), `end_time` (4, string)
- `GetExchangeRecordRsp` — `base` (1, BaseRsp), `exchange_records` (2, ExchangeRecord[])
- `GetGlobalExchangeLogsReq` — `base` (1, BaseReq), `limit` (2, int32), `offset` (3, int32), `is_ludo_challenge_open` (4, bool)
- `GetGlobalExchangeLogsRsp` — `base` (1, BaseRsp), `logs` (2, ExchangeLog[])
- `GetGoldCoinGradeConfigRes` — `config` (1, GoldCoinGradeConfig[])
- `GetGoldCoinWithdrawReq` — `base` (1, BaseReq)
- `GetGoldCoinWithdrawRes` — `base` (1, BaseRsp), `show` (2, bool)
- `GetGoldCoinWorthReq` — `base` (1, BaseReq)
- `GetGoldCoinWorthRes` — `result` (1, Result), `show` (2, bool), `exchange` (3, GoldCoinExchangeWorth)
- `GetLottoActivityInfoReq` — `base` (1, BaseReq), `activity_id` (2, int64)
- `GetLottoActivityInfoRsp` — `base` (1, BaseRsp), `activity_id` (2, int64), `current_time` (3, int64), `expire_time` (4, int64), `nums` (5, int32[]), `last_nums` (6, int32[]), `award_config` (7, AwardConfig), `max_award_uinfo` (8, UserInfo)
- `GetLottoBarrageReq` — `base` (1, BaseReq)
- `GetLottoBarrageRsp` — `base` (1, BaseRsp), `barrage` (2, string[])
- `GetLottoConfigReq` — `base` (1, BaseReq)
- `GetLottoConfigRsp` — `base` (1, BaseRsp), `ticket_coins` (2, int32), `max_times` (3, int32), `free_times` (4, int32), `is_show` (5, bool)
- `GetLottoEnterCardInfoReq` — `base` (1, BaseReq)
- `GetLottoEnterCardInfoRsp` — `base` (1, BaseRsp), `activity_id` (2, int64), `is_involve` (3, bool), `expire_time` (4, int64), `current_time` (5, int64), `max_award` (6, LottoAward)
- `GetLottoNumbersReq` — `base` (1, BaseReq), `activity_id` (2, int64)
- `GetLottoNumbersRsp` — `base` (1, BaseRsp), `remain_times` (2, int32), `result` (3, LottoResult[]), `items` (4, LottoResult[])
- `GetLottoUserRecordReq` — `base` (1, BaseReq), `limit` (3, int32), `server_context` (10, string)
- `GetLottoUserRecordRsp` — `base` (1, BaseRsp), `hasmore` (2, bool), `user_record` (3, UserRecordInfo[]), `server_context` (10, string)
- `GetMallInfoReq` — `base` (1, BaseReq), `limit` (2, int32), `offset` (3, int32), `is_ludo_challenge_open` (4, bool)
- `GetMallInfoRsp` — `base` (1, BaseRsp), `items` (2, MallItem[]), `has_left` (3, bool), `phone_number` (4, string)
- `GetMallInfoConfigReq` — `base` (1, BaseReq), `item_id` (2, int32)
- `GetMallInfoConfigRsp` — `base` (1, BaseRsp), `goods` (2, MallInfoConfig)
- `GetMineCoinInfoReq` — `base` (1, BaseReq), `init_user` (2, bool)
- `GetMineCoinInfoRsp` — `base` (1, BaseRsp), `info` (2, UserCoinInfo), `is_init` (8, bool), `is_login_today` (9, bool)
- `GetMineCoinLogsReq` — `base` (1, BaseReq), `offset` (2, int32), `limit` (3, int32), `server_context` (10, string)
- `GetMineCoinLogsRsp` — `base` (1, BaseRsp), `hasmore` (2, bool), `logs` (3, UserCoinLog[]), `server_context` (10, string)
- `GetMoreCoinReq` — `base` (1, BaseReq)
- `GetMoreCoinRsp` — `base` (1, BaseRsp), `login_get` (2, bool), `login_get_coin` (3, int64), `play_game` (4, bool), `play_game_coin` (5, int64), `play_goldgame` (6, bool), `play_game_count` (7, int64), `play_game_max_count` (8, int64), `play_game_coins_need_get` (9, int64)
- `GetNewMallReq` — `base` (1, BaseReq)
- `GetNewMallRes` — `base` (1, BaseRsp), `show` (2, bool)
- `GetNewTagReq` — `base` (1, BaseReq)
- `GetNewTagRsp` — `base` (1, BaseRsp), `have_new` (2, bool), `version` (3, int64), `item_ids` (4, int32[])
- `GetPhoneVerifyCodeReq` — `base` (1, BaseReq), `country_code` (2, string), `phone_number` (3, string)
- `GetPhoneVerifyCodeRsp` — `base` (1, BaseRsp), `bind_phone_number` (2, string)
- `GetPlayGameCoinBubbleReq` — `base` (1, BaseReq)
- `GetPlayGameCoinBubbleRsp` — `base` (1, BaseRsp), `bubble` (2, string), `treasure_times` (3, int64)
- `GetPlayGameListReq` — `base` (1, BaseReq), `game_type` (2, int64)
- `GetPlayGameListRsp` — `base` (1, BaseRsp), `game_items` (2, GameItem[])
- `GetPopupMallReq` — `base` (1, BaseReq)
- `GetPopupMallRsp` — `base` (1, BaseRsp), `is_popup` (2, bool), `item_id` (3, int32), `type` (4, ItemType), `item_name` (5, string), `pic_url` (6, string), `popup_number` (7, int32)
- `GetRechargePhoneRecordReq` — `base` (1, BaseReq), `uid` (2, int64), `begin_time` (3, string), `end_time` (4, string)
- `GetRechargePhoneRecordRsp` — `base` (1, BaseRsp), `recharge_records` (2, RechargeRecord[])
- `GetRedeemCodeInfoReq` — `base` (1, BaseReq), `redeem_code` (2, string)
- `GetRedeemCodeInfoRsp` — `base` (1, BaseRsp), `item` (2, MallItem)
- `GetSimilarBalanceUsersReq` — `base` (1, BaseReq), `balance_lower` (2, int64), `balance_upper` (3, int64), `random_when_empty` (4, bool), `limit` (5, int64)
- `GetSimilarBalanceUsersRsp` — `base` (1, BaseRsp)
- `GetSimplePhoneVerifyCodeReq` — `base` (1, BaseReq), `country_code` (2, string), `phone_number` (3, string)
- `GetSimplePhoneVerifyCodeRsp` — `base` (1, BaseRsp)
- `GetTaskRecordsReq` — `base` (1, BaseReq), `page` (2, Page)
- `GetTaskRecordsRsp` — `base` (1, BaseRsp), `page` (2, Page), `task_record` (3, TaskRecord[])
- `GetTreasureConfigReq` — `base` (1, BaseReq), `item_id` (2, int32)
- `GetTreasureConfigRsp` — `base` (1, BaseRsp), `goods` (2, TreasureConfig)
- `GetTreasureIdInfoReq` — `base` (1, BaseReq), `treasure_id` (2, int32)
- `GetTreasureIdInfoRsp` — `base` (1, BaseRsp), `item` (2, TreasureItem)
- `GetTreasureInfoReq` — `base` (1, BaseReq), `limit` (2, int32), `offset` (3, int32)
- `GetTreasureInfoRsp` — `base` (1, BaseRsp), `items` (2, TreasureItem[]), `has_left` (3, bool), `winner_treasure_ids` (4, int32[]), `tickets` (5, int32)
- `GetUpdateTipReq` — `base` (1, BaseReq), `version` (2, string)
- `GetUpdateTipRsp` — `base` (1, BaseRsp), `show_tip` (2, bool)
- `GetUserCoinInfoReq` — `base` (1, BaseReq), `uid` (2, int64), `f178576app` (3, string)
- `GetUserCoinInfoRsp` — `base` (1, BaseRsp), `info` (2, CoinInfo)
- `GetUserResultCoinInfoReq` — `base` (1, BaseReq), `roomid` (2, string), `is_quit` (3, bool), `game_id` (4, string)
- `GetUserResultCoinInfoRsp` — `base` (1, BaseRsp), `ret` (2, GameResult), `inc_coins` (3, int64), `balance` (4, int64), `state` (5, GameResultState), `award` (6, SystemAwardInfo), `login_award` (7, int64), `is_first_coingame` (8, bool)
- `HasFirstGoldReq` — `base` (1, BaseReq)
- `HasFirstGoldRsp` — `base` (1, BaseRsp), `has` (2, bool)
- `IncrUserCoinReq` — `uid` (1, int64), `amount` (2, int64), `game_id` (3, string), `item_id` (4, string), `seq_id` (5, string), `type` (6, int32), `sign` (7, string)
- `IncrUserCoinRsp` — `base` (1, BaseRsp), `balance` (2, int64)
- `IssueGoldCoinReq` — `base` (1, BaseReq), `uid` (2, int64), `goldcoin_num` (3, int64)
- `IssueGoldCoinRsp` — `base` (1, BaseRsp)
- `IssueUpdateCoinReq` — `uid` (1, int64), `balance` (2, int64)
- `IssueUpdateCoinRsp` — `base` (1, BaseRsp)
- `ListActivityConfigReq` — `base` (1, BaseReq), `page` (2, Page), `activity` (3, ActivityConfig)
- `ListActivityConfigRsp` — `base` (1, BaseRsp), `activity` (2, ActivityConfig[]), `page` (3, Page)
- `ListMallInfoConfigReq` — `base` (1, BaseReq), `page` (2, Page)
- `ListMallInfoConfigRsp` — `base` (1, BaseRsp), `page` (2, Page), `goods` (3, MallInfoConfig[])
- `ListTreasureConfigReq` — `base` (1, BaseReq), `page` (2, Page)
- `ListTreasureConfigRsp` — `base` (1, BaseRsp), `page` (2, Page), `goods` (3, TreasureConfig[])
- `MallBatchSendIMMsgReq` — `base` (1, BaseReq), `results` (2, UserRechargeResult[])
- `MallBatchSendIMMsgRsp` — `base` (1, BaseRsp), `results` (2, UserRechargeResult[])
- `PhoneVerifyCodeReq` — `base` (1, BaseReq), `country_code` (2, string), `phone_number` (3, string), `code` (4, string)
- `PhoneVerifyCodeRsp` — `base` (1, BaseRsp), `bind_phone_number` (2, string)
- `ReceiveLottoAwardReq` — `base` (1, BaseReq), `activity_id` (2, int64)
- `ReceiveLottoAwardRsp` — `base` (1, BaseRsp)
- `ReportNormalQuitReq` — `base` (1, BaseReq), `roomid` (2, string)
- `ReportNormalQuitRsp` — `base` (2, BaseRsp)
- `ReportUserLockStatusReq` — `base` (1, BaseReq), `is_lock` (2, bool)
- `ReportUserLockStatusRsp` — `base` (1, BaseRsp)
- `ReportUserLoginReq` — `base` (1, BaseReq), `is_not_award` (2, bool)
- `ReportUserLoginRsp` — `base` (1, BaseRsp), `login_code` (2, ReportLoginCode), `coins` (3, int32), `balance` (4, int64), `has_played_coingame` (5, bool), `login_award_coins` (8, int32), `system_award_coins` (9, int32), `guest_register_coins` (10, int32), `guest_strategy` (11, GuestStrategy), `need_hago_show_offline` (12, bool), `offline_coins` (13, int32)
- `ResetPhoneNumberReq` — `base` (1, BaseReq), `uid` (2, int64), `phone_number` (3, string)
- `ResetPhoneNumberRsp` — `base` (1, BaseRsp)
- `StartDoubleProcessReq` — `base` (1, BaseReq), `uids` (2, int64[]), `version` (3, GoldCoinDoubleVersion)
- `StartDoubleProcessRsp` — `base` (1, BaseRsp), `round_uids` (3, int64[])
- `TestAwardLottoReq` — `base` (1, BaseReq), `uid` (2, int64), `match_count` (3, int32)
- `TestAwardLottoRsp` — `base` (1, BaseRsp)
- `TestAwardTreasureReq` — `base` (1, BaseReq), `uid` (2, int64)
- `TestAwardTreasureRsp` — `base` (1, BaseRsp)
- `TestDelDailyCoinsReq` — `base` (1, BaseReq)
- `TestDelDailyCoinsRsp` — `base` (1, BaseRsp)
- `TestNewUserPushReq` — `base` (1, BaseReq), `uid` (2, int64)
- `TestNewUserPushRsp` — `base` (1, BaseRsp)
- `TreasureCodeReq` — `base` (1, BaseReq), `item_id` (2, int32), `treasure_id` (3, int32)
- `TreasureCodeRsp` — `base` (1, BaseRsp), `treasure_codes` (2, TreasureCodeInfo[])
- `TreasureItemReq` — `base` (1, BaseReq), `item_id` (2, int32), `treasure_id` (3, int32), `num` (4, int32)
- `TreasureItemRsp` — `base` (1, BaseRsp), `has_frist_time` (2, bool)
- `TreasureItemRecordReq` — `base` (1, BaseReq), `item_id` (2, int32), `offset` (3, int32), `limit` (4, int32)
- `TreasureItemRecordRsp` — `base` (1, BaseRsp), `records` (2, TreasureRecord[]), `has_left` (3, bool)
- `TreasureUserCodeReq` — `base` (1, BaseReq), `item_id` (2, int32), `treasure_id` (3, int32), `offset` (4, int32), `limit` (5, int32)
- `TreasureUserCodeRsp` — `base` (1, BaseRsp), `treasure_codes` (2, TreasureCodeInfo[]), `has_left` (3, bool)
- `TreasureWinnerReq` — `base` (1, BaseReq), `item_id` (2, int32), `treasure_id` (3, int32)
- `TreasureWinnerRsp` — `base` (1, BaseRsp), `item_id` (2, int32), `treasure_id` (3, int32), `type` (4, ItemType), `name` (5, string), `pic_url` (6, string), `treasure_code` (7, string), `uid` (8, int64), `nick` (9, string), `avatar` (10, string), `is_winnerinfo` (11, int64)
- `TryGetGuestAwardReq` — `base` (1, BaseReq)
- `TryGetGuestAwardRsp` — `base` (1, BaseRsp), `guest_register_coins` (2, int32), `guest_strategy` (3, GuestStrategy), `balance` (4, int64)
- `TryGetSystemAwardReq` — `base` (1, BaseReq)
- `TryGetSystemAwardRsp` — `base` (1, BaseRsp), `award` (2, SystemAwardInfo)
- `UpdateActivityConfigReq` — `base` (1, BaseReq), `activity` (2, ActivityConfig)
- `UpdateActivityConfigRsp` — `base` (1, BaseRsp)
- `UpdateDoubleProcessStatusReq` — `base` (1, BaseReq), `type` (2, GameType), `sequence` (3, int64), `round` (4, int32), `step` (5, int32), `state` (6, DoubleProcessState), `is_double` (7, bool), `ratio` (8, int32), `version` (9, GoldCoinDoubleVersion)
- `UpdateDoubleProcessStatusRsp` — `base` (1, BaseRsp), `op_code` (2, UpdateCode), `op_msg` (3, string), `current_status` (4, DoubleProssStatus)
- `UpdateMallInfoConfigReq` — `base` (1, BaseReq), `goods` (2, MallInfoConfig)
- `UpdateMallInfoConfigRsp` — `base` (1, BaseRsp)
- `UpdateTreasureConfigReq` — `base` (1, BaseReq), `goods` (2, TreasureConfig)
- `UpdateTreasureConfigRsp` — `base` (1, BaseRsp)

### `net.ihago.act.api.lowactive` — NewUserPath

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetFacebookInfo | `act.api.lowactive.get_facebook_info` | `GetFacebookInfoReq.java` | `GetFacebookInfoRsp.java` | `?` |
| GetFloatLayer | `act.api.lowactive.get_float_layer` | `GetFloatLayerReq.java` | `GetFloatLayerRsp.java` | `?` |
| GetSocialPlayGames | `act.api.lowactive.get_social_play_games` | `GetSocialPlayGamesReq.java` | `GetSocialPlayGamesRsp.java` | `?` |
| GetUserTags | `act.api.lowactive.get_user_tags` | `GetUserTagsReq.java` | `GetUserTagsRsp.java` | `?` |
| ReplyMessage | `act.api.lowactive.reply_message` | `ReplyMessageReq.java` | — | `?` |
| ReportAtInfo | `act.api.lowactive.report_at_info` | `ReportAtInfoReq.java` | `ReportAtInfoRsp.java` | `?` |
| ReportCloseEvent | `act.api.lowactive.report_close_event` | `ReportCloseEventReq.java` | `ReportCloseEventRsp.java` | `?` |
| ReportCloseLayer | `act.api.lowactive.report_close_layer` | `ReportCloseLayerReq.java` | `ReportCloseLayerRsp.java` | `?` |
| ReportLogin | `act.api.lowactive.report_login` | `ReportLoginReq.java` | `ReportLoginRsp.java` | `?` |
| ReturnIMPage | `act.api.lowactive.return_im_page` | — | — | `?` |
| ToolsResetLayer | `act.api.lowactive.tools_reset_layer` | `ToolsResetLayerReq.java` | `ToolsResetLayerRsp.java` | `?` |
| ToolsSendIM | `act.api.lowactive.tools_send_im` | `ToolsSendIMReq.java` | `ToolsSendIMRsp.java` | `?` |

- `GetFacebookInfoRsp` — `result` (1, Result), `games` (2, FriendGameInfo[])
- `GetFloatLayerRsp` — `result` (1, Result), `group` (2, UserGroup), `game` (3, GameInfo), `group_0` (4, Group0)
- `GetSocialPlayGamesReq` — `uid_a` (1, int64), `uid_b` (2, int64), `game_id` (3, string)
- `GetSocialPlayGamesRsp` — `result` (1, Result), `games` (2, GameInfo[])
- `GetUserTagsReq` — `tag_reqs` (1, TagReq[])
- `GetUserTagsRsp` — `result` (1, Result), `user_tags` (2, UserTag[])
- `ReplyMessageReq` — `ai_uid` (1, int64)
- `ReportAtInfoReq` — `touid` (1, int64), `cid` (2, string)
- `ReportAtInfoRsp` — `result` (1, Result)
- `ReportCloseEventReq` — `uid` (1, int64), `strategy` (2, EStrategy), `game_id` (3, string)
- `ReportCloseEventRsp` — `result` (1, Result)
- `ReportCloseLayerReq` — `group` (1, UserGroup)
- `ReportCloseLayerRsp` — `result` (1, Result)
- `ReportLoginRsp` — `result` (1, Result), `strategy` (2, EStrategy), `game` (3, Game), `voice_room` (4, VoiceRoom), `social` (5, Social)
- `ToolsResetLayerRsp` — `result` (1, Result)
- `ToolsSendIMReq` — `group` (1, UserGroup)
- `ToolsSendIMRsp` — `result` (1, Result)

### `net.ihago.act.api.luckygift` — AppLuckyGift

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetPeriodPoolInfo | `act.api.luckygift.get_period_pool_info` | `GetPeriodPoolInfoReq.java` | `GetPeriodPoolInfoRes.java` | `?` |
| GetPropLevels | `act.api.luckygift.get_prop_levels` | `GetPropLevelsReq.java` | `GetPropLevelsRes.java` | `?` |

- `GetPeriodPoolInfoReq` — `prop_id` (1, int32)
- `GetPeriodPoolInfoRes` — `result` (1, Result), `icon_url` (2, string), `amount` (3, int64), `is_level_gift` (4, bool), `user_level` (5, int32)
- `GetPropLevelsRes` — `result` (1, Result), `prop_levels` (10, PropLevel[])

### `net.ihago.act.api.returnusers` — ReturnUsersServices

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetAward | `act.api.returnusers.get_award` | `GetAwardReq.java` | `GetAwardRsp.java` | `?` |
| ReportLogin | `act.api.returnusers.report_login` | `ReportLoginReq.java` | `ReportLoginRsp.java` | `?` |

- `GetAwardRsp` — `result` (1, Result), `balance` (2, int64)
- `ReportLoginReq` — `is_red` (1, bool), `games` (2, string[])
- `ReportLoginRsp` — `result` (1, Result), `action` (2, ActionType), `info` (3, ActionInfo)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
