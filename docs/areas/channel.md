# Area `channel`

[← index](INDEX.md)

**1082** classes under `sources/net/ihago/channel` · **16** services · **335** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.channel.srv.amongus` | Amongus | 4 |
| `net.ihago.channel.srv.callact` | Callact | 40 |
| `net.ihago.channel.srv.carousel` | Carousel | 14 |
| `net.ihago.channel.srv.csearch` | Csearch | 3 |
| `net.ihago.channel.srv.edge` | Edge | 31 |
| `net.ihago.channel.srv.follow` | Follow | 4 |
| `net.ihago.channel.srv.friendbcst` | Friendbcst | 2 |
| `net.ihago.channel.srv.innerpk` | Innerpk | 6 |
| `net.ihago.channel.srv.mgr` | Channel | 162 |
| `net.ihago.channel.srv.paidshow` | Paidshow | 9 |
| `net.ihago.channel.srv.robot` | Robot | 4 |
| `net.ihago.channel.srv.roompk` | Roompk | 17 |
| `net.ihago.channel.srv.secretcall` | Secretcall | 6 |
| `net.ihago.channel.srv.share` | Share | 5 |
| `net.ihago.channel.srv.teamBattle` | Team | 18 |
| `net.ihago.channel.srv.themeroom` | Themeroom | 10 |

## Routes and messages

### `net.ihago.channel.srv.amongus` — Amongus

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CreateMyChannel | `channel.srv.amongus.create_my_channel` | `CreateMyChannelReq.java` | `CreateMyChannelRes.java` | `?` |
| GetTeamUpAutoEnterChannel | `channel.srv.amongus.get_team_up_auto_enter_channel` | `GetTeamUpAutoEnterChannelReq.java` | `GetTeamUpAutoEnterChannelRes.java` | `?` |
| ReportEvent | `channel.srv.amongus.report_event` | `ReportEventReq.java` | `ReportEventRes.java` | `?` |
| ReportSeatStatus | `channel.srv.amongus.report_seat_status` | `ReportSeatStatusReq.java` | `ReportSeatStatusRes.java` | `?` |

- `CreateMyChannelReq` — `sequence` (2, int64), `entry_point` (11, int32)
- `CreateMyChannelRes` — `result` (1, Result), `sequence` (2, int64), `cinfo` (11, CInfo), `plugin_info` (12, PluginInfo)
- `GetTeamUpAutoEnterChannelReq` — `gid` (11, string), `ignore_filter` (12, bool), `not_join_apply` (13, bool)
- `GetTeamUpAutoEnterChannelRes` — `result` (1, Result), `cid` (11, string)
- `ReportEventReq` — `gid` (11, string), `event_type` (12, int32), `cid` (13, string), `seat` (14, int64)
- `ReportEventRes` — `result` (1, Result)
- `ReportSeatStatusReq` — `sequence` (2, int64), `cid` (11, string), `report_type` (12, SeatReportType), `f178644ts` (13, int64), `seat` (14, int64), `gid` (15, string), `last_stage_ts` (16, int64), `session_id` (17, string)
- `ReportSeatStatusRes` — `result` (1, Result), `sequence` (2, int64)

### `net.ihago.channel.srv.callact` — Callact

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AuditPass | `channel.srv.callact.audit_pass` | `AuditPassReq.java` | `AuditPassRes.java` | `?` |
| BatchGetActInfo | `channel.srv.callact.batch_get_act_info` | `BatchGetActInfoReq.java` | `BatchGetActInfoRes.java` | `?` |
| BatchGetBookUsers | `channel.srv.callact.batch_get_book_users` | `BatchGetBookUsersReq.java` | `BatchGetBookUsersRes.java` | `?` |
| BatchGetLatestCreate | `channel.srv.callact.batch_get_latest_create` | `BatchGetLatestCreateReq.java` | `BatchGetLatestCreateRes.java` | `?` |
| BatchGetRoomCurrentAct | `channel.srv.callact.batch_get_room_current_act` | `BatchGetRoomCurrentActReq.java` | `BatchGetRoomCurrentActRes.java` | `?` |
| BatchGetRoomLatestActs | `channel.srv.callact.batch_get_room_latest_acts` | `BatchGetRoomLatestActsReq.java` | `BatchGetRoomLatestActsRes.java` | `?` |
| Book | `channel.srv.callact.book` | `BookReq.java` | `BookRes.java` | `?` |
| BookCancel | `channel.srv.callact.book_cancel` | `BookCancelReq.java` | `BookCancelRes.java` | `?` |
| Cancel | `channel.srv.callact.cancel` | `CancelReq.java` | `CancelRes.java` | `?` |
| CheckHomePageTabVisible | `channel.srv.callact.check_home_page_tab_visible` | `CheckHomePageTabVisibleReq.java` | `CheckHomePageTabVisibleRes.java` | `?` |
| Create | `channel.srv.callact.create` | `CreateReq.java` | `CreateRes.java` | `?` |
| Delete | `channel.srv.callact.delete` | `DeleteReq.java` | `DeleteRes.java` | `?` |
| Feedback | `channel.srv.callact.feedback` | `FeedbackReq.java` | `FeedbackRes.java` | `?` |
| Get | `channel.srv.callact.get` | `GetReq.java` | `GetRes.java` | `?` |
| GetActsByPid | `channel.srv.callact.get_acts_by_pid` | `GetActsByPidReq.java` | `GetActsByPidRes.java` | `?` |
| GetAwardConfig | `channel.srv.callact.get_award_config` | `GetAwardConfigReq.java` | `GetAwardConfigRes.java` | `?` |
| GetAwardRank | `channel.srv.callact.get_award_rank` | `GetAwardRankReq.java` | `GetAwardRankRes.java` | `?` |
| GetBookOngoingInfo | `channel.srv.callact.get_book_ongoing_info` | `GetBookOngoingInfoReq.java` | `GetBookOngoingInfoRes.java` | `?` |
| GetBookUsers | `channel.srv.callact.get_book_users` | `GetBookUsersReq.java` | `GetBookUsersRes.java` | `?` |
| GetBrief | `channel.srv.callact.get_brief` | `GetBriefReq.java` | `GetBriefRes.java` | `?` |
| GetConfig | `channel.srv.callact.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetFeedbackInfo | `channel.srv.callact.get_feedback_info` | `GetFeedbackInfoReq.java` | `GetFeedbackInfoRes.java` | `?` |
| GetForExternal | `channel.srv.callact.get_for_external` | `GetForExternalReq.java` | `GetForExternalRes.java` | `?` |
| GetHomePageTabRecommend | `channel.srv.callact.get_home_page_tab_recommend` | `GetHomePageTabRecommendReq.java` | `GetHomePageTabRecommendRes.java` | `?` |
| GetInteractiveInfo | `channel.srv.callact.get_interactive_info` | `GetInteractiveInfoReq.java` | `GetInteractiveInfoRes.java` | `?` |
| GetMyActs | `channel.srv.callact.get_my_acts` | `GetMyActsReq.java` | `GetMyActsRes.java` | `?` |
| GetMyBookActs | `channel.srv.callact.get_my_book_acts` | `GetMyBookActsReq.java` | `GetMyBookActsRes.java` | `?` |
| GetMyCreateActs | `channel.srv.callact.get_my_create_acts` | `GetMyCreateActsReq.java` | `GetMyCreateActsRes.java` | `?` |
| GetPermit | `channel.srv.callact.get_permit` | `GetPermitReq.java` | `GetPermitRes.java` | `?` |
| GetRecommendList | `channel.srv.callact.get_recommend_list` | `GetRecommendListReq.java` | `GetRecommendListRes.java` | `?` |
| GetRecommendTabs | `channel.srv.callact.get_recommend_tabs` | `GetRecommendTabsReq.java` | `GetRecommendTabsRes.java` | `?` |
| GetRoomActs | `channel.srv.callact.get_room_acts` | `GetRoomActsReq.java` | `GetRoomActsRes.java` | `?` |
| GetRoomActsByTs | `channel.srv.callact.get_room_acts_by_ts` | `GetRoomActsByTsReq.java` | `GetRoomActsByTsRes.java` | `?` |
| GetRoomCurrentAct | `channel.srv.callact.get_room_current_act` | `GetRoomCurrentActReq.java` | `GetRoomCurrentActRes.java` | `?` |
| GetRoomStatus | `channel.srv.callact.get_room_status` | `GetRoomStatusReq.java` | `GetRoomStatusRes.java` | `?` |
| GetWinAwards | `channel.srv.callact.get_win_awards` | `GetWinAwardsReq.java` | `GetWinAwardsRes.java` | `?` |
| Modify | `channel.srv.callact.modify` | `ModifyReq.java` | `ModifyRes.java` | `?` |
| ReceiveAward | `channel.srv.callact.receive_award` | `ReceiveAwardReq.java` | `ReceiveAwardRes.java` | `?` |
| SetBriefSwitch | `channel.srv.callact.set_brief_switch` | `SetBriefSwitchReq.java` | `SetBriefSwitchRes.java` | `?` |
| TidyBookInfo | `channel.srv.callact.tidy_book_info` | `TidyBookInfoReq.java` | `TidyBookInfoRes.java` | `?` |

- `AuditPassReq` — `act_ids` (1, string[])
- `AuditPassRes` — `result` (1, Result)
- `BatchGetActInfoReq` — `act_ids` (1, string[]), `only_act_info` (2, bool)
- `BatchGetActInfoRes` — `result` (1, Result), `act_details` (10, ActDetail[])
- `BatchGetBookUsersReq` — `act_ids` (1, string[]), `limit` (2, int64), `ret_act_status` (3, bool), `ret_no_user_info` (4, bool)
- `BatchGetBookUsersRes` — `result` (1, Result), `batch_book_users` (10, BatchBookUsers[])
- `BatchGetLatestCreateReq` — `cids` (1, string[])
- `BatchGetLatestCreateRes` — `result` (1, Result), `act_infos` (10, ActInfo[])
- `BatchGetRoomCurrentActReq` — `cids` (1, string[]), `recent_start` (2, int64)
- `BatchGetRoomCurrentActRes` — `result` (1, Result), `act_infos` (10, ActInfo[])
- `BatchGetRoomLatestActsReq` — `cids` (1, string[]), `recent_start` (2, int64), `ret_user_booked` (3, bool), `theme_id` (4, string)
- `BatchGetRoomLatestActsRes` — `result` (1, Result), `room_acts` (10, RoomAct[])
- `BookReq` — `act_id` (1, string)
- `BookRes` — `result` (1, Result)
- `BookCancelReq` — `act_id` (1, string)
- `BookCancelRes` — `result` (1, Result)
- `CancelReq` — `act_id` (1, string)
- `CancelRes` — `result` (1, Result)
- `CheckHomePageTabVisibleRes` — `result` (1, Result), `is_visible` (10, bool)
- `CreateReq` — `cid` (1, string), `name` (2, string), `desc` (3, string), `cover` (4, string), `start_at` (5, int64), `end_at` (6, int64), `is_allow_guest` (7, bool), `theme_id` (8, string), `award_config` (9, AwardConfig[])
- `CreateRes` — `result` (1, Result), `act_info` (10, ActInfo), `award_error_reason` (11, string)
- `DeleteReq` — `act_id` (1, string)
- `DeleteRes` — `result` (1, Result)
- `FeedbackReq` — `act_id` (1, string), `info` (2, FeedbackInfo)
- `FeedbackRes` — `result` (1, Result)
- `GetReq` — `act_id` (1, string), `ret_uid_booked` (2, bool), `ret_channel_role` (3, bool), `ret_cinfo` (4, bool), `ret_theme_name` (5, bool)
- `GetRes` — `result` (1, Result), `act_info` (10, ActInfo), `is_uid_booked` (11, bool), `channel_role` (12, int32), `cinfo` (13, CInfo), `theme_name` (14, string), `official_label` (15, string)
- `GetActsByPidReq` — `page` (1, Page), `pid` (2, string), `flag` (3, int32)
- `GetActsByPidRes` — `result` (1, Result), `page` (2, Page), `act_details` (10, ActDetail[])
- `GetAwardConfigRes` — `result` (1, Result), `gifts` (10, AwardGift[]), `count_limit` (11, int64), `diamond_limit` (12, int64)
- `GetAwardRankReq` — `page` (1, Page), `act_id` (2, string), `rank_type` (3, int32)
- `GetAwardRankRes` — `result` (1, Result), `page` (2, Page), `winners` (10, AwardWinner[]), `self` (11, AwardWinner)
- `GetBookOngoingInfoRes` — `result` (1, Result), `count` (10, int64)
- `GetBookUsersReq` — `page` (1, Page), `act_id` (2, string), `book_flag` (3, int32)
- `GetBookUsersRes` — `result` (1, Result), `page` (2, Page), `book_users` (10, UserInfo[]), `book_times` (11, int64[])
- `GetBriefReq` — `act_id` (1, string)
- `GetBriefRes` — `result` (1, Result), `act_info` (10, ActInfo), `theme_name` (11, string), `interactive_info` (12, InteractiveInfo), `official_label` (13, string)
- `GetConfigRes` — `result` (1, Result), `daily_limit_cnt` (11, int64), `create_expire_time` (12, int64), `act_last_min` (13, int64), `act_last_max` (14, int64), `notify_before_start` (15, int64), `act_less_start` (16, int64), `theme_infos` (17, ThemeInfo[]), `modify_limit_time` (18, int64), `desc_length_min` (19, int64), `desc_length_max` (20, int64), `act_more_start` (21, int64), `act_last_max_hours` (22, int64), `is_resident_entrance` (23, bool), `disable_brief_notify` (24, bool), `official_label` (25, string), `award_cancel_limit_minutes` (26, int64)
- `GetFeedbackInfoReq` — `act_id` (1, string), `source` (2, int32)
- `GetFeedbackInfoRes` — `result` (1, Result), `act_info` (10, ActInfo), `theme_name` (11, string), `apprise_info` (12, AppraiseInfo[]), `flag` (13, int32), `feedback_info` (14, FeedbackInfo), `official_label` (15, string)
- `GetForExternalReq` — `act_id` (1, string)
- `GetForExternalRes` — `result` (1, Result), `act_info` (10, ActInfo), `cinfo` (11, CInfo), `theme_name` (12, string), `official_label` (13, string)
- `GetHomePageTabRecommendReq` — `page` (1, Page), `tab_id` (2, int64)
- `GetHomePageTabRecommendRes` — `result` (1, Result), `page` (2, Page), `items` (10, HomePageTabRecommendItem[])
- `GetInteractiveInfoReq` — `act_id` (1, string)
- `GetInteractiveInfoRes` — `result` (1, Result), `interactive_info` (10, InteractiveInfo)
- `GetMyActsRes` — `result` (1, Result), `act_details` (10, ActDetail[])
- `GetMyBookActsReq` — `page` (1, Page)
- `GetMyBookActsRes` — `result` (1, Result), `page` (2, Page), `act_details` (10, ActDetail[])
- `GetMyCreateActsReq` — `page` (1, Page)
- `GetMyCreateActsRes` — `result` (1, Result), `page` (2, Page), `act_details` (10, ActDetail[])
- `GetPermitReq` — `source` (1, int32), `cid` (2, string)
- `GetPermitRes` — `result` (1, Result), `show_entry` (10, bool), `can_create` (11, bool), `cid` (12, string), `can_set_award` (13, bool)
- `GetRecommendListReq` — `page` (1, Page), `tab_id` (2, string), `flag` (3, int32)
- `GetRecommendListRes` — `result` (1, Result), `page` (2, Page), `act_details` (10, ActDetail[])
- `GetRecommendTabsReq` — `type` (1, int32)
- `GetRecommendTabsRes` — `result` (1, Result), `tabs` (10, RecommendTab[])
- `GetRoomActsReq` — `page` (1, Page), `cid` (2, string), `status` (3, int32[]), `ret_channel_role` (4, bool)
- `GetRoomActsRes` — `result` (1, Result), `page` (2, Page), `act_details` (10, ActDetail[]), `channel_role` (11, int32)
- `GetRoomActsByTsReq` — `cid` (1, string), `f178650ts` (2, int64)
- `GetRoomActsByTsRes` — `result` (1, Result), `act_infos` (10, ActInfo[])
- `GetRoomCurrentActReq` — `cid` (1, string)
- `GetRoomCurrentActRes` — `result` (1, Result), `act_info` (10, ActInfo)
- `GetRoomStatusReq` — `cids` (1, string[])
- `GetRoomStatusRes` — `result` (1, Result)
- `GetWinAwardsReq` — `page` (1, Page)
- `GetWinAwardsRes` — `result` (1, Result), `page` (2, Page), `awards` (10, WinAward[])
- `ModifyReq` — `act_info` (1, ActInfo), `set_fields` (2, ActInfo)
- `ModifyRes` — `result` (1, Result), `act_info` (10, ActInfo)
- `ReceiveAwardReq` — `act_id` (1, string)
- `ReceiveAwardRes` — `result` (1, Result)
- `SetBriefSwitchReq` — `disable_brief_notify` (1, bool)
- `SetBriefSwitchRes` — `result` (1, Result)
- `TidyBookInfoRes` — `result` (1, Result)

### `net.ihago.channel.srv.carousel` — Carousel

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddAnchor | `channel.srv.carousel.add_anchor` | `AddAnchorReq.java` | `AddAnchorRes.java` | `?` |
| CloseShow | `channel.srv.carousel.close_show` | `CloseShowReq.java` | `CloseShowRes.java` | `?` |
| DelAnchor | `channel.srv.carousel.del_anchor` | `DelAnchorReq.java` | `DelAnchorRes.java` | `?` |
| GetAnchorQueue | `channel.srv.carousel.get_anchor_queue` | `GetAnchorQueueReq.java` | `GetAnchorQueueRes.java` | `?` |
| GetAnchorWaitCount | `channel.srv.carousel.get_anchor_wait_count` | `GetAnchorWaitCountReq.java` | `GetAnchorWaitCountRes.java` | `?` |
| GetAnchors | `channel.srv.carousel.get_anchors` | `GetAnchorsReq.java` | `GetAnchorsRes.java` | `?` |
| GetRole | `channel.srv.carousel.get_role` | `GetRoleReq.java` | `GetRoleRes.java` | `?` |
| GetSchedule | `channel.srv.carousel.get_schedule` | `GetScheduleReq.java` | `GetScheduleRes.java` | `?` |
| JoinAnchorQueue | `channel.srv.carousel.join_anchor_queue` | `JoinAnchorQueueReq.java` | `JoinAnchorQueueRes.java` | `?` |
| KickOffAnchorQueue | `channel.srv.carousel.kick_off_anchor_queue` | `KickOffAnchorQueueReq.java` | `KickOffAnchorQueueRes.java` | `?` |
| LeaveAnchorQueue | `channel.srv.carousel.leave_anchor_queue` | `LeaveAnchorQueueReq.java` | `LeaveAnchorQueueRes.java` | `?` |
| SortAnchorQueue | `channel.srv.carousel.sort_anchor_queue` | `SortAnchorQueueReq.java` | `SortAnchorQueueRes.java` | `?` |
| StartShow | `channel.srv.carousel.start_show` | `StartShowReq.java` | `StartShowRes.java` | `?` |
| UpdateSchedule | `channel.srv.carousel.update_schedule` | `UpdateScheduleReq.java` | `UpdateScheduleRes.java` | `?` |

- `AddAnchorReq` — `cid` (1, string), `uid` (2, int64), `uids` (3, int64[])
- `AddAnchorRes` — `result` (1, Result)
- `CloseShowReq` — `cid` (1, string)
- `CloseShowRes` — `result` (1, Result)
- `DelAnchorReq` — `cid` (1, string), `uids` (2, int64[])
- `DelAnchorRes` — `result` (1, Result)
- `GetAnchorQueueReq` — `cid` (1, string)
- `GetAnchorQueueRes` — `result` (1, Result), `version` (10, string), `show_anchor` (11, UserInfo), `wait_anchors` (12, UserInfo[])
- `GetAnchorWaitCountReq` — `cid` (1, string)
- `GetAnchorWaitCountRes` — `result` (1, Result), `count` (10, int64)
- `GetAnchorsReq` — `cid` (1, string), `page` (2, Page)
- `GetAnchorsRes` — `result` (1, Result), `page` (2, Page), `anchors` (10, UserInfo[])
- `GetRoleReq` — `cid` (1, string), `uid` (2, int64)
- `GetRoleRes` — `result` (1, Result), `is_anchor` (10, bool)
- `GetScheduleReq` — `page` (1, Page), `region` (2, string), `country` (3, string), `cid` (4, string), `uid` (5, int64), `start_begin` (6, int64), `start_end` (7, int64), `operation_area` (8, string)
- `GetScheduleRes` — `result` (1, Result), `page` (2, Page), `detail_schedule` (10, DetailScheduleItem[])
- `JoinAnchorQueueReq` — `cid` (1, string), `is_auto_show` (2, bool)
- `JoinAnchorQueueRes` — `result` (1, Result)
- `KickOffAnchorQueueReq` — `cid` (1, string), `uid` (2, int64)
- `KickOffAnchorQueueRes` — `result` (1, Result)
- `LeaveAnchorQueueReq` — `cid` (1, string)
- `LeaveAnchorQueueRes` — `result` (1, Result)
- `SortAnchorQueueReq` — `cid` (1, string), `version` (2, string), `uids` (3, int64[])
- `SortAnchorQueueRes` — `result` (1, Result)
- `StartShowReq` — `cid` (1, string)
- `StartShowRes` — `result` (1, Result)
- `UpdateScheduleReq` — `region` (1, string), `country` (2, string), `schedule` (3, ScheduleItem[]), `client_schedule` (4, ClientScheduleItem[]), `operation_area` (5, string)
- `UpdateScheduleRes` — `result` (1, Result)

### `net.ihago.channel.srv.csearch` — Csearch

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetConfig | `channel.srv.csearch.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| SearchChannel | `channel.srv.csearch.search_channel` | `SearchChannelReq.java` | `SearchChannelRes.java` | `?` |
| SearchWord | `channel.srv.csearch.search_word` | `SearchWordReq.java` | `SearchWordRes.java` | `?` |

- `GetConfigRes` — `result` (1, Result), `search_box_text` (10, string), `system_word` (11, string[]), `user_word` (12, string[]), `tags` (13, Tag[])
- `SearchChannelReq` — `keyword` (1, string), `page` (2, Page), `longitude` (3, double), `latitude` (4, double), `filter_type` (5, int32)
- `SearchChannelRes` — `result` (1, Result), `page` (10, Page), `channels` (11, ChannelResult[]), `ext_info` (13, ExtInfo)
- `SearchWordReq` — `keyword` (1, string), `page` (2, Page)
- `SearchWordRes` — `result` (1, Result), `page` (10, Page), `system_word` (11, string[]), `user_word` (12, string[])

### `net.ihago.channel.srv.edge` — Edge

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddChannelMsg | `channel.srv.edge.add_channel_msg` | `AddChannelMsgReq.java` | `AddChannelMsgRes.java` | `?` |
| BatchGetUserLabel | `channel.srv.edge.batch_get_user_label` | `BatchGetUserLabelReq.java` | `BatchGetUserLabelRes.java` | `?` |
| CheckChannelMsg | `channel.srv.edge.check_channel_msg` | `CheckChannelMsgReq.java` | `CheckChannelMsgRes.java` | `?` |
| CheckGamblingPermit | `channel.srv.edge.check_gambling_permit` | `CheckGamblingPermitReq.java` | `CheckGamblingPermitRes.java` | `?` |
| CheckGamblingPermitByCID | `channel.srv.edge.check_gambling_permit_by_cid` | `CheckGamblingPermitByCIDReq.java` | `CheckGamblingPermitByCIDRes.java` | `?` |
| CheckGamblingPermitForLoad | `channel.srv.edge.check_gambling_permit_for_load` | `CheckGamblingPermitForLoadReq.java` | `CheckGamblingPermitForLoadRes.java` | `?` |
| GetAutoSayHiTemplate | `channel.srv.edge.get_auto_say_hi_template` | `GetAutoSayHiTemplateReq.java` | `GetAutoSayHiTemplateRes.java` | `?` |
| GetBackgroundChannel | `channel.srv.edge.get_background_channel` | `GetBackgroundChannelReq.java` | `GetBackgroundChannelRes.java` | `?` |
| GetConfig | `channel.srv.edge.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetEdgeBallConfig | `channel.srv.edge.get_edge_ball_config` | `GetEdgeBallConfigReq.java` | `GetEdgeBallConfigRes.java` | `?` |
| GetFollowBubble | `channel.srv.edge.get_follow_bubble` | `GetFollowBubbleReq.java` | `GetFollowBubbleRes.java` | `?` |
| GetHomePage | `channel.srv.edge.get_home_page` | `GetHomePageReq.java` | `GetHomePageRes.java` | `?` |
| GetInviteLinkValid | `channel.srv.edge.get_invite_link_valid` | `GetInviteLinkValidReq.java` | `GetInviteLinkValidRes.java` | `?` |
| GetOperator | `channel.srv.edge.get_operator` | `GetOperatorReq.java` | `GetOperatorRes.java` | `?` |
| GetPartyInfos | `channel.srv.edge.get_party_infos` | `GetPartyInfosReq.java` | `GetPartyInfosRes.java` | `?` |
| GetRecentRecUser | `channel.srv.edge.get_recent_rec_user` | `GetRecentRecUserReq.java` | `GetRecentRecUserRes.java` | `?` |
| GetScreenCaptureLimit | `channel.srv.edge.get_screen_capture_limit` | `GetScreenCaptureLimitReq.java` | `GetScreenCaptureLimitRes.java` | `?` |
| GetStartUpNotice | `channel.srv.edge.get_start_up_notice` | `GetStartUpNoticeReq.java` | `GetStartUpNoticeRes.java` | `?` |
| IsEdgeBallUser | `channel.srv.edge.is_edge_ball_user` | `IsEdgeBallUserReq.java` | `IsEdgeBallUserRes.java` | `?` |
| IsOperator | `channel.srv.edge.is_operator` | `IsOperatorReq.java` | `IsOperatorRes.java` | `?` |
| Notice | `channel.srv.edge.notice` | `NoticeReq.java` | `NoticeRes.java` | `?` |
| PartyCancelToFront | `channel.srv.edge.party_cancel_to_front` | `PartyCancelToFrontReq.java` | `PartyCancelToFrontRes.java` | `?` |
| PartyToFront | `channel.srv.edge.party_to_front` | `PartyToFrontReq.java` | `PartyToFrontRes.java` | `?` |
| PlayWithChannelList | `channel.srv.edge.play_with_channel_list` | `PlayWithChannelListReq.java` | `PlayWithChannelListRes.java` | `?` |
| PullNoticeChannelList | `channel.srv.edge.pull_notice_channel_list` | `PullNoticeChannelListReq.java` | `PullNoticeChannelListRes.java` | `?` |
| SayHi | `channel.srv.edge.say_hi` | `SayHiReq.java` | `SayHiRes.java` | `?` |
| SetAutoSayHiTemplate | `channel.srv.edge.set_auto_say_hi_template` | `SetAutoSayHiTemplateReq.java` | `SetAutoSayHiTemplateRes.java` | `?` |
| SetScreenCaptureLimit | `channel.srv.edge.set_screen_capture_limit` | `SetScreenCaptureLimitReq.java` | `SetScreenCaptureLimitRes.java` | `?` |
| TeamUpMicQueueJoin | `channel.srv.edge.team_up_mic_queue_join` | `TeamUpMicQueueJoinReq.java` | `TeamUpMicQueueJoinRes.java` | `?` |
| TeamUpMicQueueLeave | `channel.srv.edge.team_up_mic_queue_leave` | `TeamUpMicQueueLeaveReq.java` | `TeamUpMicQueueLeaveRes.java` | `?` |
| TidyData | `channel.srv.edge.tidy_data` | `TidyDataReq.java` | `TidyDataRes.java` | `?` |

- `AddChannelMsgReq` — `uid` (1, int64), `cid` (2, string), `msgs` (3, ChannelMsg[])
- `AddChannelMsgRes` — `result` (1, Result)
- `BatchGetUserLabelReq` — `uids` (11, int64[])
- `BatchGetUserLabelRes` — `result` (1, Result), `user_labels` (11, UserLabel[])
- `CheckChannelMsgReq` — `uid` (1, int64), `cid` (2, string), `msgs` (3, ChannelMsg[])
- `CheckChannelMsgRes` — `result` (1, Result), `is_valid` (10, bool[])
- `CheckGamblingPermitReq` — `uids` (1, int64[]), `return_vip_level` (2, bool)
- `CheckGamblingPermitRes` — `result` (1, Result)
- `CheckGamblingPermitByCIDReq` — `cid` (1, string)
- `CheckGamblingPermitByCIDRes` — `result` (1, Result), `permit` (10, bool)
- `CheckGamblingPermitForLoadReq` — `return_kick_off_reason` (1, bool)
- `CheckGamblingPermitForLoadRes` — `result` (1, Result), `load_plugin_confirm_msg` (11, string), `vip_level` (13, int64)
- `GetAutoSayHiTemplateRes` — `result` (1, Result), `templates` (11, SayHiTemplate[])
- `GetBackgroundChannelReq` — `bg_id` (1, int32)
- `GetBackgroundChannelRes` — `result` (1, Result), `cinfos` (10, CInfo[])
- `GetConfigRes` — `result` (1, Result), `new_friend_authority` (11, bool), `cafe_shop_authority` (12, bool), `act_authority` (13, bool)
- `GetEdgeBallConfigRes` — `result` (1, Result)
- `GetFollowBubbleRes` — `result` (1, Result), `uid` (11, int64), `text` (12, string)
- `GetHomePageReq` — `tab_type` (11, int32)
- `GetHomePageRes` — `result` (1, Result), `today_actives` (11, TodayActive[])
- `GetInviteLinkValidReq` — `invite_uid` (1, int64)
- `GetInviteLinkValidRes` — `result` (1, Result), `valid` (2, bool)
- `GetOperatorReq` — `cids` (1, string[])
- `GetOperatorRes` — `result` (1, Result)
- `GetPartyInfosReq` — `cid` (1, string), `page` (2, Page), `ret_empty` (3, bool)
- `GetPartyInfosRes` — `result` (1, Result), `page` (2, Page), `party_background` (10, Background), `infos` (11, PartyInfo[]), `party_count_limit` (12, bool)
- `GetRecentRecUserReq` — `page` (1, Page), `cid` (10, string)
- `GetRecentRecUserRes` — `result` (1, Result), `page` (10, Page), `users` (11, RecentUser[])
- `GetScreenCaptureLimitReq` — `uids` (1, int64[])
- `GetScreenCaptureLimitRes` — `result` (1, Result), `is_screen_capture_whitelist` (11, bool)
- `GetStartUpNoticeRes` — `result` (1, Result), `avatars` (11, string[]), `nicks` (12, string[]), `total_notice` (13, int64)
- `IsEdgeBallUserRes` — `result` (1, Result), `yes` (10, bool), `user_type` (11, int64), `owner_uids` (12, int64[])
- `IsOperatorRes` — `result` (1, Result)
- `NoticeReq` — `uid` (11, int64)
- `NoticeRes` — `result` (1, Result)
- `PartyCancelToFrontReq` — `cid` (1, string)
- `PartyCancelToFrontRes` — `result` (1, Result)
- `PartyToFrontReq` — `cid` (1, string)
- `PartyToFrontRes` — `result` (1, Result)
- `PlayWithChannelListReq` — `page` (1, Page)
- `PlayWithChannelListRes` — `result` (1, Result), `page` (2, Page), `cids` (10, string[])
- `PullNoticeChannelListReq` — `uids` (11, int64[]), `limit` (12, int32), `need_friends` (13, bool), `pull_not_onshow` (15, bool), `ab_val` (16, string), `source` (17, int32), `is_close_abtest` (18, bool)
- `PullNoticeChannelListRes` — `res` (1, Result), `uids` (11, int64[]), `list` (12, NoticeChannelInfo[]), `token` (13, string), `page_size` (14, int64)
- `SayHiReq` — `tab_type` (11, int32), `dates` (12, string[]), `sexes` (13, int32[]), `operations` (14, int32[]), `sayhi_content` (15, string)
- `SayHiRes` — `result` (1, Result), `success` (11, int64)
- `SetAutoSayHiTemplateReq` — `templates` (11, SayHiTemplate[])
- `SetAutoSayHiTemplateRes` — `result` (1, Result)
- `SetScreenCaptureLimitReq` — `is_forbidden` (1, bool)
- `SetScreenCaptureLimitRes` — `result` (1, Result)
- `TeamUpMicQueueJoinReq` — `cid` (1, string)
- `TeamUpMicQueueJoinRes` — `result` (1, Result)
- `TeamUpMicQueueLeaveReq` — `cid` (1, string)
- `TeamUpMicQueueLeaveRes` — `result` (1, Result)
- `TidyDataRes` — `result` (1, Result)

### `net.ihago.channel.srv.follow` — Follow

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Follow | `channel.srv.follow.follow` | `FollowReq.java` | `FollowRes.java` | `?` |
| GetFollowList | `channel.srv.follow.get_follow_list` | `GetFollowListReq.java` | `GetFollowListRes.java` | `?` |
| IsFollow | `channel.srv.follow.is_follow` | `IsFollowReq.java` | `IsFollowRes.java` | `?` |
| UnFollow | `channel.srv.follow.un_follow` | `UnFollowReq.java` | `UnFollowRes.java` | `?` |

- `FollowReq` — `cid` (11, string), `path` (12, int32)
- `FollowRes` — `result` (1, Result)
- `GetFollowListReq` — `page` (2, Page), `uid` (11, int64), `cursor` (12, int64), `with_cinfo` (13, bool), `selector` (14, CInfo)
- `GetFollowListRes` — `result` (1, Result), `page` (2, Page), `channels` (11, ChannelFollowInfo[]), `total` (12, int64), `cursor` (13, int64)
- `IsFollowReq` — `cids` (11, string[])
- `IsFollowRes` — `result` (1, Result), `results` (11, FollowResult[])
- `UnFollowReq` — `cid` (11, string)
- `UnFollowRes` — `result` (1, Result)

### `net.ihago.channel.srv.friendbcst` — Friendbcst

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetNewPublishCount | `channel.srv.friendbcst.get_new_publish_count` | `GetNewPublishCountReq.java` | `GetNewPublishCountRes.java` | `?` |
| GetPublishedList | `channel.srv.friendbcst.get_published_list` | `GetPublishedListReq.java` | `GetPublishedListRes.java` | `?` |

- `GetNewPublishCountReq` — `snap` (1, int64)
- `GetNewPublishCountRes` — `result` (1, Result), `count` (10, int64)
- `GetPublishedListReq` — `page` (1, Page)
- `GetPublishedListRes` — `result` (1, Result), `page` (2, Page), `items` (10, PublishedItem[])

### `net.ihago.channel.srv.innerpk` — Innerpk

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ExitPk | `channel.srv.innerpk.exit_pk` | `ExitPkReq.java` | `ExitPkRes.java` | `?` |
| GetConfig | `channel.srv.innerpk.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetEntry | `channel.srv.innerpk.get_entry` | `GetEntryReq.java` | `GetEntryRes.java` | `?` |
| GetStatus | `channel.srv.innerpk.get_status` | `GetStatusReq.java` | `GetStatusRes.java` | `?` |
| Join | `channel.srv.innerpk.join` | `JoinReq.java` | `JoinRes.java` | `?` |
| StartPk | `channel.srv.innerpk.start_pk` | `StartPkReq.java` | `StartPkRes.java` | `?` |

- `ExitPkRes` — `result` (1, Result)
- `GetConfigRes` — `result` (1, Result), `punish_texts` (10, PunishText[])
- `GetEntryReq` — `cid` (1, string)
- `GetEntryRes` — `result` (1, Result), `show` (10, bool)
- `GetStatusRes` — `result` (1, Result), `status` (10, Status)
- `JoinReq` — `pk_id` (1, string), `team_flag` (2, int32)
- `JoinRes` — `result` (1, Result)
- `StartPkReq` — `punish_id` (1, string), `custom_punish_text` (2, string), `pk_seconds` (3, int64), `play_again` (4, bool)
- `StartPkRes` — `result` (1, Result)

### `net.ihago.channel.srv.mgr` — Channel

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AcceptFamilyCreateTogetherInvite | `channel.srv.mgr.accept_family_create_together_invite` | `AcceptFamilyCreateTogetherInviteReq.java` | `AcceptFamilyCreateTogetherInviteRes.java` | `?` |
| AcceptFreeSitdownApply | `channel.srv.mgr.accept_free_sitdown_apply` | `AcceptFreeSitdownApplyReq.java` | `AcceptFreeSitdownApplyRes.java` | `?` |
| AcceptJoinMic | `channel.srv.mgr.accept_join_mic` | `AcceptJoinMicReq.java` | `AcceptJoinMicRes.java` | `?` |
| AcceptMemberInviteGuest | `channel.srv.mgr.accept_member_invite_guest` | `AcceptMemberInviteGuestReq.java` | `AcceptMemberInviteGuestRes.java` | `?` |
| AcceptRole | `channel.srv.mgr.accept_role` | `AcceptRoleReq.java` | `AcceptRoleRes.java` | `?` |
| AcceptSitdown | `channel.srv.mgr.accept_sitdown` | `AcceptSitdownReq.java` | `AcceptSitdownRes.java` | `?` |
| AcceptSitdownApply | `channel.srv.mgr.accept_sitdown_apply` | `AcceptSitdownApplyReq.java` | `AcceptSitdownApplyRes.java` | `?` |
| AckNotice | `channel.srv.mgr.ack_notice` | `AckNoticeReq.java` | `AckNoticeRes.java` | `?` |
| AddDiyPushPrivileges | `channel.srv.mgr.add_diy_push_privileges` | `AddDiyPushPrivilegesReq.java` | `AddDiyPushPrivilegesRes.java` | `?` |
| AddJoinMicQueue | `channel.srv.mgr.add_join_mic_queue` | `AddJoinMicQueueReq.java` | `AddJoinMicQueueRes.java` | `?` |
| AddUserBackground | `channel.srv.mgr.add_user_background` | `AddUserBackgroundReq.java` | `AddUserBackgroundRes.java` | `?` |
| Banned | `channel.srv.mgr.banned` | `BannedReq.java` | `BannedRes.java` | `?` |
| BatchGetUserStatus | `channel.srv.mgr.batch_get_user_status` | `BatchGetUserStatusReq.java` | `BatchGetUserStatusRes.java` | `?` |
| BatchSetRole | `channel.srv.mgr.batch_set_role` | `BatchSetRoleReq.java` | `BatchSetRoleRes.java` | `?` |
| CanDIYPush | `channel.srv.mgr.can_diy_push` | `CanDIYPushReq.java` | `CanDIYPushRes.java` | `?` |
| CancelFamilyCreateTogetherInvite | `channel.srv.mgr.cancel_family_create_together_invite` | `CancelFamilyCreateTogetherInviteReq.java` | `CancelFamilyCreateTogetherInviteRes.java` | `?` |
| CancelSitdownApply | `channel.srv.mgr.cancel_sitdown_apply` | `CancelSitdownApplyReq.java` | `CancelSitdownApplyRes.java` | `?` |
| ChangeChannelOwner | `channel.srv.mgr.change_channel_owner` | `ChangeChannelOwnerReq.java` | `ChangeChannelOwnerRes.java` | `?` |
| ChangeJoinMicType | `channel.srv.mgr.change_join_mic_type` | `ChangeJoinMicTypeReq.java` | `ChangeJoinMicTypeRes.java` | `?` |
| ChangeSeat | `channel.srv.mgr.change_seat` | `ChangeSeatReq.java` | `ChangeSeatRes.java` | `?` |
| CheckChannelBlackWhiteList | `channel.srv.mgr.check_channel_black_white_list` | `CheckChannelBlackWhiteListReq.java` | `CheckChannelBlackWhiteListRes.java` | `?` |
| ClearNotice | `channel.srv.mgr.clear_notice` | `ClearNoticeReq.java` | `ClearNoticeRes.java` | `?` |
| CloseJoinMic | `channel.srv.mgr.close_join_mic` | — | — | `?` |
| CloseRoom | `channel.srv.mgr.close_room` | `CloseRoomReq.java` | `CloseRoomRes.java` | `?` |
| Create | `channel.srv.mgr.create` | `CreateReq.java` | `CreateRes.java` | `?` |
| CreateRoomByShowInfo | `channel.srv.mgr.create_room_by_show_info` | `CreateRoomByShowInfoReq.java` | `CreateRoomByShowInfoRes.java` | `?` |
| DeleteCover | `channel.srv.mgr.delete_cover` | `DeleteCoverReq.java` | `DeleteCoverRes.java` | `?` |
| Disband | `channel.srv.mgr.disband` | `DisbandReq.java` | `DisbandRes.java` | `?` |
| DoNotDisturb | `channel.srv.mgr.do_not_disturb` | `DoNotDisturbReq.java` | `DoNotDisturbRes.java` | `?` |
| Enter | `channel.srv.mgr.enter` | `EnterReq.java` | `EnterRes.java` | `?` |
| FamilyCreateTogether | `channel.srv.mgr.family_create_together` | `FamilyCreateTogetherReq.java` | `FamilyCreateTogetherRes.java` | `?` |
| FixZombie | `channel.srv.mgr.fix_zombie` | `FixZombieReq.java` | `FixZombieRes.java` | `?` |
| FreeSitdownApply | `channel.srv.mgr.free_sitdown_apply` | `FreeSitdownApplyReq.java` | `FreeSitdownApplyRes.java` | `?` |
| FreezeSeat | `channel.srv.mgr.freeze_seat` | `FreezeSeatReq.java` | `FreezeSeatRes.java` | `?` |
| GetBackgroundInfo | `channel.srv.mgr.get_background_info` | `GetBackgroundInfoReq.java` | `GetBackgroundInfoRes.java` | `?` |
| GetBackgroundList | `channel.srv.mgr.get_background_list` | `GetBackgroundListReq.java` | `GetBackgroundListRes.java` | `?` |
| GetBannedStatus | `channel.srv.mgr.get_banned_status` | `GetBannedStatusReq.java` | `GetBannedStatusRes.java` | `?` |
| GetBgMusicPlayUID | `channel.srv.mgr.get_bg_music_play_uid` | `GetBgMusicPlayUIDReq.java` | `GetBgMusicPlayUIDRes.java` | `?` |
| GetBulletinPushInfo | `channel.srv.mgr.get_bulletin_push_info` | `GetBulletinPushInfoReq.java` | `GetBulletinPushInfoRes.java` | `?` |
| GetCInfo | `channel.srv.mgr.get_c_info` | `GetCInfoReq.java` | `GetCInfoRes.java` | `?` |
| GetCInfoDynamic | `channel.srv.mgr.get_c_info_dynamic` | `GetCInfoDynamicReq.java` | `GetCInfoDynamicRes.java` | `?` |
| GetCInfoList | `channel.srv.mgr.get_c_info_list` | `GetCInfoListReq.java` | `GetCInfoListRes.java` | `?` |
| GetChannelBlackList | `channel.srv.mgr.get_channel_black_list` | `GetChannelBlackListReq.java` | `GetChannelBlackListRes.java` | `?` |
| GetChannelLimitInfo | `channel.srv.mgr.get_channel_limit_info` | `GetChannelLimitInfoReq.java` | `GetChannelLimitInfoRsp.java` | `?` |
| GetChannelOnlineCounts | `channel.srv.mgr.get_channel_online_counts` | `GetChannelOnlineCountsReq.java` | `GetChannelOnlineCountsRes.java` | `?` |
| GetChannelPlugins | `channel.srv.mgr.get_channel_plugins` | `GetChannelPluginsReq.java` | `GetChannelPluginsRes.java` | `?` |
| GetChannelRoomShowUID | `channel.srv.mgr.get_channel_room_show_uid` | `GetChannelRoomShowUIDReq.java` | `GetChannelRoomShowUIDRes.java` | `?` |
| GetChannelSeats | `channel.srv.mgr.get_channel_seats` | `GetChannelSeatsReq.java` | `GetChannelSeatsRes.java` | `?` |
| GetChannelShowRoom | `channel.srv.mgr.get_channel_show_room` | `GetChannelShowRoomReq.java` | `GetChannelShowRoomRes.java` | `?` |
| GetChannelTemplate | `channel.srv.mgr.get_channel_template` | `GetChannelTemplateReq.java` | `GetChannelTemplateRes.java` | `?` |
| GetChannelWhiteList | `channel.srv.mgr.get_channel_white_list` | `GetChannelWhiteListReq.java` | `GetChannelWhiteListRes.java` | `?` |
| GetCinfoByVCID | `channel.srv.mgr.get_cinfo_by_vcid` | `GetCinfoByVCIDReq.java` | `GetCinfoByVCIDRes.java` | `?` |
| GetConfig | `channel.srv.mgr.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetCreateFamilyPermit | `channel.srv.mgr.get_create_family_permit` | `GetCreateFamilyPermitReq.java` | `GetCreateFamilyPermitRes.java` | `?` |
| GetCurrentChannels | `channel.srv.mgr.get_current_channels` | `GetCurrentChannelsReq.java` | `GetCurrentChannelsRes.java` | `?` |
| GetCurrentRoomInfo | `channel.srv.mgr.get_current_room_info` | `GetCurrentRoomInfoReq.java` | `GetCurrentRoomInfoRes.java` | `?` |
| GetEnableFansCInfo | `channel.srv.mgr.get_enable_fans_c_info` | `GetEnableFansCInfoReq.java` | `GetEnableFansCInfoRes.java` | `?` |
| GetEndPage | `channel.srv.mgr.get_end_page` | `GetEndPageReq.java` | `GetEndPageRes.java` | `?` |
| GetEnterToken | `channel.srv.mgr.get_enter_token` | `GetEnterTokenReq.java` | `GetEnterTokenRes.java` | `?` |
| GetFakeOnlineNum | `channel.srv.mgr.get_fake_online_num` | `GetFakeOnlineNumReq.java` | `GetFakeOnlineNumRes.java` | `?` |
| GetFamilyCondition | `channel.srv.mgr.get_family_condition` | `GetFamilyConditionReq.java` | `GetFamilyConditionRes.java` | `?` |
| GetFamilyConfig | `channel.srv.mgr.get_family_config` | `GetFamilyConfigReq.java` | `GetFamilyConfigRes.java` | `?` |
| GetFamilyCreateTogetherInfo | `channel.srv.mgr.get_family_create_together_info` | `GetFamilyCreateTogetherInfoReq.java` | `GetFamilyCreateTogetherInfoRes.java` | `?` |
| GetFamilyModifyLimit | `channel.srv.mgr.get_family_modify_limit` | `GetFamilyModifyLimitReq.java` | `GetFamilyModifyLimitRes.java` | `?` |
| GetFamilyRoomList | `channel.srv.mgr.get_family_room_list` | `GetFamilyRoomListReq.java` | `GetFamilyRoomListRes.java` | `?` |
| GetFamilyThemes | `channel.srv.mgr.get_family_themes` | `GetFamilyThemesReq.java` | `GetFamilyThemesRes.java` | `?` |
| GetFastReplyList | `channel.srv.mgr.get_fast_reply_list` | `GetFastReplyReq.java` | `GetFastReplyRes.java` | `?` |
| GetGameConfig | `channel.srv.mgr.get_game_config` | `GetGameConfigReq.java` | `GetGameConfigRes.java` | `?` |
| GetHistoryChannel | `channel.srv.mgr.get_history_channel` | `GetHistoryChannelReq.java` | `GetHistoryChannelRes.java` | `?` |
| GetInviteID | `channel.srv.mgr.get_invite_id` | `GetInviteIDReq.java` | `GetInviteIDRes.java` | `?` |
| GetJoinApplyStatus | `channel.srv.mgr.get_join_apply_status` | `GetJoinApplyStatusReq.java` | `GetJoinApplyStatusRes.java` | `?` |
| GetJoinMicConfig | `channel.srv.mgr.get_join_mic_config` | `GetJoinMicConfigReq.java` | `GetJoinMicConfigRes.java` | `?` |
| GetJoinMicQueue | `channel.srv.mgr.get_join_mic_queue` | `GetJoinMicQueueReq.java` | `GetJoinMicQueueRes.java` | `?` |
| GetJoinMicStatus | `channel.srv.mgr.get_join_mic_status` | `GetJoinMicStatusReq.java` | `GetJoinMicStatusRes.java` | `?` |
| GetMediaToken | `channel.srv.mgr.get_media_token` | `GetMediaTokenReq.java` | `GetMediaTokenRes.java` | `?` |
| GetMemberConfig | `channel.srv.mgr.get_member_config` | `GetMemberConfigReq.java` | `GetMemberConfigRes.java` | `?` |
| GetMemberList | `channel.srv.mgr.get_member_list` | `GetMemberListReq.java` | `GetMemberListRes.java` | `?` |
| GetMemberListV2 | `channel.srv.mgr.get_member_list_v2` | `GetMemberListV2Req.java` | `GetMemberListV2Res.java` | `?` |
| GetMemberWelcomeText | `channel.srv.mgr.get_member_welcome_text` | `GetMemberWelcomeTextReq.java` | `GetMemberWelcomeTextRes.java` | `?` |
| GetMembers | `channel.srv.mgr.get_members` | `GetMembersReq.java` | `GetMembersRes.java` | `?` |
| GetMoveMemberChannel | `channel.srv.mgr.get_move_member_channel` | `GetMoveMemberChannelReq.java` | `GetMoveMemberChannelRes.java` | `?` |
| GetMsgUnread | `channel.srv.mgr.get_msg_unread` | `GetMsgUnreadReq.java` | `GetMsgUnreadRes.java` | `?` |
| GetMultiVideoCInfoList | `channel.srv.mgr.get_multi_video_c_info_list` | `GetMultiVideoCInfoListReq.java` | `GetMultiVideoCInfoListRes.java` | `?` |
| GetMyChannelStatus | `channel.srv.mgr.get_my_channel_status` | `GetMyChannelStatusReq.java` | `GetMyChannelStatusRes.java` | `?` |
| GetMyFamily | `channel.srv.mgr.get_my_family` | `GetMyFamilyReq.java` | `GetMyFamilyRes.java` | `?` |
| GetMyJoined | `channel.srv.mgr.get_my_joined` | `GetMyJoinedReq.java` | `GetMyJoinedRes.java` | `?` |
| GetMyShowRoom | `channel.srv.mgr.get_my_show_room` | `GetMyShowRoomReq.java` | `GetMyShowRoomRes.java` | `?` |
| GetMyTopCInfo | `channel.srv.mgr.get_my_top_c_info` | `GetMyTopCInfoReq.java` | `GetMyTopCInfoRes.java` | `?` |
| GetNewMemberImages | `channel.srv.mgr.get_new_member_images` | `GetNewMemberImagesReq.java` | `GetNewMemberImagesRes.java` | `?` |
| GetNotice | `channel.srv.mgr.get_notice` | `GetNoticeReq.java` | `GetNoticeRes.java` | `?` |
| GetOnlines | `channel.srv.mgr.get_onlines` | `GetOnlinesReq.java` | `GetOnlinesRes.java` | `?` |
| GetPartyBackgroundList | `channel.srv.mgr.get_party_background_list` | `GetPartyBackgroundListReq.java` | `GetPartyBackgroundListRes.java` | `?` |
| GetPartyInfo | `channel.srv.mgr.get_party_info` | `GetPartyInfoReq.java` | `GetPartyInfoRes.java` | `?` |
| GetPartyOnlines | `channel.srv.mgr.get_party_onlines` | `GetPartyOnlinesReq.java` | `GetPartyOnlinesRes.java` | `?` |
| GetPartyOnlinesWithStatus | `channel.srv.mgr.get_party_onlines_with_status` | `GetPartyOnlinesWithStatusReq.java` | `GetPartyOnlinesWithStatusRes.java` | `?` |
| GetPlayBgMusicConfig | `channel.srv.mgr.get_play_bg_music_config` | `GetPlayBgMusicConfigReq.java` | `GetPlayBgMusicConfigRes.java` | `?` |
| GetRelateChannel | `channel.srv.mgr.get_relate_channel` | `GetRelateChannelReq.java` | `GetRelateChannelRes.java` | `?` |
| GetSetupConfig | `channel.srv.mgr.get_setup_config` | `GetSetupConfigReq.java` | `GetSetupConfigRes.java` | `?` |
| GetShowChannels | `channel.srv.mgr.get_show_channels` | `GetShowChannelsReq.java` | `GetShowChannelsRes.java` | `?` |
| GetSitdownApplyList | `channel.srv.mgr.get_sitdown_apply_list` | `GetSitdownApplyListReq.java` | `GetSitdownApplyListRes.java` | `?` |
| GetStatus | `channel.srv.mgr.get_status` | `GetStatusReq.java` | `GetStatusRes.java` | `?` |
| GetUnreadNoticeCounts | `channel.srv.mgr.get_unread_notice_counts` | `GetUnreadNoticeCountsReq.java` | `GetUnreadNoticeCountsRes.java` | `?` |
| GetUserJoined | `channel.srv.mgr.get_user_joined` | `GetUserJoinedReq.java` | `GetUserJoinedRes.java` | `?` |
| GetVedioShowConfig | `channel.srv.mgr.get_vedio_show_config` | — | — | `?` |
| GetYoutuParam | `channel.srv.mgr.get_youtu_param` | `GetYoutuParamReq.java` | `GetYoutuParamRes.java` | `?` |
| InviteJoinMic | `channel.srv.mgr.invite_join_mic` | `InviteJoinMicReq.java` | `InviteJoinMicRes.java` | `?` |
| JoinApply | `channel.srv.mgr.join_apply` | `JoinApplyReq.java` | `JoinApplyRes.java` | `?` |
| JoinApprove | `channel.srv.mgr.join_approve` | `JoinApproveReq.java` | `JoinApproveRes.java` | `?` |
| KickOff | `channel.srv.mgr.kick_off` | `KickOffReq.java` | `KickOffRes.java` | `?` |
| Leave | `channel.srv.mgr.leave` | `LeaveReq.java` | `LeaveRes.java` | `?` |
| ListAnonymousUsers | `channel.srv.mgr.list_anonymous_users` | `ListAnonymousUsersReq.java` | `ListAnonymousUsersRes.java` | `?` |
| LoadPlugin | `channel.srv.mgr.load_plugin` | `LoadPluginReq.java` | `LoadPluginRes.java` | `?` |
| LoadPluginConfirm | `channel.srv.mgr.load_plugin_confirm` | `LoadPluginConfirmReq.java` | `LoadPluginConfirmRes.java` | `?` |
| LockAllSeat | `channel.srv.mgr.lock_all_seat` | `LockAllSeatReq.java` | `LockAllSeatRes.java` | `?` |
| LockSeat | `channel.srv.mgr.lock_seat` | `LockSeatReq.java` | `LockSeatRes.java` | `?` |
| Modify | `channel.srv.mgr.modify` | `ModifyReq.java` | `ModifyRes.java` | `?` |
| OpenVoiceChat | `channel.srv.mgr.open_voice_chat` | `OpenVoiceChatReq.java` | `OpenVoiceChatRes.java` | `?` |
| PlayBgMusic | `channel.srv.mgr.play_bg_music` | `PlayBgMusicReq.java` | `PlayBgMusicRes.java` | `?` |
| ProcessNotice | `channel.srv.mgr.process_notice` | `ProcessNoticeReq.java` | `ProcessNoticeRes.java` | `?` |
| Ready | `channel.srv.mgr.ready` | `ReadyReq.java` | `ReadyRes.java` | `?` |
| RejectJoinMic | `channel.srv.mgr.reject_join_mic` | `RejectJoinMicReq.java` | `RejectJoinMicRes.java` | `?` |
| RelateChannel | `channel.srv.mgr.relate_channel` | `RelateChannelReq.java` | `RelateChannelRes.java` | `?` |
| RemoveJoinMicQueue | `channel.srv.mgr.remove_join_mic_queue` | `RemoveJoinMicQueueReq.java` | `RemoveJoinMicQueueRes.java` | `?` |
| ReportARGift | `channel.srv.mgr.report_ar_gift` | `ReportARGiftReq.java` | `ReportARGiftRes.java` | `?` |
| ReportBlockChannel | `channel.srv.mgr.report_block_channel` | `ReportBlockChannelReq.java` | `ReportBlockChannelRes.java` | `?` |
| ReportCallback | `channel.srv.mgr.report_callback` | `ReportCallbackReq.java` | `ReportCallbackRes.java` | `?` |
| ReportKTVStatus | `channel.srv.mgr.report_ktv_status` | `ReportKTVStatusReq.java` | `ReportKTVStatusRes.java` | `?` |
| ReportVideoStatus | `channel.srv.mgr.report_video_status` | `ReportVideoStatusReq.java` | `ReportVideoStatusRes.java` | `?` |
| ResetUserFromBlackList | `channel.srv.mgr.reset_user_from_black_list` | `ResetUserFromBlackListReq.java` | `ResetUserFromBlackListRes.java` | `?` |
| SelectJoinMicQueue | `channel.srv.mgr.select_join_mic_queue` | `SelectJoinMicQueueReq.java` | `SelectJoinMicQueueRes.java` | `?` |
| SendAmongUsInviteMsg | `channel.srv.mgr.send_among_us_invite_msg` | `SendAmongUsInviteMsgReq.java` | `SendAmongUsInviteMsgRes.java` | `?` |
| SendDIYPush | `channel.srv.mgr.send_diy_push` | `SendDIYPushReq.java` | `SendDIYPushRes.java` | `?` |
| SendFamilyCallMsg | `channel.srv.mgr.send_family_call_msg` | `SendFamilyCallMsgReq.java` | `SendFamilyCallMsgRes.java` | `?` |
| SendFamilyCreateTogetherInvite | `channel.srv.mgr.send_family_create_together_invite` | `SendFamilyCreateTogetherInviteReq.java` | `SendFamilyCreateTogetherInviteRes.java` | `?` |
| SendMsg | `channel.srv.mgr.send_msg` | `SendMsgReq.java` | `SendMsgRes.java` | `?` |
| ServerLeave | `channel.srv.mgr.server_leave` | `ServerLeaveReq.java` | `ServerLeaveRes.java` | `?` |
| SetBackground | `channel.srv.mgr.set_background` | `SetBackgroundReq.java` | `SetBackgroundRes.java` | `?` |
| SetChannelBGIMG | `channel.srv.mgr.set_channel_bgimg` | `SetChannelBGIMGReq.java` | `SetChannelBGIMGRes.java` | `?` |
| SetEnterInfo | `channel.srv.mgr.set_enter_info` | `SetEnterInfoReq.java` | `SetEnterInfoRes.java` | `?` |
| SetFakeOnlineNum | `channel.srv.mgr.set_fake_online_num` | `SetFakeOnlineNumReq.java` | `SetFakeOnlineNumRes.java` | `?` |
| SetFreeSeatCount | `channel.srv.mgr.set_free_seat_count` | `SetFreeSeatCountReq.java` | `SetFreeSeatCountRes.java` | `?` |
| SetGameMsgEntry | `channel.srv.mgr.set_game_msg_entry` | `SetGameMsgEntryReq.java` | `SetGameMsgEntryRes.java` | `?` |
| SetJoinMicConfig | `channel.srv.mgr.set_join_mic_config` | `SetJoinMicConfigReq.java` | `SetJoinMicConfigRes.java` | `?` |
| SetLightEffect | `channel.srv.mgr.set_light_effect` | `SetLightEffectReq.java` | `SetLightEffectRes.java` | `?` |
| SetMic | `channel.srv.mgr.set_mic` | `SetMicReq.java` | `SetMicRes.java` | `?` |
| SetPartyBackground | `channel.srv.mgr.set_party_background` | `SetPartyBackgroundReq.java` | `SetPartyBackgroundRes.java` | `?` |
| SetRemark | `channel.srv.mgr.set_remark` | `SetRemarkReq.java` | `SetRemarkRes.java` | `?` |
| SetRole | `channel.srv.mgr.set_role` | `SetRoleReq.java` | `SetRoleRes.java` | `?` |
| SetSeatCount | `channel.srv.mgr.set_seat_count` | `SetSeatCountReq.java` | `SetSeatCountRes.java` | `?` |
| SetSeatPattern | `channel.srv.mgr.set_seat_pattern` | `SetSeatPatternReq.java` | `SetSeatPatternRes.java` | `?` |
| SetUserToBlackList | `channel.srv.mgr.set_user_to_black_list` | `SetUserToBlackListReq.java` | `SetUserToBlackListRes.java` | `?` |
| SetVideo | `channel.srv.mgr.set_video` | `SetVideoReq.java` | `SetVideoRes.java` | `?` |
| Sitdown | `channel.srv.mgr.sitdown` | `SitdownReq.java` | `SitdownRes.java` | `?` |
| SitdownApply | `channel.srv.mgr.sitdown_apply` | `SitdownApplyReq.java` | `SitdownApplyRes.java` | `?` |
| SitdownPlz | `channel.srv.mgr.sitdown_plz` | `SitdownPlzReq.java` | `SitdownPlzRes.java` | `?` |
| Standup | `channel.srv.mgr.standup` | `StandupReq.java` | `StandupRes.java` | `?` |
| StartGame | `channel.srv.mgr.start_game` | `StartGameReq.java` | `StartGameRes.java` | `?` |
| StartRoomPk | `channel.srv.mgr.start_room_pk` | `StartRoomPkReq.java` | `StartRoomPkRes.java` | `?` |
| StartShowPage | `channel.srv.mgr.start_show_page` | `StartShowPageReq.java` | `StartShowPageRes.java` | `?` |
| SwitchPickMeBg | `channel.srv.mgr.switch_pick_me_bg` | `SwitchPickMeBgReq.java` | `SwitchPickMeBgRes.java` | `?` |
| SwitchSeatSvipStyle | `channel.srv.mgr.switch_seat_svip_style` | `SwitchSeatSvipStyleReq.java` | `SwitchSeatSvipStyleRes.java` | `?` |
| UpdateChannelWhiteList | `channel.srv.mgr.update_channel_white_list` | `UpdateChannelWhiteListReq.java` | `UpdateChannelWhiteListRes.java` | `?` |

- `AcceptFamilyCreateTogetherInviteReq` — `f178662id` (1, string)
- `AcceptFamilyCreateTogetherInviteRes` — `result` (1, Result), `cinfo` (10, CInfo), `leave_family_froze_min` (11, int64), `other_family_name` (12, string), `family_froze_setting` (13, int64)
- `AcceptFreeSitdownApplyReq` — `cid` (1, string), `uid` (2, int64), `seat` (3, int32)
- `AcceptFreeSitdownApplyRes` — `result` (1, Result)
- `AcceptJoinMicReq` — `join_mic_type` (1, int32), `invite_id` (2, string), `cid` (3, string), `price` (4, int64)
- `AcceptJoinMicRes` — `result` (1, Result), `forbid_age` (10, bool), `price` (11, int64)
- `AcceptMemberInviteGuestReq` — `set_id` (1, string), `accept` (2, bool)
- `AcceptMemberInviteGuestRes` — `result` (1, Result), `member` (10, ChannelMember), `leave_family_froze` (11, int32)
- `AcceptRoleReq` — `set_id` (1, string), `accept` (2, bool)
- `AcceptRoleRes` — `result` (1, Result), `member` (10, ChannelMember), `leave_family_froze` (11, int32)
- `AcceptSitdownReq` — `cid` (1, string), `plz_id` (2, string), `accept` (3, bool)
- `AcceptSitdownRes` — `result` (1, Result), `seat` (10, int32), `forbid_age` (11, bool)
- `AcceptSitdownApplyReq` — `cid` (1, string), `uid` (2, int64), `accept` (3, bool)
- `AcceptSitdownApplyRes` — `result` (1, Result)
- `AckNoticeReq` — `seqids` (1, int64[])
- `AckNoticeRes` — `result` (1, Result)
- `AddDiyPushPrivilegesReq` — `uid` (1, int64), `count_per_day` (2, int64), `duration` (3, int64), `seq` (4, string)
- `AddDiyPushPrivilegesRes` — `result` (1, Result)
- `AddJoinMicQueueReq` — `cid` (1, string), `anchor_uid` (2, int64), `join_mic_type` (3, int32), `price` (4, int64)
- `AddJoinMicQueueRes` — `result` (1, Result), `price` (10, int64)
- `AddUserBackgroundReq` — `uids` (1, int64[]), `f178664id` (2, int32), `expire` (3, int64), `inc_life` (4, int64), `seq` (5, string), `expand` (6, string)
- `AddUserBackgroundRes` — `result` (1, Result)
- `BannedReq` — `cid` (1, string), `uid` (2, int64), `time` (3, int64), `only_this` (4, bool), `banned` (5, bool)
- `BannedRes` — `result` (1, Result)
- `BatchGetUserStatusReq` — `uids` (1, int64[])
- `BatchGetUserStatusRes` — `result` (1, Result), `user_status` (10, UserStatus[])
- `BatchSetRoleReq` — `set_role_reqs` (1, SetRoleReq[])
- `BatchSetRoleRes` — `result` (1, Result), `set_role_ress` (10, SetRoleRes[])
- `CanDIYPushRes` — `result` (1, Result), `remain_count` (2, int32), `max_count` (3, int32), `interval_time` (4, int32), `outter_limit_txt` (5, string)
- `CancelFamilyCreateTogetherInviteReq` — `f178668id` (1, string), `to_uid` (2, int64)
- `CancelFamilyCreateTogetherInviteRes` — `result` (1, Result)
- `CancelSitdownApplyReq` — `cid` (1, string)
- `CancelSitdownApplyRes` — `result` (1, Result)
- `ChangeChannelOwnerReq` — `cid` (1, string), `old_owner` (2, int64), `new_owner` (3, int64)
- `ChangeChannelOwnerRes` — `result` (1, Result)
- `ChangeJoinMicTypeReq` — `cid` (1, string), `join_mic_type` (2, int32)
- `ChangeJoinMicTypeRes` — `result` (1, Result)
- `ChangeSeatReq` — `cid` (1, string), `seat` (2, int32)
- `ChangeSeatRes` — `result` (1, Result)
- `CheckChannelBlackWhiteListReq` — `cid` (1, string), `uids` (2, int64[])
- `CheckChannelBlackWhiteListRes` — `result` (1, Result)
- `ClearNoticeReq` — `max_seqid` (1, int64), `min_seqid` (2, int64)
- `ClearNoticeRes` — `result` (1, Result)
- `CloseRoomReq` — `cid` (1, string)
- `CloseRoomRes` — `result` (1, Result)
- `CreateReq` — `cinfo` (1, CInfo), `entry_point` (10, int32), `card_id` (11, int64), `plugin_info` (12, PluginInfo), `channel_template_id` (13, string), `channel_template_version` (14, int64)
- `CreateRes` — `result` (1, Result), `cinfo` (10, CInfo), `channel_template_id` (11, string), `family_create_froze_seconds` (12, int64)
- `CreateRoomByShowInfoReq` — `show_info` (1, ShowInfo)
- `CreateRoomByShowInfoRes` — `result` (1, Result), `cid` (10, string)
- `DeleteCoverReq` — `uid` (1, int64), `cid` (2, string), `cover` (3, string), `isAvatar` (4, bool)
- `DeleteCoverRes` — `result` (1, Result)
- `DisbandReq` — `cid` (1, string), `type` (2, int32)
- `DisbandRes` — `result` (1, Result)
- `DoNotDisturbReq` — `cid` (1, string), `notify` (2, bool)
- `DoNotDisturbRes` — `result` (1, Result)
- `EnterReq` — `cid` (1, string), `source` (2, int32), `selector` (3, CInfo), `password` (10, string), `enter_token` (11, string), `device_spec` (14, MobileDeviceSpec), `game_id` (15, string), `user_info` (16, EnterUserInfo), `rejoin` (30, bool), `hiido_info` (31, HiidoInfo), `match_info` (33, MatchInfo), `vip` (34, int32), `card_id` (35, int64), `min_base` (36, bool), `hardware` (37, ClientHardware), `show_info` (38, ShowInfo), `exts` (39, EnterExt[])
- `EnterRes` — `result` (1, Result), `cinfo` (10, CInfo), `seat_users` (11, SeatUser[]), `media_token` (12, MediaToken), `onlines` (13, int32), `transcode_options` (14, TranscodeList), `transcode_list` (15, TranscodeList), `plugin_info` (20, PluginInfo), `background` (40, Background), `ban_info` (41, BanInfo), `member` (50, ChannelMember), `master_uids` (51, int64[]), `game_ctx` (52, GameContext), `disband_try_cid` (53, string), `tag_id` (54, string), `old` (60, bool), `top_onlines` (61, int32), `upgrade` (62, bool), `bg_music_uid` (63, int64), `middleware_info` (64, string), `all_video_seats_locked` (65, bool), `open_game` (66, EnterInfo), `show_uid` (67, int64), `light_affect` (68, string), `users_ar_gift` (69, UserARGift[]), `forbid_age` (70, bool), `radio_rtc` (71, bool), `trans_info` (72, TransEnterInfo[]), `gift_trans_token` (73, string), `seat_pattern` (74, int32), `paid_show_status` (75, PaidStatus), `seat_svip_style_enable` (76, bool), `svip_level` (77, uint32), `ultra_level` (78, uint32)
- `FamilyCreateTogetherReq` — `is_private` (1, bool), `name` (2, string), `first_type` (3, int32), `second_type` (4, int32)
- `FamilyCreateTogetherRes` — `result` (1, Result), `info` (10, FamilyCreateTogetherInfo)
- `FixZombieReq` — `cids` (1, string[]), `valid_begin_date` (2, string), `del` (3, bool)
- `FixZombieRes` — `result` (1, Result), `cid` (1, string), `zombies` (2, FixZombieRes$Zombie[]), `uid` (2, int64[]), `timestamp` (3, int64[])
- `FreeSitdownApplyReq` — `cid` (1, string), `seat` (2, int32)
- `FreeSitdownApplyRes` — `result` (1, Result)
- `FreezeSeatReq` — `cid` (1, string), `seat` (2, int32), `freeze` (3, bool), `seats` (4, int32[])
- `FreezeSeatRes` — `result` (1, Result)
- `GetBackgroundInfoReq` — `f178674id` (1, int32)
- `GetBackgroundInfoRes` — `result` (1, Result), `background` (10, Background)
- `GetBackgroundListReq` — `cid` (1, string)
- `GetBackgroundListRes` — `result` (1, Result), `background` (10, Background[])
- `GetBannedStatusReq` — `cid` (1, string), `uids` (2, int64[])
- `GetBannedStatusRes` — `result` (1, Result), `list` (2, BannedStatus[])
- `GetBgMusicPlayUIDReq` — `cid` (1, string)
- `GetBgMusicPlayUIDRes` — `result` (1, Result), `uid` (10, int64)
- `GetBulletinPushInfoReq` — `cid` (1, string)
- `GetBulletinPushInfoRes` — `result` (1, Result), `left_push_count` (10, int32), `show` (11, bool)
- `GetCInfoReq` — `cid` (1, string), `selector` (2, CInfo), `ret_top_online` (3, bool), `ret_top_party_bg` (4, bool), `return_roles` (5, bool), `return_my_role` (6, bool), `return_bgi_audit_active` (7, bool), `return_mod_room_avatar` (8, bool)
- `GetCInfoRes` — `result` (1, Result), `cinfo` (10, CInfo), `top_online` (11, int32), `party_background` (12, Background), `role_count` (14, int32), `role_limit` (15, int32), `my_role` (16, int32), `is_bgi_audit_active` (17, bool), `master_limit` (18, int32), `is_mod_room_avatar` (19, bool)
- `GetCInfoDynamicReq` — `cid` (1, string), `selector` (2, CInfo), `get_online` (3, bool), `uids` (4, int64[])
- `GetCInfoDynamicRes` — `result` (1, Result), `cinfo` (10, CInfo), `online` (11, int32), `uids` (12, int64[])
- `GetCInfoListReq` — `cid` (1, string), `pid` (2, string), `selector` (3, CInfo), `return_roles` (4, bool)
- `GetCInfoListRes` — `result` (1, Result), `cinfos` (10, CInfo[]), `dynamics` (11, CDynamic[]), `party_background` (13, Background), `role_count` (14, int32[]), `role_limit` (15, int32[])
- `GetChannelBlackListReq` — `cid` (1, string), `page` (2, Page)
- `GetChannelBlackListRes` — `result` (1, Result), `user_info` (2, UserInfo[]), `page` (3, Page)
- `GetChannelLimitInfoReq` — `cids` (1, string[])
- `GetChannelLimitInfoRsp` — `result` (1, Result)
- `GetChannelOnlineCountsReq` — `cids` (1, string[])
- `GetChannelOnlineCountsRes` — `result` (1, Result), `onlines` (10, OnlineCount[])
- `GetChannelPluginsReq` — `cids` (1, string[])
- `GetChannelPluginsRes` — `result` (1, Result), `plugins` (10, ChannelPlugin[])
- `GetChannelRoomShowUIDReq` — `cid` (1, string)
- `GetChannelRoomShowUIDRes` — `result` (1, Result), `show_uid` (2, int64)
- `GetChannelSeatsReq` — `cids` (1, string[]), `selector` (2, SeatSelector)
- `GetChannelSeatsRes` — `result` (1, Result), `seats` (10, ChannelSeat[])
- `GetChannelShowRoomReq` — `cid` (1, string)
- `GetChannelShowRoomRes` — `result` (1, Result), `shows` (10, ChannelShowVo[])
- `GetChannelTemplateReq` — `version` (1, int64)
- `GetChannelTemplateRes` — `result` (1, Result), `version` (10, int64), `channel_templates` (11, ChannelTemplate[])
- `GetChannelWhiteListReq` — `cid` (1, string), `page` (2, Page)
- `GetChannelWhiteListRes` — `result` (1, Result), `user_info` (2, UserInfo[]), `page` (3, Page)
- `GetCinfoByVCIDReq` — `vcid` (1, string), `selector` (2, CInfo)
- `GetCinfoByVCIDRes` — `result` (1, Result), `cinfo` (10, CInfo)
- `GetConfigReq` — `hardware` (1, ClientHardware), `ret_video_permit` (2, bool), `ret_diy_push` (3, bool), `device_spec` (4, MobileDeviceSpec)
- `GetConfigRes` — `result` (1, Result), `max_channel` (10, int64), `send_limit` (11, int64), `guest_limit` (12, int64), `online_limit` (13, int64), `voice_chat` (15, bool), `room_bg_colors` (16, string[]), `gray_channel` (17, bool), `cid` (18, string), `roomid` (19, string), `show_album` (20, bool), `show_camera` (21, bool), `change_voice_room` (22, bool), `voice_send_limit` (23, int64), `voice_guest_limit` (24, int64), `result_condition_min` (25, int32), `owner_onmicro_first` (26, bool), `change_base` (27, bool), `show_basic_grade_medal` (28, bool), `show_basic_activity_medal` (29, bool), `can_guest_input` (30, bool), `forbid_base_guest_gif` (31, bool), `forbid_base_guest_emoji` (32, bool), `forbid_base_guest_image` (33, bool), `forbid_base_guest_pkgame` (34, bool), `forbid_base_guest_join_voice` (35, bool), `forbid_voice_guest_emoji` (36, bool), `ban_time_selects` (37, int64[]), `upgrade` (40, bool), `base_msg_max_length` (41, int32), `chat_msg_max_length` (42, int32), `sub_room` (50, string), `create_multi_video` (51, bool), `video_low_end` (52, bool), `video_permit` (53, bool), `is_bgi_setting` (54, bool), `can_diy_push` (55, bool), `show_video` (56, bool), `transcode_options` (60, TranscodeList), `is_radio_rtc` (61, bool), `modify_room_avatar_permit` (62, bool), `can_share_screen` (63, bool), `show_potential_tab` (64, bool)
- `GetCreateFamilyPermitRes` — `result` (1, Result), `create_type` (10, int32), `co_founders_count` (11, int64), `not_permit_reason` (12, string)
- `GetCurrentChannelsReq` — `uids` (1, int64[]), `only_public` (2, bool), `only_unlocked` (3, bool), `only_room` (4, bool), `only_member` (5, bool), `ret_online` (6, bool)
- `GetCurrentChannelsRes` — `result` (1, Result), `rids` (10, string[]), `isroom` (11, bool[]), `onlines` (12, int32[])
- `GetCurrentRoomInfoReq` — `uid` (1, int64)
- `GetCurrentRoomInfoRes` — `result` (1, Result), `cid` (2, string), `room_name` (3, string), `is_video` (4, bool), `on_lines` (5, int32), `owner` (6, int64)
- `GetEnableFansCInfoReq` — `selector` (2, CInfo), `uid` (3, int64)
- `GetEnableFansCInfoRes` — `result` (1, Result), `cinfo` (10, CInfo), `role_count` (11, int32), `role_limit` (12, int32)
- `GetEndPageReq` — `cid` (1, string), `showing` (2, bool)
- `GetEndPageRes` — `result` (1, Result), `show_time` (10, int32), `enter_count` (11, int32), `enter_count_delta` (12, int32), `fan_count` (13, int32), `fan_count_delta` (14, int32), `recommend` (15, bool), `exposure_delta` (16, int32), `audio_show_time` (20, int32), `audio_enter_count` (21, int32), `audio_fan_count` (22, int32), `video_show_time` (23, int32), `video_enter_count` (24, int32), `video_fan_count` (25, int32), `start_time` (31, int64)
- `GetEnterTokenReq` — `cid` (1, string)
- `GetEnterTokenRes` — `result` (1, Result), `enter_token` (10, string)
- `GetFakeOnlineNumReq` — `cid` (1, string)
- `GetFakeOnlineNumRes` — `result` (1, Result), `num` (2, int64)
- `GetFamilyConditionReq` — `cid` (1, string), `uid` (2, int64)
- `GetFamilyConditionRes` — `result` (1, Result), `arrow` (10, bool)
- `GetFamilyConfigRes` — `result` (1, Result), `show_entry` (10, bool), `leave_family_froze` (11, int32), `permit_config` (12, CreateFamilyPermitConfig), `disband_family_froze_hours` (13, int64)
- `GetFamilyCreateTogetherInfoReq` — `f178676id` (1, string)
- `GetFamilyCreateTogetherInfoRes` — `result` (1, Result), `info` (10, FamilyCreateTogetherInfo), `invite_info` (11, FamilyCreateTogetherInviteInfo), `cinfo` (12, CInfo), `other_family_name` (13, string)
- `GetFamilyModifyLimitReq` — `cid` (1, string)
- `GetFamilyModifyLimitRes` — `result` (1, Result), `avatar_remain_count` (10, int64), `name_remain_count` (11, int64), `avatar_toast` (12, string), `name_toast` (13, string)
- `GetFamilyRoomListReq` — `cid` (1, string)
- `GetFamilyRoomListRes` — `result` (1, Result), `channels` (10, PartyInfoChannel[])
- `GetFamilyThemesRes` — `result` (1, Result), `themes` (10, FamilyTheme[])
- `GetFastReplyReq` — `cid` (1, string), `gid` (2, string)
- `GetFastReplyRes` — `result` (1, Result), `replies` (10, string[])
- `GetGameConfigRes` — `result` (1, Result)
- `GetHistoryChannelReq` — `cids` (2, string[]), `ret_top_onlines` (3, bool), `ret_need_sorted` (4, bool)
- `GetHistoryChannelRes` — `result` (1, Result), `history_channels` (10, HistoryChannel[])
- `GetInviteIDReq` — `cid` (1, string), `invitee_uid` (2, int64)
- `GetInviteIDRes` — `result` (1, Result), `invite_id` (10, string)
- `GetJoinApplyStatusReq` — `return_base` (1, bool)
- `GetJoinApplyStatusRes` — `result` (1, Result), `cinfo` (10, CInfo), `apply_cids` (11, string[]), `family_create_apply` (12, bool), `family_create_together_info` (13, FamilyCreateTogetherInfo), `family_create_froze_seconds` (14, int64)
- `GetJoinMicConfigReq` — `uid` (1, int64), `ret_queue` (2, bool), `cid` (3, string)
- `GetJoinMicConfigRes` — `result` (1, Result), `open` (10, bool), `uids` (11, int64[]), `predefine_price` (12, int64[]), `price` (13, int64)
- `GetJoinMicQueueReq` — `cid` (1, string)
- `GetJoinMicQueueRes` — `result` (1, Result), `uids` (10, int64[])
- `GetJoinMicStatusReq` — `cid` (1, string)
- `GetJoinMicStatusRes` — `result` (1, Result), `status` (10, int32), `anchor_uid` (11, int64), `join_uid` (13, int64), `join_mic_type` (14, int32), `mic_seqid` (15, int64)
- `GetMediaTokenReq` — `cid` (1, string), `uid` (2, int64)
- `GetMediaTokenRes` — `result` (1, Result), `media_token` (10, MediaToken)
- `GetMemberConfigReq` — `cid` (1, string)
- `GetMemberConfigRes` — `result` (1, Result), `members` (10, ChannelMember), `send_video_limit_day` (11, int64)
- `GetMemberListReq` — `cid` (1, string), `ver` (2, int64), `page` (3, Page), `selector` (4, ChannelMember), `role` (5, int32), `ret_status` (6, RetStatus)
- `GetMemberListRes` — `result` (1, Result), `page` (2, Page), `ver` (3, int64), `members` (10, ChannelMember[]), `party_status` (11, OnlineStatus[])
- `GetMemberListV2Req` — `cid` (1, string), `selector` (2, ChannelMember), `ret_status` (4, RetStatus), `cid_ver` (5, int64), `pid` (6, string), `pid_ver` (7, int64)
- `GetMemberListV2Res` — `result` (1, Result), `cid_info` (10, MemberListInfo), `pid_info` (11, MemberListInfo)
- `GetMemberWelcomeTextReq` — `cid` (1, string)
- `GetMemberWelcomeTextRes` — `result` (1, Result), `texts` (10, string[])
- `GetMembersReq` — `cid` (1, string), `uids` (2, int64[])
- `GetMembersRes` — `result` (1, Result), `members` (10, ChannelMember[])
- `GetMoveMemberChannelReq` — `pid` (1, string)
- `GetMoveMemberChannelRes` — `result` (1, Result), `cinfos` (10, CInfo[]), `member_count` (12, int32[]), `silent_upgrade` (20, bool)
- `GetMsgUnreadReq` — `unread` (1, MsgUnread[])
- `GetMsgUnreadRes` — `result` (1, Result), `unread` (2, MsgUnread[])
- `GetMultiVideoCInfoListReq` — `selector` (3, CInfo)
- `GetMultiVideoCInfoListRes` — `result` (1, Result), `cinfos` (10, CInfo[])
- `GetMyChannelStatusReq` — `uids` (1, int64[]), `contains_master` (2, bool)
- `GetMyChannelStatusRes` — `result` (1, Result), `status` (10, ChannelStatus[])
- `GetMyFamilyRes` — `result` (1, Result), `cinfo` (10, CInfo)
- `GetMyJoinedReq` — `selector` (1, CInfo), `return_roles` (4, bool)
- `GetMyJoinedRes` — `result` (1, Result), `cid` (1, string), `member` (2, ChannelMember), `plugin_info` (3, PluginInfo), `cinfos` (10, CInfo[]), `channel_members` (11, GetMyJoinedRes$ChannelMemberAndCID[]), `role_count` (14, int32[]), `role_limit` (15, int32[]), `game_msg_entry` (16, bool[]), `is_video_anchor` (17, bool[])
- `GetMyShowRoomReq` — `uid` (1, int64), `channel_cid` (2, string)
- `GetMyShowRoomRes` — `result` (1, Result), `cid` (2, string), `show_uid` (10, int64), `cid_3d` (11, string)
- `GetMyTopCInfoReq` — `selector` (1, CInfo), `no_hide` (2, bool)
- `GetMyTopCInfoRes` — `result` (1, Result), `cinfo` (10, CInfo)
- `GetNewMemberImagesReq` — `cid` (1, string)
- `GetNewMemberImagesRes` — `result` (1, Result), `urls` (10, string[])
- `GetNoticeReq` — `page` (1, Page), `source` (2, string), `gameid` (3, string), `invite_type` (4, int32), `tab_type` (5, int32), `read_flag` (6, int32), `process_status` (7, int32)
- `GetNoticeRes` — `result` (1, Result), `page` (2, Page), `items` (3, NoticeItem[])
- `GetOnlinesReq` — `cid` (1, string), `page` (2, Page), `only_potential` (3, bool), `only_human_uids` (4, bool)
- `GetOnlinesRes` — `result` (1, Result), `page` (2, Page), `uids` (10, int64[]), `vip_uids` (11, int64[]), `uid_wears` (12, WearingInfo[]), `uid_cards` (13, CardInfo[]), `uid_comer_flags` (14, ComerFlagInfo[]), `potential_user` (15, PotentialUser[]), `new_user_infos` (16, NewUserInfo[]), `new_user_label` (17, Label)
- `GetPartyBackgroundListReq` — `cid` (1, string)
- `GetPartyBackgroundListRes` — `result` (1, Result), `background` (10, Background[])
- `GetPartyInfoReq` — `cid` (1, string), `page` (2, Page), `ret_empty` (3, bool)
- `GetPartyInfoRes` — `result` (1, Result), `page` (2, Page), `channels` (12, PartyInfoChannel[]), `party_background` (13, Background), `family_show_uids` (14, int64[]), `party_count_limit` (15, bool)
- `GetPartyOnlinesReq` — `cid` (1, string), `page` (2, Page)
- `GetPartyOnlinesRes` — `result` (1, Result), `page` (2, Page), `uids` (10, int64[])
- `GetPartyOnlinesWithStatusReq` — `cid` (1, string), `page` (2, Page)
- `GetPartyOnlinesWithStatusRes` — `result` (1, Result), `page` (10, Page), `in_group` (11, MemberWithStatus[]), `in_hago` (12, MemberWithStatus[]), `members` (13, MemberWithStatus[])
- `GetPlayBgMusicConfigReq` — `cid` (1, string), `owner` (2, int64)
- `GetPlayBgMusicConfigRes` — `result` (1, Result), `has_setting` (10, bool)
- `GetRelateChannelReq` — `uid` (1, int64), `set` (2, bool), `from_cid` (3, string)
- `GetRelateChannelRes` — `result` (1, Result), `cinfos` (10, CInfo[]), `role_count` (11, int32[]), `role_limit` (12, int32[])
- `GetSetupConfigReq` — `cid` (1, string)
- `GetSetupConfigRes` — `result` (1, Result), `enable_not_show_in_public` (10, bool)
- `GetShowChannelsReq` — `uids` (1, int64[])
- `GetShowChannelsRes` — `result` (1, Result), `channels` (2, ShowChannel[])
- `GetSitdownApplyListReq` — `cid` (1, string), `page` (2, Page)
- `GetSitdownApplyListRes` — `result` (1, Result), `page` (2, Page), `uids` (10, int64[])
- `GetStatusReq` — `cids` (1, string[]), `ret_owner` (2, bool), `ret_top_onlines` (3, bool)
- `GetStatusRes` — `result` (1, Result), `status` (10, ChannelStatus[])
- `GetUnreadNoticeCountsRes` — `result` (1, Result), `total_unread_counts` (2, int32), `latest_notice` (3, NoticeItem)
- `GetUserJoinedReq` — `selector` (1, CInfo), `uid` (2, int64), `return_roles` (3, bool), `return_common_channels` (4, bool), `sort_type` (5, int32)
- `GetUserJoinedRes` — `result` (1, Result), `cid` (1, string), `member` (2, ChannelMember), `plugin_info` (3, PluginInfo), `cinfos` (10, CInfo[]), `channel_members` (11, GetUserJoinedRes$ChannelMemberAndCID[]), `role_count` (12, int32[]), `role_limit` (13, int32[]), `is_video_anchor` (14, bool[]), `is_common_channels` (15, bool[])
- `GetYoutuParamReq` — `share_url` (1, string)
- `GetYoutuParamRes` — `result` (1, Result), `youtu_param` (2, YoutuParam)
- `InviteJoinMicReq` — `cid` (1, string), `join_uid` (2, int64)
- `InviteJoinMicRes` — `result` (1, Result)
- `JoinApplyReq` — `cid` (1, string), `reason` (2, string), `nick` (8, string), `avatar` (9, string), `source` (10, string), `ignore_approve` (11, bool), `invite_id` (12, string)
- `JoinApplyRes` — `result` (1, Result), `apply_id` (10, string), `member` (11, ChannelMember), `current_join_pay_level` (20, int64), `current_join_active_time` (21, int64), `leave_family_froze` (22, int32), `family_froze_setting` (23, int64), `current_join_active_days` (24, int64), `current_join_mic_average_time` (25, int64)
- `JoinApproveReq` — `apply_id` (1, string), `accept` (4, bool), `member` (5, ChannelMember), `reject_forever` (6, bool), `reason` (7, string)
- `JoinApproveRes` — `result` (1, Result), `member` (10, ChannelMember)
- `KickOffReq` — `cid` (1, string), `uid` (2, int64), `reason` (3, string), `only_this` (4, bool), `type` (5, int32)
- `KickOffRes` — `result` (1, Result)
- `LeaveReq` — `cid` (1, string), `min_base` (2, bool)
- `LeaveRes` — `result` (1, Result), `join_count` (10, int64), `show_time` (11, int32)
- `ListAnonymousUsersReq` — `cid` (1, string)
- `ListAnonymousUsersRes` — `result` (1, Result), `uids` (10, int64[])
- `LoadPluginReq` — `cid` (1, string), `plugin_info` (2, PluginInfo), `reason` (3, int32), `expire_gid` (4, string)
- `LoadPluginRes` — `result` (1, Result), `plugin_info` (10, PluginInfo), `forbid_age` (11, bool)
- `LoadPluginConfirmReq` — `plugin_info` (1, PluginInfo)
- `LoadPluginConfirmRes` — `result` (1, Result), `msg` (10, string), `vip_level` (11, int64)
- `LockAllSeatReq` — `cid` (1, string), `lock` (2, bool)
- `LockAllSeatRes` — `result` (1, Result)
- `LockSeatReq` — `cid` (1, string), `seat` (2, int32), `lock` (3, bool)
- `LockSeatRes` — `result` (1, Result)
- `ModifyReq` — `cinfo` (1, CInfo), `set_fields` (2, CInfo), `push_bulletin` (3, bool), `operator` (4, string), `is_dynamic_room_avatar` (5, bool)
- `ModifyRes` — `result` (1, Result), `cinfo` (10, CInfo), `tag_id` (11, string), `label_modify_secs` (12, int64)
- `OpenVoiceChatReq` — `cid` (1, string)
- `OpenVoiceChatRes` — `result` (1, Result)
- `PlayBgMusicReq` — `cid` (1, string), `play` (2, bool), `manual` (3, bool)
- `PlayBgMusicRes` — `result` (1, Result)
- `ProcessNoticeReq` — `seqids` (1, int64[])
- `ProcessNoticeRes` — `result` (1, Result)
- `ReadyReq` — `cid` (1, string), `ready` (2, bool)
- `ReadyRes` — `result` (1, Result)
- `RejectJoinMicReq` — `invite_id` (1, string), `cid` (2, string)
- `RejectJoinMicRes` — `result` (1, Result)
- `RelateChannelReq` — `cids` (1, string[]), `relate` (2, bool)
- `RelateChannelRes` — `result` (1, Result)
- `RemoveJoinMicQueueReq` — `cid` (1, string), `by_anchor` (2, bool), `uid` (3, int64)
- `RemoveJoinMicQueueRes` — `result` (1, Result)
- `ReportARGiftReq` — `cid` (1, string), `close` (2, bool)
- `ReportARGiftRes` — `result` (1, Result)
- `ReportBlockChannelReq` — `cid` (1, string)
- `ReportBlockChannelRes` — `result` (1, Result)
- `ReportCallbackReq` — `cid` (1, string), `punish_uid` (2, int64), `bgi_call_back` (3, BgiCallback)
- `ReportCallbackRes` — `result` (1, Result)
- `ReportKTVStatusReq` — `cid` (1, string), `is_open` (2, bool)
- `ReportKTVStatusRes` — `result` (1, Result)
- `ReportVideoStatusReq` — `cid` (1, string), `is_open` (2, bool), `reason` (4, ReportVideoStatusReq$Reason), `transcode_list` (5, TranscodeList), `is_paid_show` (6, bool), `paid_show_conf` (7, ConfigInfo)
- `ReportVideoStatusRes` — `result` (1, Result)
- `ResetUserFromBlackListReq` — `cid` (1, string), `uid` (2, int64)
- `ResetUserFromBlackListRes` — `result` (1, Result)
- `SelectJoinMicQueueReq` — `cid` (1, string), `join_uid` (3, int64)
- `SelectJoinMicQueueRes` — `result` (1, Result)
- `SendAmongUsInviteMsgReq` — `cseq` (1, string), `cid` (2, string), `invite_msg_type` (3, int32)
- `SendAmongUsInviteMsgRes` — `result` (1, Result)
- `SendDIYPushReq` — `text` (1, string), `cid` (2, string)
- `SendDIYPushRes` — `result` (1, Result)
- `SendFamilyCallMsgReq` — `to_fid` (1, string), `cseq` (2, string), `section` (3, IMMsgSection), `nick` (4, string), `avatar` (5, string)
- `SendFamilyCallMsgRes` — `result` (1, Result), `msg` (10, IMMsgItem)
- `SendFamilyCreateTogetherInviteReq` — `f178678id` (1, string), `to_uid` (2, int64)
- `SendFamilyCreateTogetherInviteRes` — `result` (1, Result), `freeze_remain_sec` (10, int64), `other_family_name` (11, string)
- `SendMsgReq` — `to_uid` (1, int64), `to_cid` (2, string), `cseq` (3, string), `sections` (4, IMMsgSection[]), `nick` (5, string), `avatar` (6, string), `to_uids` (7, int64[]), `source` (8, string), `robotIns` (9, RobotIns), `ack_msg_id` (10, string)
- `SendMsgRes` — `result` (1, Result), `msg` (10, IMMsgItem)
- `ServerLeaveReq` — `uid` (1, int64), `cid` (2, string), `leaveReason` (3, int32), `only_clean_inroom` (4, bool)
- `ServerLeaveRes` — `result` (1, Result)
- `SetBackgroundReq` — `cid` (1, string), `f178680id` (2, int32)
- `SetBackgroundRes` — `result` (1, Result), `background` (10, Background)
- `SetChannelBGIMGReq` — `img` (1, string), `is_default` (2, bool), `cid` (3, string)
- `SetChannelBGIMGRes` — `result` (1, Result)
- `SetEnterInfoReq` — `del` (1, bool), `cid` (2, string), `info` (3, TransEnterInfo)
- `SetEnterInfoRes` — `result` (1, Result)
- `SetFakeOnlineNumReq` — `num` (1, int64), `cid` (2, string), `endTimestamp` (3, int64), `pid` (4, string), `delta` (5, int64)
- `SetFakeOnlineNumRes` — `result` (1, Result)
- `SetFreeSeatCountReq` — `cid` (1, string), `free_seat_count` (2, int64)
- `SetFreeSeatCountRes` — `result` (1, Result)
- `SetGameMsgEntryReq` — `cid` (1, string), `open` (2, bool)
- `SetGameMsgEntryRes` — `result` (1, Result)
- `SetJoinMicConfigReq` — `open` (1, bool), `price` (2, int64)
- `SetJoinMicConfigRes` — `result` (1, Result)
- `SetLightEffectReq` — `cid` (1, string), `affect` (2, string)
- `SetLightEffectRes` — `result` (1, Result)
- `SetMicReq` — `cid` (1, string), `mic_ban` (2, int32), `mic_close` (3, int32), `uid` (4, int64), `seat` (5, int32)
- `SetMicRes` — `result` (1, Result), `cid` (10, string), `mic_ban` (11, int32), `mic_close` (12, int32), `uid` (13, int64), `seat` (14, int32)
- `SetPartyBackgroundReq` — `cid` (1, string), `f178682id` (2, int32)
- `SetPartyBackgroundRes` — `result` (1, Result), `background` (10, Background)
- `SetRemarkReq` — `cid` (1, string), `remark` (2, string)
- `SetRemarkRes` — `result` (1, Result)
- `SetRoleReq` — `cid` (1, string), `uid` (2, int64), `role` (3, int32), `owner` (4, int64), `source` (10, string)
- `SetRoleRes` — `result` (1, Result), `cid` (2, string), `uid` (3, int64), `set_id` (10, string)
- `SetSeatCountReq` — `cid` (1, string), `seat_count` (2, int64)
- `SetSeatCountRes` — `result` (1, Result)
- `SetSeatPatternReq` — `cid` (1, string), `seat_pattern` (2, int32)
- `SetSeatPatternRes` — `result` (1, Result)
- `SetUserToBlackListReq` — `cid` (1, string), `uid` (2, int64)
- `SetUserToBlackListRes` — `result` (1, Result)
- `SetVideoReq` — `cid` (1, string), `video_ban` (2, int32), `video_close` (3, int32), `uid` (4, int64), `seat` (5, int32)
- `SetVideoRes` — `result` (1, Result)
- `SitdownReq` — `cid` (1, string), `seat` (2, int32)
- `SitdownRes` — `result` (1, Result), `seat` (10, int32), `forbid_age` (11, bool)
- `SitdownApplyReq` — `cid` (1, string)
- `SitdownApplyRes` — `result` (1, Result)
- `SitdownPlzReq` — `cid` (1, string), `uid` (2, int64), `seat` (3, int32)
- `SitdownPlzRes` — `result` (1, Result)
- `StandupReq` — `cid` (1, string), `uid` (2, int64)
- `StandupRes` — `result` (1, Result)
- `StartGameReq` — `cid` (1, string)
- `StartGameRes` — `result` (1, Result)
- `StartRoomPkReq` — `cids` (1, string[])
- `StartRoomPkRes` — `result` (1, Result)
- `StartShowPageReq` — `type` (1, int32), `channel_cid` (2, string)
- `StartShowPageRes` — `result` (1, Result), `permit_multivideo` (10, bool), `permit_radio_audio` (11, bool), `permit_radio_video` (12, bool), `permit_chat` (13, bool), `max_channel_count` (14, int32), `cid` (15, string), `max_show_channel_count` (16, int32), `cover_video` (17, string), `cover_video_img` (18, string), `is_cover_audit` (19, bool), `mod_cname_limit_time` (20, int32), `only_live` (21, bool), `permit_share_screen` (22, bool), `tabs` (23, int32[]), `room_avatar` (24, string), `room_avatar_3d_party` (25, string), `room_avatar_25d` (26, string), `chat_seat_patterns` (27, int64[]), `chat_current_seat_pattern` (28, int64), `usable_seat_patterns` (29, SeatPatternInfo[]), `current_seat_patterns` (30, SeatPatternInfo[]), `paid_show_steps` (31, StepsConf)
- `SwitchPickMeBgReq` — `enable_universal_bg` (1, bool)
- `SwitchPickMeBgRes` — `result` (1, Result)
- `SwitchSeatSvipStyleReq` — `cid` (1, string), `enable` (2, bool)
- `SwitchSeatSvipStyleRes` — `result` (1, Result)
- `UpdateChannelWhiteListReq` — `cid` (1, string), `uid` (2, int64), `is_del` (3, bool)
- `UpdateChannelWhiteListRes` — `result` (1, Result)

### `net.ihago.channel.srv.paidshow` — Paidshow

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetActivityPage | `channel.srv.paidshow.get_activity_page` | `GetActivityPageReq.java` | `GetActivityPageRes.java` | `?` |
| GetConfig | `channel.srv.paidshow.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetPaidStatus | `channel.srv.paidshow.get_paid_status` | `GetPaidStatusReq.java` | `GetPaidStatusRes.java` | `?` |
| GetPermit | `channel.srv.paidshow.get_permit` | `GetPermitReq.java` | `GetPermitRes.java` | `?` |
| GetRankInviteLimit | `channel.srv.paidshow.get_rank_invite_limit` | `GetRankInviteLimitReq.java` | `GetRankInviteLimitRes.java` | `?` |
| PayJoinMic | `channel.srv.paidshow.pay_join_mic` | `PayJoinMicReq.java` | `PayJoinMicRes.java` | `?` |
| PayTicket | `channel.srv.paidshow.pay_ticket` | `PayTicketReq.java` | `PayTicketRes.java` | `?` |
| SetConfig | `channel.srv.paidshow.set_config` | `SetConfigReq.java` | `SetConfigRes.java` | `?` |
| StartPaidShow | `channel.srv.paidshow.start_paid_show` | `StartPaidShowReq.java` | `StartPaidShowRes.java` | `?` |

- `GetActivityPageReq` — `page` (1, Page)
- `GetActivityPageRes` — `result` (1, Result), `page` (2, Page), `items` (10, ActivityPageItem[])
- `GetConfigReq` — `cid` (1, string)
- `GetConfigRes` — `result` (1, Result), `config_info` (10, ConfigInfo)
- `GetPaidStatusReq` — `cid` (1, string)
- `GetPaidStatusRes` — `result` (1, Result), `status` (10, PaidStatus)
- `GetPermitRes` — `result` (1, Result), `steps` (10, StepsConf), `config_info` (11, ConfigInfo)
- `GetRankInviteLimitReq` — `cid` (1, string), `uid` (2, int64)
- `GetRankInviteLimitRes` — `result` (1, Result), `can_invite` (10, bool)
- `PayJoinMicReq` — `cid` (1, string), `anchor` (2, int64), `fee` (3, int64)
- `PayJoinMicRes` — `result` (1, Result)
- `PayTicketReq` — `cid` (1, string), `ticket` (2, int64)
- `PayTicketRes` — `result` (1, Result), `ticket` (10, int64)
- `SetConfigReq` — `cid` (1, string), `config_info` (2, ConfigInfo)
- `SetConfigRes` — `result` (1, Result)
- `StartPaidShowReq` — `cid` (1, string), `uid` (2, int64), `config_info` (3, ConfigInfo)
- `StartPaidShowRes` — `result` (1, Result)

### `net.ihago.channel.srv.robot` — Robot

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddRobot | `channel.srv.robot.add_robot` | `AddRobotReq.java` | `AddRobotRes.java` | `?` |
| GetConfig | `channel.srv.robot.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetRobotInsList | `channel.srv.robot.get_robot_ins_list` | `GetRobotInsListReq.java` | `GetRobotInsListRes.java` | `?` |
| GetRobotTemplates | `channel.srv.robot.get_robot_templates` | `GetRobotTemplatesReq.java` | `GetRobotTemplatesRes.java` | `?` |

- `AddRobotReq` — `tid` (1, string), `ttype` (2, string), `cid` (3, string), `name` (4, string), `desc` (5, string), `avatar` (6, string)
- `AddRobotRes` — `result` (1, Result)
- `GetConfigReq` — `uid` (1, int64), `cid` (2, string)
- `GetConfigRes` — `result` (1, Result), `entrance_gray` (10, bool), `max_robots` (11, int32), `robotUid` (12, int64)
- `GetRobotInsListReq` — `cid` (1, string)
- `GetRobotInsListRes` — `result` (1, Result), `robotInses` (10, RobotIns[])
- `GetRobotTemplatesReq` — `cid` (1, string)
- `GetRobotTemplatesRes` — `result` (1, Result), `robotTemplates` (10, RobotTemplate[])

### `net.ihago.channel.srv.roompk` — Roompk

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Accept | `channel.srv.roompk.accept` | `AcceptReq.java` | `AcceptRes.java` | `?` |
| AcceptSurrender | `channel.srv.roompk.accept_surrender` | `AcceptSurrenderReq.java` | `AcceptSurrenderRes.java` | `?` |
| CancelInvite | `channel.srv.roompk.cancel_invite` | `CancelInviteReq.java` | `CancelInviteRes.java` | `?` |
| CancelMatch | `channel.srv.roompk.cancel_match` | `CancelMatchReq.java` | `CancelMatchRes.java` | `?` |
| GetConfig | `channel.srv.roompk.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetEntry | `channel.srv.roompk.get_entry` | `GetEntryReq.java` | `GetEntryRes.java` | `?` |
| GetStatus | `channel.srv.roompk.get_status` | `GetStatusReq.java` | `GetStatusRes.java` | `?` |
| Invite | `channel.srv.roompk.invite` | `InviteReq.java` | `InviteRes.java` | `?` |
| InviteList | `channel.srv.roompk.invite_list` | `InviteListReq.java` | `InviteListRes.java` | `?` |
| Join | `channel.srv.roompk.join` | `JoinReq.java` | `JoinRes.java` | `?` |
| Match | `channel.srv.roompk.match` | `MatchReq.java` | `MatchRes.java` | `?` |
| Reject | `channel.srv.roompk.reject` | `RejectReq.java` | `RejectRes.java` | `?` |
| RejectSurrender | `channel.srv.roompk.reject_surrender` | `RejectSurrenderReq.java` | `RejectSurrenderRes.java` | `?` |
| SearchChannel | `channel.srv.roompk.search_channel` | `SearchChannelReq.java` | `SearchChannelRes.java` | `?` |
| SearchUser | `channel.srv.roompk.search_user` | `SearchUserReq.java` | `SearchUserRes.java` | `?` |
| SetMatchInviteSwitch | `channel.srv.roompk.set_match_invite_switch` | `SetMatchInviteSwitchReq.java` | `SetMatchInviteSwitchRes.java` | `?` |
| Surrender | `channel.srv.roompk.surrender` | `SurrenderReq.java` | `SurrenderRes.java` | `?` |

- `AcceptReq` — `invite_id` (1, string)
- `AcceptRes` — `result` (1, Result)
- `AcceptSurrenderReq` — `surrender_id` (10, string), `cid` (11, string)
- `AcceptSurrenderRes` — `result` (1, Result)
- `CancelInviteReq` — `invite_id` (1, string)
- `CancelInviteRes` — `result` (1, Result)
- `CancelMatchReq` — `cid` (1, string), `match_id` (2, string)
- `CancelMatchRes` — `result` (1, Result)
- `GetConfigRes` — `result` (1, Result), `match_entry` (10, MatchEntry), `punish_text` (11, PunishText[]), `invite_seconds` (12, int32), `pk_seconds` (13, int32), `surrender_seconds` (14, int32), `match_seconds` (15, int32), `match_invite_switch` (16, MatchInviteSwitch)
- `GetEntryReq` — `cid` (1, string)
- `GetEntryRes` — `result` (1, Result), `show` (10, bool)
- `GetStatusRes` — `result` (1, Result), `status` (10, Status), `play_again_status` (13, PlayAgainStatus)
- `InviteReq` — `cid` (1, string), `to_uid` (2, int64), `mode` (3, int32), `source` (4, string), `punish_id` (10, string), `play_again` (20, bool), `play_again_cid` (21, string), `pk_duration` (22, int64), `to_cid` (23, string), `custom_punish_msg` (24, string)
- `InviteRes` — `result` (1, Result), `invite_id` (10, string)
- `InviteListReq` — `cid` (1, string), `mode` (2, int32), `source` (3, string), `page` (4, Page)
- `InviteListRes` — `result` (1, Result), `uids` (10, int64[]), `page` (11, Page)
- `JoinRes` — `result` (1, Result), `score` (10, int64)
- `MatchReq` — `cid` (1, string), `mode` (2, int32), `source` (3, string), `punish_id` (10, string), `pk_duration` (11, int64), `custom_punish_msg` (12, string)
- `MatchRes` — `result` (1, Result), `match_id` (10, string)
- `RejectReq` — `invite_id` (1, string)
- `RejectRes` — `result` (1, Result)
- `RejectSurrenderReq` — `surrender_id` (10, string), `cid` (11, string)
- `RejectSurrenderRes` — `result` (1, Result)
- `SearchChannelReq` — `page` (1, Page), `keyword` (2, string)
- `SearchChannelRes` — `result` (1, Result), `page` (10, Page), `infos` (11, ChannelInfo[])
- `SearchUserReq` — `page` (1, Page), `keyword` (2, string)
- `SearchUserRes` — `result` (1, Result), `page` (10, Page), `infos` (11, UserInfo[])
- `SetMatchInviteSwitchReq` — `do_not_accept` (1, bool), `ignore_all_invite` (2, bool)
- `SetMatchInviteSwitchRes` — `result` (1, Result)
- `SurrenderReq` — `pk_id` (1, string), `cid` (2, string)
- `SurrenderRes` — `result` (1, Result), `surrender_id` (10, string)

### `net.ihago.channel.srv.secretcall` — Secretcall

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AcceptInvite | `channel.srv.secretcall.accept_invite` | `AcceptInviteReq.java` | `AcceptInviteRes.java` | `?` |
| CancelMatch | `channel.srv.secretcall.cancel_match` | `CancelMatchReq.java` | `CancelMatchRes.java` | `?` |
| EndCall | `channel.srv.secretcall.end_call` | `EndCallReq.java` | `EndCallRes.java` | `?` |
| Match | `channel.srv.secretcall.match` | `MatchReq.java` | `MatchRes.java` | `?` |
| RefuseInvite | `channel.srv.secretcall.refuse_invite` | `RefuseInviteReq.java` | `RefuseInviteRes.java` | `?` |
| ReportUsersForEnt | `channel.srv.secretcall.report_users_for_ent` | `ReportUsersForEntReq.java` | `ReportUsersForEntRes.java` | `?` |

- `AcceptInviteReq` — `inviter_match_id` (1, string), `match_id` (2, string), `inviter` (3, int64), `invite_type` (4, int32)
- `AcceptInviteRes` — `result` (1, Result)
- `CancelMatchReq` — `match_id` (1, string)
- `CancelMatchRes` — `result` (1, Result)
- `EndCallReq` — `sid` (1, string)
- `EndCallRes` — `result` (1, Result)
- `MatchReq` — `match_sex` (1, int32), `seq_id` (2, string)
- `MatchRes` — `result` (1, Result), `online_avatars` (10, string[]), `heart_beat_interval` (11, int64), `match_id` (12, string)
- `RefuseInviteReq` — `inviter_match_id` (1, string)
- `RefuseInviteRes` — `result` (1, Result)
- `ReportUsersForEntRes` — `result` (1, Result)

### `net.ihago.channel.srv.share` — Share

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Continue | `channel.srv.share.continue` | `ContinueReq.java` | `ContinueRes.java` | `?` |
| GetStatus | `channel.srv.share.get_status` | `GetStatusReq.java` | `GetStatusRes.java` | `?` |
| Pause | `channel.srv.share.pause` | `PauseReq.java` | `PauseRes.java` | `?` |
| Start | `channel.srv.share.start` | `StartReq.java` | `StartRes.java` | `?` |
| Stop | `channel.srv.share.stop` | `StopReq.java` | `StopRes.java` | `?` |

- `ContinueReq` — `cid` (1, string)
- `ContinueRes` — `result` (1, Result), `share_id` (10, string)
- `GetStatusReq` — `cid` (1, string)
- `GetStatusRes` — `result` (1, Result), `status` (10, int32), `sharer_uid` (11, int64), `share_id` (12, string)
- `PauseReq` — `cid` (1, string)
- `PauseRes` — `result` (1, Result)
- `StartReq` — `cid` (1, string), `room_avatar` (2, string)
- `StartRes` — `result` (1, Result), `share_id` (10, string)
- `StopReq` — `cid` (1, string)
- `StopRes` — `result` (1, Result)

### `net.ihago.channel.srv.teamBattle` — Team

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CancleChallenge | `channel.srv.teambattle.cancle_challenge` | `CancleChallengeReq.java` | `CancleChallengeRes.java` | `?` |
| CreateTeam | `channel.srv.teambattle.create_team` | `CreateTeamReq.java` | `CreateTeamRes.java` | `?` |
| ExitGameResultPage | `channel.srv.teambattle.exit_game_result_page` | `ExitGameResultPageReq.java` | `ExitGameResultPageRes.java` | `?` |
| GameInvite | `channel.srv.teambattle.game_invite` | `GameInviteReq.java` | `GameInviteRes.java` | `?` |
| GetChallengeConfig | `channel.srv.teambattle.get_challenge_config` | `GetChallengeConfigReq.java` | `GetChallengeConfigRes.java` | `?` |
| GetChannelTeamNum | `channel.srv.teambattle.get_channel_team_num` | `GetChannelTeamNumReq.java` | `GetChannelTeamNumRes.java` | `?` |
| GetChannelTeams | `channel.srv.teambattle.get_channel_teams` | `GetChannelTeamsReq.java` | `GetChannelTeamsRes.java` | `?` |
| GetIndieGameList | `channel.srv.teambattle.get_indie_game_list` | `GetIndieGameListReq.java` | `GetIndieGameListRes.java` | `?` |
| GetRankFirstPerson | `channel.srv.teambattle.get_rank_first_person` | `GetRankFirstPersonReq.java` | `GetRankFirstPersonRes.java` | `?` |
| GetTeamBattleAB | `channel.srv.teambattle.get_team_battle_ab` | `GetTeamBattleABReq.java` | `GetTeamBattleABRes.java` | `?` |
| GetTeamGameFromReconnect | `channel.srv.teambattle.get_team_game_from_reconnect` | `GetTeamGameFromReconnectReq.java` | `GetTeamGameFromReconnectRes.java` | `?` |
| GetUserRankScoreYesterday | `channel.srv.teambattle.get_user_rank_score_yesterday` | `GetUserRankScoreYesterdayReq.java` | `GetUserRankScoreYesterdayRes.java` | `?` |
| JoinTeam | `channel.srv.teambattle.join_team` | `JoinTeamReq.java` | `JoinTeamRes.java` | `?` |
| MakeChallenge | `channel.srv.teambattle.make_challenge` | `MakeChallengeReq.java` | `MakeChallengeRes.java` | `?` |
| QuitTeam | `channel.srv.teambattle.quit_team` | `QuitTeamReq.java` | `QuitTeamRes.java` | `?` |
| ReportChallengerStatus | `channel.srv.teambattle.report_challenger_status` | `ReportChallengerStatusReq.java` | `ReportChallengerStatusRes.java` | `?` |
| RequestChallenge | `channel.srv.teambattle.request_challenge` | `RequestChallengeReq.java` | `RequestChallengeRes.java` | `?` |
| SendWinStreakCard | `channel.srv.teambattle.send_win_streak_card` | `SendWinStreakCardReq.java` | `SendWinStreakCardRes.java` | `?` |

- `CancleChallengeReq` — `cid` (1, string), `teamId` (2, string)
- `CancleChallengeRes` — `result` (1, Result)
- `CreateTeamReq` — `uid` (1, int64), `gameID` (2, string), `gameName` (3, string), `icon` (4, string), `cid` (5, string), `template` (6, int32), `gameVersion` (7, int64)
- `CreateTeamRes` — `result` (1, Result), `tableNum` (10, int32), `teamID` (11, string)
- `ExitGameResultPageReq` — `uids` (1, int64[]), `exitUid` (2, int64), `roomId` (3, string)
- `ExitGameResultPageRes` — `result` (1, Result)
- `GameInviteReq` — `indieGame` (1, InviteGameInfo)
- `GameInviteRes` — `result` (1, Result), `gameInvite` (2, GameInvite)
- `GetChallengeConfigRes` — `result` (1, Result), `winstreakConfs` (2, int32[])
- `GetChannelTeamNumReq` — `cid` (1, string)
- `GetChannelTeamNumRes` — `result` (1, Result), `num` (2, int64)
- `GetChannelTeamsReq` — `cid` (1, string)
- `GetChannelTeamsRes` — `result` (1, Result), `teamInfos` (2, TeamInfo[]), `clgInfos` (3, ChallengeInfo[])
- `GetIndieGameListRes` — `result` (1, Result), `games` (2, InviteGameInfo[])
- `GetRankFirstPersonReq` — `cid` (1, string)
- `GetRankFirstPersonRes` — `result` (1, Result)
- `GetTeamBattleABReq` — `mUid` (1, int64)
- `GetTeamBattleABRes` — `result` (1, Result), `isShow` (2, bool)
- `GetTeamGameFromReconnectReq` — `gameId` (1, string)
- `GetTeamGameFromReconnectRes` — `result` (1, Result), `notify` (2, TeamNotify)
- `GetUserRankScoreYesterdayReq` — `dayStr` (1, string), `rankType` (2, RankType)
- `GetUserRankScoreYesterdayRes` — `result` (1, Result), `rank` (2, int64), `score` (3, int64), `firstAvatar` (4, string), `firstNick` (5, string), `firstUid` (6, int64)
- `JoinTeamReq` — `uid` (1, int64), `teamID` (2, string), `cid` (3, string), `gameVersion` (4, int64)
- `JoinTeamRes` — `result` (1, Result)
- `MakeChallengeReq` — `challengeConf` (1, int32), `cid` (2, string), `gid` (3, string[]), `gVer` (4, int64)
- `MakeChallengeRes` — `result` (1, Result)
- `QuitTeamReq` — `uid` (1, int64), `teamID` (2, string), `cid` (3, string)
- `QuitTeamRes` — `result` (1, Result)
- `ReportChallengerStatusReq` — `teamID` (1, string), `gameID` (2, string), `uID` (3, int64), `cID` (4, string)
- `ReportChallengerStatusRes` — `result` (1, Result)
- `RequestChallengeReq` — `teamID` (1, string), `gameVerInfos` (2, GameVerInfo[]), `cID` (3, string), `deferUID` (4, int64)
- `RequestChallengeRes` — `result` (1, Result)
- `SendWinStreakCardReq` — `cid` (1, string), `uid` (2, int64)
- `SendWinStreakCardRes` — `result` (1, Result)

### `net.ihago.channel.srv.themeroom` — Themeroom

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ActiveCoThemeTask | `channel.srv.themeroom.active_co_theme_task` | `ActiveCoThemeTaskReq.java` | `ActiveCoThemeTaskRes.java` | `?` |
| CloseTheme | `channel.srv.themeroom.close_theme` | `CloseThemeReq.java` | `CloseThemeRes.java` | `?` |
| GetEmojiTaskStatus | `channel.srv.themeroom.get_emoji_task_status` | `GetEmojiTaskStatusReq.java` | `GetEmojiTaskStatusRes.java` | `?` |
| GetRoomConfig | `channel.srv.themeroom.get_room_config` | `GetRoomConfigReq.java` | `GetRoomConfigRes.java` | `?` |
| GetRoomInfo | `channel.srv.themeroom.get_room_info` | `GetRoomInfoReq.java` | `GetRoomInfoRes.java` | `?` |
| GetRoomList | `channel.srv.themeroom.get_room_list` | `GetRoomListReq.java` | `GetRoomListRes.java` | `?` |
| GetThemeCnts | `channel.srv.themeroom.get_theme_cnts` | `GetThemeCntsReq.java` | `GetThemeCntsRes.java` | `?` |
| GetThemeConfig | `channel.srv.themeroom.get_theme_config` | `GetThemeConfigReq.java` | `GetThemeConfigRes.java` | `?` |
| OpenTheme | `channel.srv.themeroom.open_theme` | `OpenThemeReq.java` | `OpenThemeRes.java` | `?` |
| UpdateThemeOwner | `channel.srv.themeroom.update_theme_owner` | `UpdateThemeOwnerReq.java` | `UpdateThemeOwnerRes.java` | `?` |

- `ActiveCoThemeTaskReq` — `theme_id` (1, int32), `req_type` (2, int32)
- `ActiveCoThemeTaskRes` — `result` (1, Result)
- `CloseThemeReq` — `theme_id` (1, int32)
- `CloseThemeRes` — `result` (1, Result)
- `GetEmojiTaskStatusReq` — `tab_id` (1, int64)
- `GetEmojiTaskStatusRes` — `result` (1, Result), `status` (11, EmojiTaskStatus)
- `GetRoomConfigRes` — `result` (1, Result), `has_theme_privilege` (10, bool)
- `GetRoomInfoRes` — `result` (1, Result), `upgrade_data` (10, UpgradeData), `is_in_notify_time` (11, bool), `entrance_url` (12, string), `jump_url` (13, string), `theme_open_task` (21, ThemeOpenTask)
- `GetRoomListReq` — `page` (1, Page), `is_home_page` (10, bool)
- `GetRoomListRes` — `result` (1, Result), `page` (2, Page), `room_resources` (10, RoomResource[]), `room_items` (11, RoomItem[])
- `GetThemeCntsReq` — `theme_ids` (1, int32[])
- `GetThemeCntsRes` — `result` (1, Result), `left_counts` (11, int64[]), `cnt_add_last_time` (13, int64), `theme_cnt_infos` (21, ThemeCntInfo[])
- `GetThemeConfigReq` — `ret_theme_cnts` (1, bool)
- `GetThemeConfigRes` — `result` (1, Result), `theme_infos` (10, ThemeInfo[]), `theme_levels` (11, ThemeLevel[]), `left_counts` (12, int64[]), `cnt_add_last_time` (13, int64), `theme_progresses` (14, ThemeProgress[]), `theme_cnt_infos` (21, ThemeCntInfo[]), `co_theme_entrance_conf` (31, CoThemeEntranceConf), `co_theme_infos` (41, CoThemeInfo[])
- `OpenThemeReq` — `theme_id` (1, int32)
- `OpenThemeRes` — `result` (1, Result)
- `UpdateThemeOwnerReq` — `cid` (1, string), `new_owner` (2, int64)
- `UpdateThemeOwnerRes` — `result` (1, Result)

## Known evidence

resolve/enter/send, card, people and seats are **proven** live; see [coverage](../coverage.md) and [party](../party.md).

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
