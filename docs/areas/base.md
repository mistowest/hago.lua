# Area `base`

[← index](INDEX.md)

**235** classes under `sources/net/ihago/base` · **20** services · **67** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.base.api.accessrecords` | AccessRecords | 4 |
| `net.ihago.base.api.aggregate` | Aggregate | 1 |
| `net.ihago.base.api.cwidget` | CWidget | 4 |
| `net.ihago.base.api.entry` | Entry | 4 |
| `net.ihago.base.api.redpoint` | Redpoint | 2 |
| `net.ihago.base.api.subaccount` | SubAccount | 7 |
| `net.ihago.base.api.thirdpartyuserprofile` | Thirdpartyuserprofile | 10 |
| `net.ihago.base.api.translate` | Translate | 1 |
| `net.ihago.base.api.uaas` | UaasV3 | 2 |
| `net.ihago.base.srv.addrlist` | Addrlist | 2 |
| `net.ihago.base.srv.apigateway` | Apigateway | 4 |
| `net.ihago.base.srv.elastic` | Elastic | 2 |
| `net.ihago.base.srv.internalinvite` | Internalinvite | 4 |
| `net.ihago.base.srv.iplocation` | IPLocation | 2 |
| `net.ihago.base.srv.pubsubgroup` | Pubsubgroup | 5 |
| `net.ihago.base.srv.questionnaire` | Question | 4 |
| `net.ihago.base.srv.splash` | Splash | 1 |
| `net.ihago.base.srv.strategy` | Strategy | 4 |
| `net.ihago.base.srv.switchs` | SwitchService | 2 |
| `net.ihago.base.srv.ualbum` | Ualbum | 2 |

## Routes and messages

### `net.ihago.base.api.accessrecords` — AccessRecords

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AccessUserHomePage | `base.api.accessrecords.access_user_home_page` | `AccessUserHomePageReq.java` | `AccessUserHomePageRsp.java` | `?` |
| GetPkGameInfo | `base.api.accessrecords.get_pk_game_info` | `GetPkGameInfoReq.java` | `GetPkGameInfoRsp.java` | `?` |
| GetUserHomePageAccessRecords | `base.api.accessrecords.get_user_home_page_access_records` | `GetUserHomePageAccessRecordsReq.java` | `GetUserHomePageAccessRecordsRsp.java` | `?` |
| ToolDelTodayAccessRecords | `base.api.accessrecords.tool_del_today_access_records` | `ToolDelTodayAccessRecordsReq.java` | `ToolDelTodayAccessRecordsRsp.java` | `?` |

- `AccessUserHomePageReq` — `visit_uid` (1, int64), `page` (2, EPage)
- `AccessUserHomePageRsp` — `result` (1, Result)
- `GetPkGameInfoReq` — `pk_uid` (1, int64)
- `GetPkGameInfoRsp` — `result` (1, Result), `game_id` (2, string)
- `GetUserHomePageAccessRecordsReq` — `page` (1, Page), `start_time` (2, int64)
- `GetUserHomePageAccessRecordsRsp` — `result` (1, Result), `page` (2, Page), `start_time` (3, int64), `items` (4, AccessInfo[])
- `ToolDelTodayAccessRecordsRsp` — `result` (1, Result)

### `net.ihago.base.api.aggregate` — Aggregate

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AggregateGet | `base.api.aggregate.aggregate_get` | `AggregateGetReq.java` | `AggregateGetRsp.java` | `?` |

- `AggregateGetReq` — `requests` (1, Req[])
- `AggregateGetRsp` — `result` (1, Result), `responses` (2, Rsp[])

### `net.ihago.base.api.cwidget` — CWidget

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddWidget | `base.api.cwidget.add_widget` | `AddWidgetReq.java` | `AddWidgetRes.java` | `?` |
| DelWidget | `base.api.cwidget.del_widget` | `DelWidgetReq.java` | `DelWidgetRes.java` | `?` |
| GetWidgetConfig | `base.api.cwidget.get_widget_config` | `GetWidgetConfigReq.java` | `GetWidgetConfigRes.java` | `?` |
| GetWidgetData | `base.api.cwidget.get_widget_data` | `GetWidgetDataReq.java` | `GetWidgetDataRes.java` | `?` |

- `AddWidgetReq` — `uid` (1, int64), `widget_type` (2, int32)
- `AddWidgetRes` — `result` (1, Result), `widget_data` (11, WidgetData)
- `DelWidgetReq` — `uid` (1, int64), `widget_type` (2, int32)
- `DelWidgetRes` — `result` (1, Result)
- `GetWidgetConfigRes` — `result` (1, Result), `widget_config_list` (11, WidgetConfig[])
- `GetWidgetDataReq` — `uid` (1, int64), `widget_type_list` (2, int32[])
- `GetWidgetDataRes` — `result` (1, Result), `widget_list` (11, WidgetData[])

### `net.ihago.base.api.entry` — Entry

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Expose | `base.api.entry.expose` | `ExposeReq.java` | `ExposeRes.java` | `?` |
| Get | `base.api.entry.get` | `GetReq.java` | `GetRes.java` | `?` |
| GetH5List | `base.api.entry.get_h5_list` | `GetH5ListReq.java` | `GetH5ListRes.java` | `?` |
| GetPopControlConf | `base.api.entry.get_pop_control_conf` | `GetPopControlConfReq.java` | `GetPopControlConfRes.java` | `?` |

- `ExposeReq` — `list` (1, ExposeItem[]), `seq` (2, string)
- `ExposeRes` — `result` (1, Result)
- `GetReq` — `f178592t` (1, int32[])
- `GetRes` — `result` (1, Result), `entries` (20, EntryConf[])
- `GetH5ListReq` — `f178590t` (1, int32[])
- `GetH5ListRes` — `result` (1, Result), `list` (11, H5EntryConf[])
- `GetPopControlConfRes` — `result` (1, Result), `control_info` (10, PopControlInfo[]), `pop_limit_by_scene` (11, PopLimit[]), `pop_limit_by_pop_type` (12, PopLimit[]), `pop_limit_by_priority` (13, PopLimit[])

### `net.ihago.base.api.redpoint` — Redpoint

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetBBSRedPoints | `base.api.redpoint.get_bbs_red_points` | `GetBBSRedPointsReq.java` | `GetBBSRedPointsRsp.java` | `?` |
| PullFollowActiveRoom | `base.api.redpoint.pull_follow_active_room` | — | — | `?` |

- `GetBBSRedPointsReq` — `timestamp` (1, int64), `cid` (2, string)
- `GetBBSRedPointsRsp` — `result` (1, Result), `post_count` (2, int64), `reply_count` (3, int64)

### `net.ihago.base.api.subaccount` — SubAccount

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetSAInfo | `base.api.subaccount.batch_get_sa_info` | `BatchGetSAInfoReq.java` | — | `?` |
| DoNotDisturb | `base.api.subaccount.do_not_disturb` | `DoNotDisturbReq.java` | `DoNotDisturbRes.java` | `?` |
| GetMySubAccountInfo | `base.api.subaccount.get_my_sub_account_info` | `GetMySubAccountInfoReq.java` | — | `?` |
| GetMySubAccounts | `base.api.subaccount.get_my_sub_accounts` | `GetMySubAccountsReq.java` | — | `?` |
| GetSAInfo | `base.api.subaccount.get_sa_info` | `GetSAInfoReq.java` | — | `?` |
| Sub | `base.api.subaccount.sub` | `SubReq.java` | — | `?` |
| UnSub | `base.api.subaccount.un_sub` | `UnSubReq.java` | — | `?` |

- `BatchGetSAInfoReq` — `sub_account_ids` (1, string[])
- `DoNotDisturbReq` — `sub_account_id` (1, string), `notify` (2, bool)
- `DoNotDisturbRes` — `result` (1, Result)
- `GetMySubAccountInfoReq` — `owner_id` (1, string)
- `GetSAInfoReq` — `sub_account_id` (1, string)
- `SubReq` — `sub_account_id` (1, string)
- `UnSubReq` — `sub_account_id` (1, string)

### `net.ihago.base.api.thirdpartyuserprofile` — Thirdpartyuserprofile

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AdminBatchGetUserTPInfos | `base.api.thirdpartyuserprofile.admin_batch_get_user_tp_infos` | `AdminBatchGetUserTPInfosReq.java` | — | `?` |
| AdminGetUserTPInfo | `base.api.thirdpartyuserprofile.admin_get_user_tp_info` | `AdminGetUserTPInfoReq.java` | — | `?` |
| BatchGetTPInfo | `base.api.thirdpartyuserprofile.batch_get_tp_info` | `BatchGetTPInfoReq.java` | — | `?` |
| BatchGetUserPhone | `base.api.thirdpartyuserprofile.batch_get_user_phone` | `BatchGetUserPhoneReq.java` | — | `?` |
| GetUserLinkedPhones | `base.api.thirdpartyuserprofile.get_user_linked_phones` | `GetUserLinkedPhonesReq.java` | — | `?` |
| QueryUserCollections | `base.api.thirdpartyuserprofile.query_user_collections` | `QueryUserCollectionsReq.java` | — | `?` |
| SendSmsForUserInfo | `base.api.thirdpartyuserprofile.send_sms_for_user_info` | `SendSmsForUserInfoReq.java` | — | `?` |
| UpdateGoogleToken | `base.api.thirdpartyuserprofile.update_google_token` | `UpdateGoogleTokenReq.java` | — | `?` |
| UpdateTPInfo | `base.api.thirdpartyuserprofile.update_tp_info` | `UpdateTPReq.java` | — | `?` |
| VerifyUserInfo | `base.api.thirdpartyuserprofile.verify_user_info` | `VerifyUserInfoReq.java` | — | `?` |

- `AdminBatchGetUserTPInfosReq` — `val` (1, string)
- `AdminGetUserTPInfoReq` — `admin_uid` (1, string), `uid` (2, int64), `open_id` (3, string), `open_source` (4, int32), `fields` (5, string[])
- `BatchGetTPInfoReq` — `ids` (1, OpenIDPair[])
- `BatchGetUserPhoneReq` — `uids` (1, int64[])
- `GetUserLinkedPhonesReq` — `include_binded_phone` (1, bool)
- `SendSmsForUserInfoReq` — `country_code` (1, string), `mobile` (2, string), `verify_id` (3, string)
- `UpdateGoogleTokenReq` — `package_name` (1, string), `token` (2, string), `persona` (3, string)
- `UpdateTPReq` — `uid` (1, int64), `open_id` (2, string), `open_source` (3, int32), `avatar_url` (4, string), `nickname` (5, string)
- `VerifyUserInfoReq` — `country_code` (1, string), `mobile` (2, string), `frist_name` (3, string), `last_name` (4, string), `sms_code` (5, string)

### `net.ihago.base.api.translate` — Translate

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Translate | `base.api.translate.translate` | `TranslateReq.java` | `TranslateRsp.java` | `?` |

- `TranslateReq` — `txt` (1, string), `target_lang` (2, string)
- `TranslateRsp` — `result` (1, Result), `txt` (2, string)

### `net.ihago.base.api.uaas` — UaasV3

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| QueryResetCountryStat | `base.api.uaas.query_reset_country_stat` | `QueryResetCountryStatReq.java` | — | `?` |
| ResetUserInfoWithCountry | `base.api.uaas.reset_user_info_with_country` | `ResetUserInfoWithCountryReq.java` | — | `?` |

- `QueryResetCountryStatReq` — `source` (1, int64)
- `ResetUserInfoWithCountryReq` — `userInfo` (4, UserInfo), `selector` (5, UserInfo)

### `net.ihago.base.srv.addrlist` — Addrlist

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetConcatRedPoint | `base.srv.addrlist.get_concat_red_point` | `GetConcatRedPointReq.java` | `GetConcatRedPointRsp.java` | `?` |
| GetReccFriends | `base.srv.addrlist.get_recc_friends` | `GetReccFriendsReq.java` | `GetReccFriendsRsp.java` | `?` |

- `GetConcatRedPointRsp` — `result` (1, Result), `all_count` (2, int64), `phone_count` (3, int64), `fb_count` (4, int64), `zalo_count` (5, int64)
- `GetReccFriendsReq` — `type` (1, EFriendTypes)
- `GetReccFriendsRsp` — `result` (1, Result), `count` (2, int64), `users` (3, ReccUsers[])

### `net.ihago.base.srv.apigateway` — Apigateway

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetFollowData | `base.srv.apigateway.get_follow_data` | `GetFollowDataReq.java` | `GetFollowDataRes.java` | `?` |
| GetPlayWithFriend | `base.srv.apigateway.get_play_with_friend` | `GetPlayWithFriendReq.java` | `GetPlayWithFriendRes.java` | `?` |
| IsHaveFriendOnline | `base.srv.apigateway.is_have_friend_online` | `IsHaveFriendOnlineReq.java` | `IsHaveFriendOnlineRes.java` | `?` |
| ListAddrlistFriendNotRegister | `base.srv.apigateway.list_addrlist_friend_not_register` | `ListAddrlistFriendNotRegisterReq.java` | `ListAddrlistFriendNotRegisterRes.java` | `?` |

- `GetFollowDataReq` — `uid` (11, int64)
- `GetFollowDataRes` — `result` (1, Result), `data` (11, FollowData)
- `GetPlayWithFriendReq` — `have_contact_permission` (11, bool), `have_facebook_permission` (12, bool), `have_zalo_permission` (13, bool)
- `GetPlayWithFriendRes` — `result` (1, Result), `onlineFriends` (10, UserInfo[]), `offlineFriends` (11, UserInfo[]), `notRelationFriends` (12, UserInfo[])
- `IsHaveFriendOnlineRes` — `result` (1, Result), `is_have_friend` (11, bool)
- `ListAddrlistFriendNotRegisterReq` — `page` (1, Page)
- `ListAddrlistFriendNotRegisterRes` — `result` (1, Result), `page` (2, Page), `friend` (3, Friend[])

### `net.ihago.base.srv.elastic` — Elastic

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| SearchRoomUser | `base.srv.elastic.search_room_user` | `SearchRoomUserReq.java` | `SearchRoomUserRes.java` | `?` |
| SearchUsers | `base.srv.elastic.search_users` | `SearchUsersReq.java` | `SearchUsersRes.java` | `?` |

- `SearchRoomUserReq` — `cid` (1, string), `vid` (2, int64)
- `SearchRoomUserRes` — `result` (1, Result), `user` (10, UserInfo)
- `SearchUsersReq` — `page` (1, Page), `keyword` (2, string)
- `SearchUsersRes` — `result` (1, Result), `page` (2, Page), `list` (3, SearchUser[])

### `net.ihago.base.srv.internalinvite` — Internalinvite

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetInviteCodeList | `base.srv.internalinvite.get_invite_code_list` | `GetInviteCodeListReq.java` | `GetInviteCodeListRes.java` | `?` |
| GetRedDot | `base.srv.internalinvite.get_red_dot` | `GetRedDotReq.java` | `GetRedDotRes.java` | `?` |
| GetReleaseStatus | `base.srv.internalinvite.get_release_status` | `GetReleaseStatusReq.java` | `GetReleaseStatusRes.java` | `?` |
| SetInviteCode | `base.srv.internalinvite.set_invite_code` | `SetInviteCodeReq.java` | `SetInviteCodeRes.java` | `?` |

- `GetInviteCodeListReq` — `scene_type` (11, int32)
- `GetInviteCodeListRes` — `result` (1, Result), `list` (11, InviteCode[])
- `GetRedDotReq` — `scene_type` (11, int32)
- `GetRedDotRes` — `result` (1, Result), `is_red_dot` (11, bool), `not_use_code` (12, int64)
- `GetReleaseStatusReq` — `scene_type` (11, int32)
- `GetReleaseStatusRes` — `result` (1, Result), `is_release_user` (11, bool), `is_grey` (12, bool)
- `SetInviteCodeReq` — `scene_type` (11, int32), `code` (12, string)
- `SetInviteCodeRes` — `result` (1, Result)

### `net.ihago.base.srv.iplocation` — IPLocation

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetClientIP | `base.srv.iplocation.get_client_ip` | `GetClientIPReq.java` | `GetClientIPRes.java` | `?` |
| IPQuery | `base.srv.iplocation.ip_query` | `IPQueryReq.java` | `IPQueryRes.java` | `?` |

- `GetClientIPRes` — `result` (1, Result), `info` (10, IPInfo)
- `IPQueryReq` — `ips` (1, string[]), `lang` (2, string)
- `IPQueryRes` — `result` (1, Result), `infos` (10, IPInfo[])

### `net.ihago.base.srv.pubsubgroup` — Pubsubgroup

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ClearGroup | `base.srv.pubsubgroup.clear_group` | `ClearGroupReq.java` | `ClearGroupRes.java` | `?` |
| ListSubGroups | `base.srv.pubsubgroup.list_sub_groups` | `ListSubGroupsReq.java` | `ListSubGroupsRes.java` | `?` |
| PubGroupMsg | `base.srv.pubsubgroup.pub_group_msg` | `PubGroupMsgReq.java` | `PubGroupMsgRes.java` | `?` |
| SubGroup | `base.srv.pubsubgroup.sub_group` | `SubGroupReq.java` | `SubGroupRes.java` | `?` |
| UnsubGroup | `base.srv.pubsubgroup.unsub_group` | `UnsubGroupReq.java` | `UnsubGroupRes.java` | `?` |

- `ClearGroupReq` — `seqid` (1, int64), `uid` (2, int64)
- `ClearGroupRes` — `result` (1, Result)
- `ListSubGroupsReq` — `uid` (1, int64)
- `ListSubGroupsRes` — `result` (1, Result), `groups` (2, string[])
- `PubGroupMsgReq` — `seqid` (1, int64), `group` (2, string), `sname` (3, string), `uri` (4, int64), `payloadtype` (5, PayloadType), `payload` (6, bytes)
- `PubGroupMsgRes` — `result` (1, Result)
- `SubGroupReq` — `seqid` (1, int64), `uid` (2, int64), `groups` (3, string[])
- `SubGroupRes` — `result` (1, Result)
- `UnsubGroupReq` — `seqid` (1, int64), `uid` (2, int64), `groups` (3, string[])
- `UnsubGroupRes` — `result` (1, Result)

### `net.ihago.base.srv.questionnaire` — Question

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Get | `base.srv.questionnaire.get` | `GetReq.java` | `GetRes.java` | `?` |
| GetNps | `base.srv.questionnaire.get_nps` | `GetNpsReq.java` | `GetNpsRes.java` | `?` |
| GetQA | `base.srv.questionnaire.get_qa` | `GetQAReq.java` | `GetQARes.java` | `?` |
| Submit | `base.srv.questionnaire.submit` | `SubmitReq.java` | `SubmitRes.java` | `?` |

- `GetReq` — `f178610id` (1, string)
- `GetRes` — `result` (1, Result), `last_submit_time` (11, int64), `list` (20, QA[])
- `GetNpsRes` — `result` (1, Result), `url` (11, string)
- `GetQAReq` — `f178608id` (1, string)
- `GetQARes` — `result` (1, Result), `url` (11, string), `qr_code` (12, string), `submit_msg` (13, string), `intro` (14, string), `head_img` (15, string), `background` (16, string), `list` (20, QAConf[])
- `SubmitReq` — `f178614id` (1, string), `list` (2, QA[])
- `SubmitRes` — `result` (1, Result)

### `net.ihago.base.srv.splash` — Splash

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetUserSplashList | `base.srv.splash.get_user_splash_list` | `GetUserSplashListReq.java` | `GetUserSplashListRes.java` | `?` |

- `GetUserSplashListReq` — `uid` (1, int64), `preload_version` (2, string), `campaign` (3, string)
- `GetUserSplashListRes` — `result` (1, Result), `preload_splashes` (2, UserPreloadSplashInfo[]), `preload_version` (3, string), `splashes` (4, UserSplashConfig[])

### `net.ihago.base.srv.strategy` — Strategy

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetSharedUsers | `base.srv.strategy.get_shared_users` | `GetSharedUsersReq.java` | `GetSharedUsersRes.java` | `?` |
| GetUserStatus | `base.srv.strategy.get_user_status` | `GetUserStatusReq.java` | `GetUserStatusRes.java` | `?` |
| RecomUser4IMBotton | `base.srv.strategy.recom_user4_im_botton` | `RecomUser4IMBottonReq.java` | `RecomUser4IMBottonRes.java` | `?` |
| ReportSharedRecord | `base.srv.strategy.report_shared_record` | `ReportSharedRecordReq.java` | `ReportSharedRecordRes.java` | `?` |

- `GetSharedUsersReq` — `user_type` (1, int32), `lat` (2, float), `lng` (3, float)
- `GetSharedUsersRes` — `result` (1, Result), `users` (10, DiscoverUser[])
- `GetUserStatusReq` — `uids` (1, int64[])
- `GetUserStatusRes` — `result` (1, Result), `users` (10, UserStatus[])
- `RecomUser4IMBottonRes` — `result` (1, Result), `users` (10, RecomUserInfo[])
- `ReportSharedRecordReq` — `shared_uid` (1, int64)
- `ReportSharedRecordRes` — `result` (1, Result)

### `net.ihago.base.srv.switchs` — SwitchService

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetUserSwitch | `base.srv.switchs.get_user_switch` | `GetUserSwitchReq.java` | `GetUserSwitchRsp.java` | `?` |
| SetUserSwitch | `base.srv.switchs.set_user_switch` | `SetUserSwitchReq.java` | `SetUserSwitchRsp.java` | `?` |

- `GetUserSwitchReq` — `uid` (1, int64), `biz_id` (2, int64), `switchs` (3, string[])
- `GetUserSwitchRsp` — `result` (1, Result), `states` (2, SwitchState[])
- `SetUserSwitchReq` — `uid` (1, int64), `biz_id` (2, int64), `switch_` (3, string), `state` (4, int64)
- `SetUserSwitchRsp` — `result` (1, Result)

### `net.ihago.base.srv.ualbum` — Ualbum

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| Get | `base.srv.ualbum.get` | `GetReq.java` | `GetRes.java` | `?` |
| Update | `base.srv.ualbum.update` | `UpdateReq.java` | `UpdateRes.java` | `?` |

- `GetReq` — `uid` (1, int64)
- `GetRes` — `result` (1, Result), `pictures` (10, string[])
- `UpdateReq` — `pictures` (1, string[]), `add_pictures` (2, string[]), `deleted_pictures` (3, string[])
- `UpdateRes` — `result` (1, Result)

## Known evidence

the dispatch and the `Entry` route are the client's door; **proven**.

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
