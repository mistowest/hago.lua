# Area `room`

[← index](INDEX.md)

**858** classes under `sources/net/ihago/room` · **12** services · **270** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.room.api.bigemoji` | BigEmoji | 14 |
| `net.ihago.room.api.calculator` | Calculator | 15 |
| `net.ihago.room.api.relationchainrrec` | Relationchainrrec | 14 |
| `net.ihago.room.api.rrec` | RoomRec | 117 |
| `net.ihago.room.srv.celebration` | Celebration | 9 |
| `net.ihago.room.srv.discover_players` | DiscoverPlayers | 2 |
| `net.ihago.room.srv.follow` | FRelation | 40 |
| `net.ihago.room.srv.makefriend` | Friend | 17 |
| `net.ihago.room.srv.micqueue` | Micqueue | 7 |
| `net.ihago.room.srv.micup` | MicUP | 8 |
| `net.ihago.room.srv.navigationbar` | Navigationbar | 5 |
| `net.ihago.room.srv.teamupmatch` | Teamupmatch | 22 |

## Routes and messages

### `net.ihago.room.api.bigemoji` — BigEmoji

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddExclusiveEmoji | `room.api.bigemoji.add_exclusive_emoji` | `AddExclusiveEmojiReq.java` | `AddExclusiveEmojiRes.java` | `?` |
| BatchAddExclusiveEmoji | `room.api.bigemoji.batch_add_exclusive_emoji` | `BatchAddExclusiveEmojiReq.java` | `BatchAddExclusiveEmojiRes.java` | `?` |
| GetList | `room.api.bigemoji.get_list` | `GetListRequest.java` | `GetListResponse.java` | `?` |
| GetPriorTab | `room.api.bigemoji.get_prior_tab` | `GetPriorTabReq.java` | `GetPriorTabRes.java` | `?` |
| GetRouletteConfig | `room.api.bigemoji.get_roulette_config` | `GetRouletteConfigRequest.java` | `GetRouletteConfigResponse.java` | `?` |
| GetRoundPannelConfig | `room.api.bigemoji.get_round_pannel_config` | `GetRoundPannelConfigRequest.java` | `GetRoundPannelConfigResponse.java` | `?` |
| GetTabList | `room.api.bigemoji.get_tab_list` | `GetTabListReq.java` | `GetTabListRes.java` | `?` |
| GetTabTips | `room.api.bigemoji.get_tab_tips` | `GetTabTipsReq.java` | `GetTabTipsRes.java` | `?` |
| GetUserOwnEmojis | `room.api.bigemoji.get_user_own_emojis` | `GetUserOwnEmojisReq.java` | `GetUserOwnEmojisRes.java` | `?` |
| RecycleExclusiveEmoji | `room.api.bigemoji.recycle_exclusive_emoji` | `RecycleExclusiveEmojiReq.java` | `RecycleExclusiveEmojiRes.java` | `?` |
| Send | `room.api.bigemoji.send` | `SendRequest.java` | `SendResponse.java` | `?` |
| SendRoulette | `room.api.bigemoji.send_roulette` | `SendRouletteRequest.java` | `SendRouletteResponse.java` | `?` |
| SendRoundPannel | `room.api.bigemoji.send_round_pannel` | `SendRoundPannelRequest.java` | `SendRoundPannelResponse.java` | `?` |
| SetTabPermission | `room.api.bigemoji.set_tab_permission` | `SetTabPermissionReq.java` | `SetTabPermissionRes.java` | `?` |

- `AddExclusiveEmojiReq` — `uid` (1, int64), `emoji_id` (2, int64), `token` (3, string), `source` (4, string), `seq` (5, string), `expire_sec` (6, int64)
- `AddExclusiveEmojiRes` — `result` (1, Result), `new_get` (2, bool)
- `BatchAddExclusiveEmojiReq` — `uid` (1, int64), `emojis` (2, ExclusiveEmoji[]), `token` (3, string), `source` (4, string), `seq` (5, string)
- `BatchAddExclusiveEmojiRes` — `result` (1, Result), `new_emojis` (2, int64[])
- `GetListRequest` — `version` (1, string), `cases` (10, int32[])
- `GetListResponse` — `code` (1, int32), `message` (2, string), `version` (3, string), `emojis` (4, EmojiInfo[])
- `GetPriorTabReq` — `tab_type` (1, int32)
- `GetPriorTabRes` — `result` (1, Result), `tab` (10, TabInfo)
- `GetRouletteConfigRequest` — `template` (1, int64)
- `GetRouletteConfigResponse` — `err` (1, Error), `config` (2, RouletteConfig)
- `GetRoundPannelConfigRequest` — `template` (1, int64)
- `GetRoundPannelConfigResponse` — `err` (1, Error), `config` (2, RoundPannelConfig)
- `GetTabListReq` — `version` (1, string), `cases` (10, int32[])
- `GetTabListRes` — `result` (1, Result), `version` (10, string), `new_material` (11, bool), `new_get` (12, bool), `tabs` (14, TabInfo[]), `cur_svr_time` (21, int64)
- `GetTabTipsReq` — `tab_id` (1, int64)
- `GetTabTipsRes` — `result` (1, Result), `title` (2, string), `desc` (3, string), `button` (4, string), `jump_url` (5, string), `icon_url` (6, string), `bg_color` (7, string), `font_color` (8, string), `button_bg_color` (11, string), `button_word_color` (12, string), `extend` (13, string), `progress` (20, int64), `target` (21, int64), `countdown` (22, int64)
- `GetUserOwnEmojisReq` — `uid` (1, int64), `tab_id` (2, int64[])
- `GetUserOwnEmojisRes` — `result` (1, Result)
- `RecycleExclusiveEmojiReq` — `uid` (1, int64), `emoji_id` (2, int64), `token` (3, string), `source` (4, string), `seq` (5, string)
- `RecycleExclusiveEmojiRes` — `result` (1, Result)
- `SendRequest` — `f179060id` (1, string)
- `SendResponse` — `code` (1, int32), `message` (2, string), `bcinfo` (3, BCInfo)
- `SendRouletteRequest` — `template` (1, int64)
- `SendRouletteResponse` — `err` (1, Error), `index` (2, int32), `text` (3, string), `config` (4, RouletteConfig)
- `SendRoundPannelRequest` — `template` (1, int64)
- `SendRoundPannelResponse` — `err` (1, Error), `index` (2, int32), `text` (3, string), `config` (4, RoundPannelConfig)
- `SetTabPermissionReq` — `uid` (1, int64), `tab_type` (2, int32), `expire_at` (3, int64), `token` (10, string), `source` (11, string), `seq` (12, string)
- `SetTabPermissionRes` — `result` (1, Result)

### `net.ihago.room.api.calculator` — Calculator

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchForceRestartRoomCalculator | `room.api.calculator.batch_force_restart_room_calculator` | — | — | `?` |
| CloseRoomCalculator | `room.api.calculator.close_room_calculator` | `CloseRoomCalculatorReq.java` | `CloseRoomCalculatorRes.java` | `?` |
| ForceRestartRoomCalculator | `room.api.calculator.force_restart_room_calculator` | — | — | `?` |
| GetAnchorShowData | `room.api.calculator.get_anchor_show_data` | `GetAnchorShowDataReq.java` | `GetAnchorShowDataRes.java` | `?` |
| GetCharmContributorsRank | `room.api.calculator.get_charm_contributors_rank` | `GetCharmContributorsRankReq.java` | `GetCharmContributorsRankRes.java` | `?` |
| GetPickMeCharmValue | `room.api.calculator.get_pick_me_charm_value` | `GetPickMeCharmValueReq.java` | `GetPickMeCharmValueRes.java` | `?` |
| GetRoomCalculator | `room.api.calculator.get_room_calculator` | `GetRoomCalculatorReq.java` | `GetRoomCalculatorRes.java` | `?` |
| GetRoomCalculatorConfig | `room.api.calculator.get_room_calculator_config` | `GetRoomCalculatorConfigReq.java` | `GetRoomCalculatorConfigRes.java` | `?` |
| GetRoomCalculatorType | `room.api.calculator.get_room_calculator_type` | `GetRoomCalculatorTypeReq.java` | `GetRoomCalculatorTypeRes.java` | `?` |
| ListSpinData | `room.api.calculator.list_spin_data` | `ListSpinDataReq.java` | `ListSpinDataRes.java` | `?` |
| ListSpinGame | `room.api.calculator.list_spin_game` | `ListSpinGameReq.java` | `ListSpinGameRes.java` | `?` |
| NotifyPickMeCycleReset | `room.api.calculator.notify_pick_me_cycle_reset` | `NotifyPickMeCycleResetReq.java` | `NotifyPickMeCycleResetRes.java` | `?` |
| OpenRoomCalculator | `room.api.calculator.open_room_calculator` | `OpenRoomCalculatorReq.java` | `OpenRoomCalculatorRes.java` | `?` |
| ResetRoomCalculator | `room.api.calculator.reset_room_calculator` | `ResetRoomCalculatorReq.java` | `ResetRoomCalculatorRes.java` | `?` |
| ResetRoomJinDouNotify | `room.api.calculator.reset_room_jin_dou_notify` | `ResetRoomJinDouNotifyReq.java` | `ResetRoomJinDouNotifyRes.java` | `?` |

- `CloseRoomCalculatorReq` — `svr_name` (1, string)
- `CloseRoomCalculatorRes` — `result` (1, Result)
- `GetAnchorShowDataReq` — `room_id` (1, string)
- `GetAnchorShowDataRes` — `result` (1, Result), `sender_count` (2, int64), `gold_bean` (3, int64), `gold_incr_ratio` (4, double)
- `GetCharmContributorsRankReq` — `uid` (2, int64), `offset` (3, int32), `limit` (4, int32)
- `GetCharmContributorsRankRes` — `result` (1, Result), `charm_value` (12, int64), `ranks` (13, ContributorsRank[])
- `GetPickMeCharmValueReq` — `room_id` (1, string), `man_uid` (2, int64), `girl_uid` (3, int64)
- `GetPickMeCharmValueRes` — `result` (1, Result), `pickme_charm_total` (2, int64), `pickme_charm_boy` (3, int64), `pickme_charm_girl` (4, int64), `pickme_charm_range` (5, int64)
- `GetRoomCalculatorRes` — `result` (1, Result), `play_type` (10, int32), `is_open` (12, bool), `charm_values` (13, CharmValue[]), `special_effect` (14, SpecialEffect), `is_show_hat` (15, bool), `man_hat_effect` (16, HatSpecialEffect), `girl_hat_effect` (17, HatSpecialEffect), `pickme_round` (18, int32), `pickme_round_new` (19, string)
- `GetRoomCalculatorConfigReq` — `version` (1, string)
- `GetRoomCalculatorConfigRes` — `result` (1, Result), `config` (2, CalculatorConfig)
- `GetRoomCalculatorTypeRes` — `result` (1, Result), `play_type` (10, int32), `game_id` (11, int32[])
- `ListSpinDataReq` — `page` (1, Page), `cid` (2, string), `begin_time` (3, string), `end_time` (4, string), `game_id` (5, int32[]), `fix_vid` (10, int64)
- `ListSpinDataRes` — `result` (1, Result), `page` (10, Page), `records` (11, SpinData[]), `short_cid` (20, string)
- `ListSpinGameRes` — `result` (1, Result), `has_spin_right` (10, bool), `search_max_days` (11, int64), `win_one_score` (12, int64), `web_url` (13, string), `record` (20, SpinGame[])
- `NotifyPickMeCycleResetReq` — `uid` (1, int64), `room_id` (2, string), `oper_type` (3, int32), `not_send_roommsg` (10, bool)
- `NotifyPickMeCycleResetRes` — `result` (1, Result)
- `OpenRoomCalculatorReq` — `play_type` (1, int32), `game_id` (2, int32[])
- `OpenRoomCalculatorRes` — `result` (1, Result)
- `ResetRoomCalculatorReq` — `not_send_roommsg` (1, bool)
- `ResetRoomCalculatorRes` — `result` (1, Result)
- `ResetRoomJinDouNotifyRes` — `result` (1, Result)

### `net.ihago.room.api.relationchainrrec` — Relationchainrrec

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetActiveHotGroups | `room.api.relationchainrrec.get_active_hot_groups` | `GetActiveHotGroupsReq.java` | `GetActiveHotGroupsRes.java` | `?` |
| GetAllGroupTabs | `room.api.relationchainrrec.get_all_group_tabs` | `GetAllGroupTabsReq.java` | `GetAllGroupTabsRes.java` | `?` |
| GetCommonGroup | `room.api.relationchainrrec.get_common_group` | `GetCommonGroupReq.java` | `GetCommonGroupRes.java` | `?` |
| GetGroupTab | `room.api.relationchainrrec.get_group_tab` | `GetGroupTabReq.java` | `GetGroupTabRes.java` | `?` |
| GetGroups4NewUser | `room.api.relationchainrrec.get_groups4_new_user` | `GetGroups4NewUserReq.java` | `GetGroups4NewUserRes.java` | `?` |
| GetHomeChannels | `room.api.relationchainrrec.get_home_channels` | `GetHomeChannelsReq.java` | `GetHomeChannelsRes.java` | `?` |
| GetHomeRecGroups | `room.api.relationchainrrec.get_home_rec_groups` | `GetHomeRecGroupsReq.java` | `GetHomeRecGroupsRes.java` | `?` |
| GetLabelMetas | `room.api.relationchainrrec.get_label_metas` | `GetLabelMetasReq.java` | `GetLabelMetasRes.java` | `?` |
| GetRecGroup | `room.api.relationchainrrec.get_rec_group` | `GetRecGroupReq.java` | `GetRecGroupRes.java` | `?` |
| GetRoomByDeeplink | `room.api.relationchainrrec.get_room_by_deeplink` | `GetRoomByDeeplinkReq.java` | `GetRoomByDeeplinkRes.java` | `?` |
| GetSuperiorGroups | `room.api.relationchainrrec.get_superior_groups` | `GetSuperiorGroupsReq.java` | `GetSuperiorGroupsRes.java` | `?` |
| GetYouMayLike | `room.api.relationchainrrec.get_you_may_like` | `GetYouMayLikeReq.java` | `GetYouMayLikeRes.java` | `?` |
| RecGroup4GameFinished | `room.api.relationchainrrec.rec_group4_game_finished` | `RecGroup4GameFinishedReq.java` | `RecGroup4GameFinishedRes.java` | `?` |
| RecGroup4GamePage | `room.api.relationchainrrec.rec_group4_game_page` | `RecGroup4GamePageReq.java` | `RecGroup4GamePageRes.java` | `?` |

- `GetActiveHotGroupsReq` — `page` (10, Page)
- `GetActiveHotGroupsRes` — `result` (1, Result), `groups` (10, GroupInfo[]), `page` (11, Page)
- `GetAllGroupTabsReq` — `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64), `deeplink` (15, DeeplinkInfo)
- `GetAllGroupTabsRes` — `result` (1, Result), `group_tabs` (10, GroupTab[])
- `GetCommonGroupReq` — `friend_uid` (1, int64)
- `GetCommonGroupRes` — `result` (1, Result), `groups` (2, GroupInfo[])
- `GetGroupTabReq` — `tab_id` (1, int64), `page` (2, Page), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64), `source_type` (15, int32), `deeplink` (16, DeeplinkInfo)
- `GetGroupTabRes` — `result` (1, Result), `group_tab` (10, GroupTab), `page` (11, Page)
- `GetGroups4NewUserRes` — `result` (1, Result), `groups` (10, GroupInfo[])
- `GetHomeChannelsReq` — `items` (1, ItemInfo[]), `longitude` (2, double), `latitude` (3, double)
- `GetHomeChannelsRes` — `result` (1, Result), `items` (10, ItemRooms[])
- `GetHomeRecGroupsReq` — `limit` (1, int64), `filter_cids` (10, string[])
- `GetHomeRecGroupsRes` — `result` (1, Result), `groups` (10, GroupInfo[])
- `GetLabelMetasReq` — `label_type` (32, int32)
- `GetLabelMetasRes` — `result` (1, Result), `labels` (10, Label[])
- `GetRecGroupReq` — `page` (1, Page), `deeplink` (10, DeeplinkInfo)
- `GetRecGroupRes` — `result` (1, Result), `group_tab` (10, GroupTab), `page` (11, Page)
- `GetRoomByDeeplinkReq` — `deeplink_url` (1, string), `media_source` (2, string), `campaign` (3, string), `group` (4, string)
- `GetRoomByDeeplinkRes` — `result` (1, Result), `room_id` (10, string), `token` (11, string)
- `GetSuperiorGroupsRes` — `result` (1, Result), `groups` (10, GroupInfo[]), `slideshow_avatar` (11, string[])
- `GetYouMayLikeRes` — `result` (1, Result), `avatars` (2, string[])
- `RecGroup4GameFinishedReq` — `first_type` (1, int32), `second_type` (2, int32), `return_has_joined_group` (3, bool), `game_id` (4, string), `page` (10, Page)
- `RecGroup4GameFinishedRes` — `result` (1, Result), `groups` (10, GroupInfo[]), `page` (11, Page)
- `RecGroup4GamePageReq` — `first_type` (1, int32), `second_type` (2, int32), `game_id` (3, string), `page` (10, Page)
- `RecGroup4GamePageRes` — `result` (1, Result), `groups` (10, GroupInfo[]), `page` (11, Page)

### `net.ihago.room.api.rrec` — RoomRec

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AcrossRecom | `room.api.rrec.across_recom` | `AcrossRecomReq.java` | `AcrossRecomRes.java` | `?` |
| AddFixedPosCh | `room.api.rrec.add_fixed_pos_ch` | `AddFixedPosChReq.java` | `AddFixedPosChRes.java` | `?` |
| AlgorithmRecom | `room.api.rrec.algorithm_recom` | `AlgorithmRecomReq.java` | `AlgorithmRecomRsp.java` | `?` |
| AlgorithmRecomV2 | `room.api.rrec.algorithm_recom_v2` | `AlgorithmRecomV2Req.java` | `AlgorithmRecomV2Rsp.java` | `?` |
| ChRecom4DeepLink | `room.api.rrec.ch_recom4_deep_link` | `ChRecom4DeepLinkReq.java` | `ChRecom4DeepLinkRes.java` | `?` |
| ChRecom4Scheme | `room.api.rrec.ch_recom4_scheme` | `ChRecom4SchemeReq.java` | `ChRecom4SchemeRes.java` | `?` |
| ChannelRecom4GameHomePage | `room.api.rrec.channel_recom4_game_home_page` | `ChannelRecom4GameHomePageReq.java` | `ChannelRecom4GameHomePageRes.java` | `?` |
| DelDeliveredChannels | `room.api.rrec.del_delivered_channels` | `DelDeliveredChannelsReq.java` | `DelDeliveredChannelsRes.java` | `?` |
| DeliverChannels | `room.api.rrec.deliver_channels` | `DeliverChannelsReq.java` | `DeliverChannelsRes.java` | `?` |
| DeliverUsers | `room.api.rrec.deliver_users` | `DeliverUsersReq.java` | `DeliverUsersRes.java` | `?` |
| DiscoverGroup | `room.api.rrec.discover_group` | `DiscoverGroupReq.java` | `DiscoverGroupRes.java` | `?` |
| FoundPartyMaster | `room.api.rrec.found_party_master` | `FoundPartyMasterReq.java` | `FoundPartyMasterRes.java` | `?` |
| GetActChannels | `room.api.rrec.get_act_channels` | `GetActChannelsReq.java` | `GetActChannelsRes.java` | `?` |
| GetActiveTabAndModules | `room.api.rrec.get_active_tab_and_modules` | `GetActiveTabAndModulesReq.java` | `GetActiveTabAndModulesRes.java` | `?` |
| GetAllCategoryChannels | `room.api.rrec.get_all_category_channels` | `GetAllCategoryChannelsReq.java` | `GetAllCategoryChannelsRes.java` | `?` |
| GetAllChannels | `room.api.rrec.get_all_channels` | `GetAllChannelsReq.java` | `GetAllChannelsRes.java` | `?` |
| GetAllChannels4Recommend | `room.api.rrec.get_all_channels4_recommend` | `GetAllChannels4RecommendReq.java` | `GetAllChannels4RecommendRes.java` | `?` |
| GetAllGroupTabs | `room.api.rrec.get_all_group_tabs` | `GetAllGroupTabsReq.java` | `GetAllGroupTabsRes.java` | `?` |
| GetAllLabelMetas | `room.api.rrec.get_all_label_metas` | `GetAllLabelMetasReq.java` | `GetAllLabelMetasRes.java` | `?` |
| GetAllRooms | `room.api.rrec.get_all_rooms` | `GetAllRoomsReq.java` | `GetAllRoomsRes.java` | `?` |
| GetAllTabs | `room.api.rrec.get_all_tabs` | `GetAllTabsReq.java` | `GetAllTabsRes.java` | `?` |
| GetAllTabs4BBS | `room.api.rrec.get_all_tabs4_bbs` | `GetAllTabs4BBSReq.java` | `GetAllTabs4BBSRes.java` | `?` |
| GetAllTopTabs | `room.api.rrec.get_all_top_tabs` | `GetAllTopTabsReq.java` | `GetAllTopTabsRes.java` | `?` |
| GetBatchChannelList4ChatRoom | `room.api.rrec.get_batch_channel_list4_chat_room` | `GetBatchChannelList4ChatRoomReq.java` | `GetBatchChannelList4ChatRoomRes.java` | `?` |
| GetCategoryChannels | `room.api.rrec.get_category_channels` | `GetCategoryChannelsReq.java` | `GetCategoryChannelsRes.java` | `?` |
| GetChannelListAvatars | `room.api.rrec.get_channel_list_avatars` | `GetChannelListAvatarsReq.java` | `GetChannelListAvatarsRes.java` | `?` |
| GetChannels | `room.api.rrec.get_channels` | `GetChannelsReq.java` | `GetChannelsRes.java` | `?` |
| GetChannels4GameHomePage | `room.api.rrec.get_channels4_game_home_page` | `GetChannels4GameHomePageReq.java` | `GetChannels4GameHomePageRes.java` | `?` |
| GetChannelsByCategory | `room.api.rrec.get_channels_by_category` | `GetChannelsByCategoryReq.java` | `GetChannelsByCategoryRes.java` | `?` |
| GetChannelsByContentTag | `room.api.rrec.get_channels_by_content_tag` | `GetChannelsByContentTagReq.java` | `GetChannelsByContentTagRes.java` | `?` |
| GetChannelsInGoodAnchorPool | `room.api.rrec.get_channels_in_good_anchor_pool` | `GetChannelsInGoodAnchorPoolReq.java` | `GetChannelsInGoodAnchorPoolRes.java` | `?` |
| GetCurrentChannels | `room.api.rrec.get_current_channels` | `GetCurrentChannelsReq.java` | `GetCurrentChannelsRes.java` | `?` |
| GetDiscoverPeopleTabItems | `room.api.rrec.get_discover_people_tab_items` | `GetDiscoverPeopleTabItemsReq.java` | `GetDiscoverPeopleTabItemsRes.java` | `?` |
| GetDressUp3DRoomList | `room.api.rrec.get_dress_up3_d_room_list` | `GetDressUp3DRoomListReq.java` | `GetDressUp3DRoomListRes.java` | `?` |
| GetEntranceChannelList | `room.api.rrec.get_entrance_channel_list` | `GetEntranceChannelListReq.java` | `GetEntranceChannelListRes.java` | `?` |
| GetEntranceRoomList | `room.api.rrec.get_entrance_room_list` | `GetEntranceRoomListReq.java` | `GetEntranceRoomListRes.java` | `?` |
| GetFrontpageMore | `room.api.rrec.get_frontpage_more` | — | — | `?` |
| GetFrontpageMoreV2 | `room.api.rrec.get_frontpage_more_v2` | — | — | `?` |
| GetFrontpageRoomSummary | `room.api.rrec.get_frontpage_room_summary` | — | — | `?` |
| GetFrontpageRoomSummaryV2 | `room.api.rrec.get_frontpage_room_summary_v2` | — | — | `?` |
| GetGameConveneStatus | `room.api.rrec.get_game_convene_status` | `GetGameConveneStatusReq.java` | `GetGameConveneStatusRes.java` | `?` |
| GetGangUpHallChannels | `room.api.rrec.get_gang_up_hall_channels` | `GetGangUpHallChannelsReq.java` | `GetGangUpHallChannelsRes.java` | `?` |
| GetGangupRoomList | `room.api.rrec.get_gangup_room_list` | `GetGangupRoomListReq.java` | `GetGangupRoomListRes.java` | `?` |
| GetGangupRoomPanel | `room.api.rrec.get_gangup_room_panel` | `GetGangupRoomPanelReq.java` | `GetGangupRoomPanelRes.java` | `?` |
| GetGangupTab | `room.api.rrec.get_gangup_tab` | `GetGangupTabReq.java` | `GetGangupTabRes.java` | `?` |
| GetGlobalTabCountryList | `room.api.rrec.get_global_tab_country_list` | `GetGlobalTabCountryListReq.java` | `GetGlobalTabCountryListRes.java` | `?` |
| GetGoodChannels4Increase | `room.api.rrec.get_good_channels4_increase` | `GetGoodChannels4IncreaseReq.java` | `GetGoodChannels4IncreaseRes.java` | `?` |
| GetGroupChannelsByTagID | `room.api.rrec.get_group_channels_by_tag_id` | `GetGroupChannelsByTagIDReq.java` | `GetGroupChannelsByTagIDRes.java` | `?` |
| GetGroupTab | `room.api.rrec.get_group_tab` | `GetGroupTabReq.java` | `GetGroupTabRes.java` | `?` |
| GetKTVChannelList | `room.api.rrec.get_ktv_channel_list` | `GetKTVChannelListReq.java` | — | `?` |
| GetKTVChannelPanel | `room.api.rrec.get_ktv_channel_panel` | `GetKTVChannelPanelReq.java` | — | `?` |
| GetKTVRoomBySong | `room.api.rrec.get_ktv_room_by_song` | `GetKTVRoomBySongReq.java` | `GetKTVRoomBySongRes.java` | `?` |
| GetKTVRoomList | `room.api.rrec.get_ktv_room_list` | `GetKTVRoomListReq.java` | — | `?` |
| GetKTVRoomPanel | `room.api.rrec.get_ktv_room_panel` | `GetKTVRoomPanelReq.java` | — | `?` |
| GetLiveRecTabChannels | `room.api.rrec.get_live_rec_tab_channels` | `GetLiveRecTabChannelsReq.java` | `GetLiveRecTabChannelsRes.java` | `?` |
| GetLiveRoomMiddleInfos | `room.api.rrec.get_live_room_middle_infos` | `GetLiveRoomMiddleInfosReq.java` | `GetLiveRoomMiddleInfosRes.java` | `?` |
| GetLudoGameInfo | `room.api.rrec.get_ludo_game_info` | `GetLudoGameInfoReq.java` | `GetLudoGameInfoRes.java` | `?` |
| GetModule4Ghp | `room.api.rrec.get_module4_ghp` | `GetModule4GhpReq.java` | `GetModule4GhpRes.java` | `?` |
| GetModuleChannels | `room.api.rrec.get_module_channels` | `GetModuleChannelsReq.java` | `GetModuleChannelsRes.java` | `?` |
| GetMultiVideoMainPage | `room.api.rrec.get_multi_video_main_page` | `GetMultiVideoMainPageReq.java` | `GetMultiVideoMainPageRes.java` | `?` |
| GetMultiVideoRooms | `room.api.rrec.get_multi_video_rooms` | `GetMultiVideoRoomsReq.java` | `GetMultiVideoRoomsRes.java` | `?` |
| GetNearbyChannelList | `room.api.rrec.get_nearby_channel_list` | `GetNearbyChannelListReq.java` | — | `?` |
| GetNearbyChannelPanel | `room.api.rrec.get_nearby_channel_panel` | `GetNearbyChannelPanelReq.java` | — | `?` |
| GetNearbyRoomList | `room.api.rrec.get_nearby_room_list` | `GetNearbyRoomListReq.java` | — | `?` |
| GetNearbyRoomPanel | `room.api.rrec.get_nearby_room_panel` | `GetNearbyRoomPanelReq.java` | — | `?` |
| GetNTRooms | `room.api.rrec.get_nt_rooms` | `GetNTRoomsReq.java` | `GetNTRoomsRes.java` | `?` |
| GetNTYouMightLikeRooms | `room.api.rrec.get_nt_you_might_like_rooms` | `GetNTYouMightLikeRoomsReq.java` | `GetNTYouMightLikeRoomsRes.java` | `?` |
| GetOpChannelList | `room.api.rrec.get_op_channel_list` | `GetOpChannelListReq.java` | — | `?` |
| GetOpChannelPanel | `room.api.rrec.get_op_channel_panel` | `GetOpChannelPanelReq.java` | — | `?` |
| GetOpRoomList | `room.api.rrec.get_op_room_list` | `GetOpRoomListReq.java` | — | `?` |
| GetOpRoomPanel | `room.api.rrec.get_op_room_panel` | `GetOpRoomPanelReq.java` | — | `?` |
| GetPartyMaster | `room.api.rrec.get_party_master` | `GetPartyMasterReq.java` | `GetPartyMasterRes.java` | `?` |
| GetPersonalizedRecomInfo | `room.api.rrec.get_personalized_recom_info` | `GetPersonalizedRecomInfoReq.java` | `GetPersonalizedRecomInfoRes.java` | `?` |
| GetPreviewRoomList | `room.api.rrec.get_preview_room_list` | `GetPreviewRoomListReq.java` | `GetPreviewRoomListRes.java` | `?` |
| GetRadioChannel | `room.api.rrec.get_radio_channel` | `GetRadioChannelReq.java` | `GetRadioChannelRes.java` | `?` |
| GetRadioPost | `room.api.rrec.get_radio_post` | `GetRadioPostReq.java` | `GetRadioPostRes.java` | `?` |
| GetRadioRoom | `room.api.rrec.get_radio_room` | `GetRadioRoomReq.java` | `GetRadioRoomRes.java` | `?` |
| GetRankInfo | `room.api.rrec.get_rank_info` | `GetRankInfoReq.java` | `GetRankInfoRes.java` | `?` |
| GetRoomEnterVipLevel | `room.api.rrec.get_room_enter_vip_level` | `GetRoomEnterVipLevelReq.java` | `GetRoomEnterVipLevelRes.java` | `?` |
| GetRoomList | `room.api.rrec.get_room_list` | `GetRoomListReq.java` | `GetRoomListRes.java` | `?` |
| GetRoomTabItems | `room.api.rrec.get_room_tab_items` | `GetRoomTabItemsReq.java` | `GetRoomTabItemsRes.java` | `?` |
| GetRoomTabItems4RealTime | `room.api.rrec.get_room_tab_items4_real_time` | `GetRoomTabItems4RealTimeReq.java` | `GetRoomTabItems4RealTimeRes.java` | `?` |
| GetRooms | `room.api.rrec.get_rooms` | `GetRoomsReq.java` | `GetRoomsRes.java` | `?` |
| GetSearchRecommendChannels | `room.api.rrec.get_search_recommend_channels` | `GetSearchRecommendChannelsReq.java` | `GetSearchRecommendChannelsRes.java` | `?` |
| GetSongChannels | `room.api.rrec.get_song_channels` | `GetSongChannelsReq.java` | `GetSongChannelsRes.java` | `?` |
| GetSpModuleChannels4FrontEnd | `room.api.rrec.get_sp_module_channels4_front_end` | — | — | `?` |
| GetTab | `room.api.rrec.get_tab` | `GetTabReq.java` | `GetTabRes.java` | `?` |
| GetTabByCatId | `room.api.rrec.get_tab_by_cat_id` | `GetTabByCatIdReq.java` | `GetTabByCatIdRes.java` | `?` |
| GetTabChannels | `room.api.rrec.get_tab_channels` | `GetTabChannelsReq.java` | `GetTabChannelsRes.java` | `?` |
| GetTopImChannels | `room.api.rrec.get_top_im_channels` | `GetTopImChannelsRequest.java` | `GetTopImChannelsResponse.java` | `?` |
| GetUserRecentlyHistory | `room.api.rrec.get_user_recently_history` | `GetUserRecentlyHistoryReq.java` | `GetUserRecentlyHistoryRes.java` | `?` |
| GetV5AllLabels | `room.api.rrec.get_v5_all_labels` | `GetV5AllLabelsReq.java` | `GetV5AllLabelsRes.java` | `?` |
| GetVoiceChatInviteMsg | `room.api.rrec.get_voice_chat_invite_msg` | `GetVoiceChatInviteMsgReq.java` | — | `?` |
| GoodChRecom | `room.api.rrec.good_ch_recom` | `GoodChRecomReq.java` | `GoodChRecomRes.java` | `?` |
| ImRecom | `room.api.rrec.im_recom` | `ImRecomReq.java` | `ImRecomRes.java` | `?` |
| IMRecomV2 | `room.api.rrec.im_recom_v2` | `IMRecomV2Req.java` | `IMRecomV2Res.java` | `?` |
| IncrSyncLabel | `room.api.rrec.incr_sync_label` | `IncrSyncLabelReq.java` | `IncrSyncLabelRes.java` | `?` |
| InitChannels | `room.api.rrec.init_channels` | `InitChannelsReq.java` | `InitChannelsRes.java` | `?` |
| InitRooms | `room.api.rrec.init_rooms` | `InitRoomsReq.java` | `InitRoomsRes.java` | `?` |
| MultiVideoMatch | `room.api.rrec.multi_video_match` | `MultiVideoMatchReq.java` | `MultiVideoMatchRes.java` | `?` |
| NotifyKTVSongChange | `room.api.rrec.notify_ktv_song_change` | `NotifyKTVSongChangeReq.java` | — | `?` |
| NtAudioMatch | `room.api.rrec.nt_audio_match` | `NtAudioMatchReq.java` | `NtAudioMatchRes.java` | `?` |
| NtStoryTabAggregateEntrance | `room.api.rrec.nt_story_tab_aggregate_entrance` | `NtStoryTabAggregateEntranceReq.java` | `NtStoryTabAggregateEntranceRes.java` | `?` |
| PopupRecom | `room.api.rrec.popup_recom` | `PopupRecomReq.java` | `PopupRecomRes.java` | `?` |
| QuickMatchOne | `room.api.rrec.quick_match_one` | `QuickMatchOneReq.java` | `QuickMatchOneRes.java` | `?` |
| QuickMatchOne4Client | `room.api.rrec.quick_match_one4_client` | `QuickMatchOne4ClientReq.java` | `QuickMatchOne4ClientRes.java` | `?` |
| QuickSwitchInnerRoom | `room.api.rrec.quick_switch_inner_room` | `QuickSwitchInnerRoomReq.java` | `QuickSwitchInnerRoomRes.java` | `?` |
| RandomRecom | `room.api.rrec.random_recom` | `RandomRecomReq.java` | `RandomRecomRes.java` | `?` |
| RecomRoomsForMe | `room.api.rrec.recom_rooms_for_me` | `RecomRoomsForMeReq.java` | `RecomRoomsForMeRes.java` | `?` |
| RecordActChannel | `room.api.rrec.record_act_channel` | `RecordActChannelReq.java` | `RecordActChannelRes.java` | `?` |
| ReportChannelRealTimeInfo | `room.api.rrec.report_channel_real_time_info` | `ReportChannelRealTimeInfoReq.java` | `ReportChannelRealTimeInfoRes.java` | `?` |
| ReportChannelSong | `room.api.rrec.report_channel_song` | `ReportChannelSongReq.java` | `ReportChannelSongRes.java` | `?` |
| ReportGameConveneStatus | `room.api.rrec.report_game_convene_status` | `ReportGameConveneStatusReq.java` | `ReportGameConveneStatusRes.java` | `?` |
| SetGangupStatus | `room.api.rrec.set_gangup_status` | `SetGangupStatusReq.java` | `SetGangupStatusRes.java` | `?` |
| ShowPartyFrameAtBottom | `room.api.rrec.show_party_frame_at_bottom` | `ShowPartyFrameAtBottomReq.java` | `ShowPartyFrameAtBottomRes.java` | `?` |
| UpdatePersonalizedRecomInfo | `room.api.rrec.update_personalized_recom_info` | `UpdatePersonalizedRecomInfoReq.java` | `UpdatePersonalizedRecomInfoRes.java` | `?` |
| UpdateRoomRecomInfo | `room.api.rrec.update_room_recom_info` | `UpdateRoomRecomInfoReq.java` | `UpdateRoomRecomInfoRes.java` | `?` |

- `AcrossRecomReq` — `across_recom_type` (1, int32), `game_id` (2, string), `pid` (3, string), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (15, int64), `cid` (16, string)
- `AcrossRecomRes` — `result` (1, Result), `channels` (10, RoomTabItem[]), `across_recom_type` (11, int32)
- `AddFixedPosChReq` — `fixedPosChs` (1, AddFixedPosChReq$FixedPosCh[]), `cid` (1, string), `pos` (1, int32), `posTime` (2, AddFixedPosChReq$PosTime), `startTime` (2, int64), `tabId` (3, int64), `endTime` (3, int64), `label` (4, int32)
- `AddFixedPosChRes` — `result` (1, Result)
- `AlgorithmRecomReq` — `context` (1, string), `f179066ts` (2, uint64), `user` (3, AlgorithmUser), `num` (4, uint32), `offset` (5, uint32), `app_version` (6, string), `excludes` (7, string[])
- `AlgorithmRecomRsp` — `is_ok` (1, bool), `context` (2, string), `token` (3, string), `rooms` (4, RoomTabItem[])
- `AlgorithmRecomV2Req` — `context` (1, string), `f179068ts` (2, uint64), `user` (3, AlgorithmUser), `num` (4, uint32), `offset` (5, uint32), `app_version` (6, string), `excludes` (7, string[]), `channel` (15, string)
- `AlgorithmRecomV2Rsp` — `is_ok` (1, bool), `context` (2, string), `token` (3, string), `rooms` (4, RoomTabItem[])
- `ChRecom4DeepLinkReq` — `cat_id` (1, int32), `use_random_match` (2, bool), `source` (3, int32), `gameid` (4, string), `room_game_plugin_type` (5, int32), `quality_pool_id` (6, int32), `anchor_uid` (7, int64), `exclude_cid` (8, string), `strategy_id` (9, string)
- `ChRecom4DeepLinkRes` — `result` (1, Result), `channel` (2, RoomTabItem), `mp4_and_anchors` (3, Mp4AndAnchor[])
- `ChRecom4SchemeReq` — `cat_id` (1, int32)
- `ChRecom4SchemeRes` — `result` (1, Result), `channel` (10, RoomTabItem[]), `content` (11, string)
- `ChannelRecom4GameHomePageReq` — `filter_cids` (1, string[]), `history_cids` (2, string[]), `limit` (3, int64)
- `ChannelRecom4GameHomePageRes` — `result` (1, Result), `recom_channel` (10, RoomTabItem), `recom_channels` (11, RoomTabItem[]), `is_new_user` (12, bool)
- `DelDeliveredChannelsReq` — `ids` (1, string[]), `is_short_cid` (2, bool), `imported_at` (3, string)
- `DelDeliveredChannelsRes` — `result` (1, Result), `del_success_ids` (10, string[]), `del_fail_ids` (11, string[])
- `DeliverChannelsReq` — `ids` (1, string[]), `is_short_cid` (2, bool), `imported_at` (3, string)
- `DeliverChannelsRes` — `result` (1, Result), `success_ids` (10, string[]), `fail_ids` (11, string[]), `success_count` (12, int32), `fail_count` (13, int32), `total_count` (14, int32)
- `DeliverUsersReq` — `uids` (1, int64[]), `imported_at` (2, string), `delete_users` (3, bool)
- `DeliverUsersRes` — `result` (1, Result), `user_channels` (10, UserChannels[])
- `DiscoverGroupReq` — `offset` (1, int64), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64)
- `DiscoverGroupRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `offset` (3, int64), `has_more` (4, bool)
- `FoundPartyMasterReq` — `master_uid` (1, int64)
- `FoundPartyMasterRes` — `result` (1, Result)
- `GetActChannelsReq` — `act_id` (1, string)
- `GetActChannelsRes` — `result` (1, Result), `act_cids` (2, string[])
- `GetActiveTabAndModulesRes` — `result` (1, Result), `f179076id` (1, string), `tabs_json` (2, string), `owner` (2, int64), `new_tabs_json` (3, string), `gameid` (3, string), `game_ids_fixed` (4, GameIdsFixed[]), `owner_country` (4, string), `chs` (5, RoomTabItem[]), `list` (6, GetActiveTabAndModulesRes$RoomInfo[])
- `GetAllCategoryChannelsReq` — `cat_id` (1, int32[]), `channel_owner_whitelist` (2, bool), `offset` (3, int32), `limit` (4, int32), `local_region_only` (5, bool)
- `GetAllCategoryChannelsRes` — `result` (1, Result), `offset` (3, int32), `total` (4, int32)
- `GetAllChannelsRes` — `cids` (1, string[]), `new_cids` (2, string[]), `good_cids` (3, string[])
- `GetAllChannels4RecommendRes` — `result` (1, Result), `channels` (10, Channel[])
- `GetAllGroupTabsReq` — `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64)
- `GetAllGroupTabsRes` — `result` (1, Result), `group_tabs` (10, GroupTab[])
- `GetAllLabelMetasRes` — `result` (1, Result), `labels` (2, Label[]), `tags` (3, RrecTagMeta[]), `carousel_label_ratio` (4, int64)
- `GetAllRoomsRes` — `rids` (1, string[])
- `GetAllTabsReq` — `ab_frame36` (1, bool), `firUseTime` (2, int64), `hardware` (3, ClientHardware), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64), `channel` (15, string), `first_enter_channel_list` (16, bool), `need_friends` (17, bool), `enter_fixed_cid` (18, string[]), `deep_link` (60, bool), `deep_link_cat` (61, int32), `deep_link_param` (62, DeepLinkParam), `top_tab_type` (100, int32)
- `GetAllTabsRes` — `result` (1, Result), `tabs` (2, Tab[])
- `GetAllTabs4BBSRes` — `result` (1, Result), `f179078id` (1, int64), `name` (2, string), `is_default` (3, bool), `cat_id` (4, int32), `top_tab_type` (5, int32), `party_tabs` (10, GetAllTabs4BBSRes$Item[]), `live_tabs` (11, GetAllTabs4BBSRes$Item[])
- `GetAllTopTabsReq` — `firUseTime` (1, int64), `first_enter_channel_list` (2, bool), `last_party_active_time` (3, int64), `last_live_active_time` (4, int64), `is_minor` (5, bool), `raw_deep_link` (8, string)
- `GetAllTopTabsRes` — `result` (1, Result), `top_tabs` (10, TopTab[])
- `GetBatchChannelList4ChatRoomReq` — `categorys` (1, uint32[]), `count` (2, int64)
- `GetBatchChannelList4ChatRoomRes` — `result` (1, Result)
- `GetCategoryChannelsReq` — `reqs` (1, GetCategoryData[]), `need_isolated` (2, bool)
- `GetCategoryChannelsRes` — `result` (1, Result), `ress` (2, GetCategoryData[])
- `GetChannelListAvatarsReq` — `limit` (1, int64)
- `GetChannelListAvatarsRes` — `result` (1, Result), `avatars` (10, string[])
- `GetChannelsReq` — `rids` (1, string[]), `tab` (2, int32), `channel` (15, string)
- `GetChannelsRes` — `rooms` (1, RoomTabItem[]), `tab` (2, int32), `result` (3, Result)
- `GetChannels4GameHomePageReq` — `game_id` (1, string), `page` (2, Page)
- `GetChannels4GameHomePageRes` — `result` (1, Result), `page` (2, Page), `channels` (10, RoomTabItem[]), `interval` (11, int64)
- `GetChannelsByCategoryReq` — `cat_id` (1, int32), `offset` (2, int32), `ret_num` (3, int32), `indie_gameid` (4, string)
- `GetChannelsByCategoryRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `offset` (3, int32), `has_more` (4, bool)
- `GetChannelsByContentTagReq` — `tag_id` (1, int64), `offset` (2, int32), `ret_num` (3, int32)
- `GetChannelsByContentTagRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `offset` (3, int32), `description` (4, string)
- `GetChannelsInGoodAnchorPoolRes` — `result` (1, Result), `new_channels` (10, RoomTabItem[]), `good_channels` (11, RoomTabItem[])
- `GetCurrentChannelsReq` — `uids` (1, int64[]), `need_room_items` (2, bool)
- `GetCurrentChannelsRes` — `result` (1, Result), `cids` (2, string[])
- `GetDiscoverPeopleTabItemsReq` — `page` (1, Page)
- `GetDiscoverPeopleTabItemsRes` — `result` (1, Result), `items` (2, DiscoverPeopleItem[]), `page` (3, Page)
- `GetDressUp3DRoomListReq` — `page` (1, Page)
- `GetDressUp3DRoomListRes` — `result` (1, Result), `page` (2, Page), `chs` (3, RoomTabItem[])
- `GetEntranceChannelListReq` — `limit` (1, int64), `firUseTime` (2, int64), `channel` (10, string), `cat_ids` (20, int32[]), `need_entrance_tab` (21, bool)
- `GetEntranceChannelListRes` — `result` (1, Result), `rooms` (2, RoomTabItem[]), `entrance_tab_list` (11, EntranceTab[])
- `GetEntranceRoomListReq` — `limit` (1, int64)
- `GetEntranceRoomListRes` — `result` (1, Result), `rooms` (2, RoomTabItem[])
- `GetGameConveneStatusReq` — `game_id` (1, string), `cid` (2, string)
- `GetGameConveneStatusRes` — `result` (1, Result), `game_convene_status` (10, int32)
- `GetGangUpHallChannelsRes` — `result` (1, Result), `rooms` (2, RoomTabItem[])
- `GetGangupRoomListReq` — `offset` (1, int64), `limit` (2, int64), `gender` (10, int32), `gids` (11, string[]), `sex` (12, string), `tab_id` (14, int64), `page` (20, Page)
- `GetGangupRoomListRes` — `result` (1, Result), `rooms` (10, RoomTabItem[]), `has_more` (11, bool), `page` (12, Page)
- `GetGangupRoomPanelRes` — `result` (1, Result), `rooms` (2, RoomTabItem[]), `has_more` (3, bool)
- `GetGangupTabReq` — `gids` (1, string[]), `sex` (2, string), `tab_id` (4, int64)
- `GetGangupTabRes` — `result` (1, Result), `tab` (10, Tab)
- `GetGlobalTabCountryListReq` — `page` (1, Page), `top_tab_type` (2, int32), `channel` (3, string), `tab_id` (4, int64)
- `GetGlobalTabCountryListRes` — `result` (1, Result), `country_codes` (2, string[]), `page` (10, Page)
- `GetGoodChannels4IncreaseReq` — `limit` (1, int32)
- `GetGoodChannels4IncreaseRes` — `result` (1, Result), `channels` (2, RoomTabItem[])
- `GetGroupChannelsByTagIDReq` — `tag_id` (1, int64), `offset` (2, int64), `limit` (3, int64)
- `GetGroupChannelsByTagIDRes` — `result` (1, Result), `channels` (10, RoomTabItem[]), `offset` (11, int64), `has_more` (12, bool), `total` (13, int64)
- `GetGroupTabReq` — `tab_id` (1, int64), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64)
- `GetGroupTabRes` — `result` (1, Result), `group_tab` (10, GroupTab)
- `GetKTVChannelListReq` — `offset` (1, int64), `limit` (2, int64)
- `GetKTVRoomBySongReq` — `song` (1, string), `limit` (2, int32)
- `GetKTVRoomBySongRes` — `result` (1, Result), `channels` (2, RoomTabItem[])
- `GetKTVRoomListReq` — `offset` (1, int64), `limit` (2, int64)
- `GetLiveRecTabChannelsReq` — `longitude` (10, double), `latitude` (11, double), `channel` (12, string), `first_use_time` (13, int64)
- `GetLiveRecTabChannelsRes` — `result` (1, Result), `channels` (10, RoomTabItem[])
- `GetLiveRoomMiddleInfosReq` — `cids` (1, string[])
- `GetLiveRoomMiddleInfosRes` — `result` (1, Result)
- `GetLudoGameInfoReq` — `uid` (1, int64)
- `GetLudoGameInfoRes` — `result` (1, Result), `is_newbie` (10, bool), `total_count` (11, int32)
- `GetModule4GhpReq` — `limit` (1, int64), `module_type` (2, int32), `longitude` (3, double), `latitude` (4, double)
- `GetModule4GhpRes` — `result` (1, Result), `channels` (10, RoomTabItem[])
- `GetModuleChannelsReq` — `module_id` (1, int64), `offset` (2, int64), `page_num` (3, int64), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `from` (14, int32), `first_city_time` (15, int64), `channel` (16, string), `room_country` (17, string), `ab_frame36` (50, bool)
- `GetModuleChannelsRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `offset` (3, int64), `party_masters` (4, PartyMaster[]), `has_more` (8, bool), `token` (9, string), `room_countries` (10, string[])
- `GetMultiVideoMainPageRes` — `result` (1, Result), `cid` (2, string), `total_player_num` (3, int32), `middleware_info` (4, string), `cid_info` (5, RoomTabItem)
- `GetMultiVideoRoomsReq` — `offset` (1, int64)
- `GetMultiVideoRoomsRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `offset` (3, int64), `has_more` (4, bool)
- `GetNearbyChannelListReq` — `lng` (1, double), `lat` (2, double), `offset` (3, int64), `limit` (4, int64)
- `GetNearbyChannelPanelReq` — `lng` (1, double), `lat` (2, double)
- `GetNearbyRoomListReq` — `lng` (1, double), `lat` (2, double), `offset` (3, int64), `limit` (4, int64)
- `GetNearbyRoomPanelReq` — `lng` (1, double), `lat` (2, double)
- `GetNTRoomsRes` — `result` (1, Result), `rooms` (2, RoomTabItem[]), `ab_action` (11, int64)
- `GetNTYouMightLikeRoomsReq` — `fetch_num` (1, int64)
- `GetNTYouMightLikeRoomsRes` — `result` (1, Result), `rooms` (2, RoomTabItem[])
- `GetOpChannelListReq` — `rids` (1, string[]), `card_id` (2, int64)
- `GetOpRoomListReq` — `rids` (1, string[]), `card_id` (2, int64)
- `GetPartyMasterReq` — `page` (1, Page)
- `GetPartyMasterRes` — `result` (1, Result), `page` (2, Page), `party_master` (10, PartyMaster[])
- `GetPersonalizedRecomInfoRes` — `result` (1, Result), `is_display_switch` (10, bool), `recom_status` (11, bool)
- `GetPreviewRoomListReq` — `page` (1, Page)
- `GetPreviewRoomListRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `page` (3, Page)
- `GetRadioChannelRes` — `result` (1, Result), `rid` (2, string), `token` (3, string), `user` (4, User)
- `GetRadioPostRes` — `result` (1, Result), `img_urls` (2, string[])
- `GetRadioRoomRes` — `result` (1, Result), `rid` (2, string), `token` (3, string), `user` (4, User)
- `GetRankInfoRes` — `result` (1, Result), `rank_info` (10, RankInfo)
- `GetRoomEnterVipLevelReq` — `owner_uid` (1, int64)
- `GetRoomEnterVipLevelRes` — `result` (1, Result), `vip_level` (10, int64)
- `GetRoomListReq` — `cursor` (1, string), `limit` (2, int64)
- `GetRoomListRes` — `cursor` (1, string), `rooms` (2, RoomTabItem[])
- `GetRoomTabItemsReq` — `channel_ids` (1, string[])
- `GetRoomTabItemsRes` — `result` (1, Result), `channels` (2, RoomTabItem[])
- `GetRoomTabItems4RealTimeReq` — `game_id` (1, string), `cids` (2, string[])
- `GetRoomTabItems4RealTimeRes` — `result` (1, Result), `interval` (11, int64)
- `GetRoomsReq` — `rids` (1, string[]), `tab` (2, int32)
- `GetRoomsRes` — `rooms` (1, RoomTabItem[]), `tab` (2, int32)
- `GetSearchRecommendChannelsReq` — `channel` (1, string)
- `GetSearchRecommendChannelsRes` — `result` (1, Result), `channels` (10, SearchChannelItem[])
- `GetSongChannelsReq` — `offset` (1, int32), `limit` (2, int32)
- `GetSongChannelsRes` — `result` (1, Result), `channels` (2, SongChannel[])
- `GetTabReq` — `tab_id` (1, int64), `firUseTime` (2, int64), `hardware` (3, ClientHardware), `longitude` (10, double), `latitude` (11, double), `country` (12, string), `city` (13, string), `first_city_time` (14, int64), `channel` (15, string), `first_enter_channel_list` (16, bool), `need_friends` (17, bool), `enter_fixed_cid` (18, string[]), `fixed_top_game_id` (19, string), `is_minor` (20, bool), `ab_frame36` (50, bool), `deep_link` (60, bool), `deep_link_cat` (61, int32), `deep_link_param` (62, DeepLinkParam), `new_deep_link_param` (63, NewDeepLinkParam), `raw_deep_link` (70, string), `top_tab_type` (100, int32), `room_country` (101, string), `room_style` (102, int32), `ext_gang_up` (150, V5GangUpParam)
- `GetTabRes` — `result` (1, Result), `tab` (2, Tab), `v5_tab` (3, V5Tab), `user_identity` (4, int32)
- `GetTabByCatIdReq` — `page` (1, Page), `cat` (2, ECategory), `algo_spec` (3, string), `deeplink` (4, string)
- `GetTabByCatIdRes` — `result` (1, Result), `page` (2, Page), `chs` (10, RoomTabItem[]), `token` (11, string)
- `GetTabChannelsReq` — `tab_id` (1, int64), `offset` (2, int64), `only_video` (3, bool), `longitude` (10, double), `latitude` (11, double), `channel` (15, string), `fixed_top_game_id` (16, string), `is_minor` (17, bool), `ab_frame36` (50, bool), `top_tab_type` (100, int32), `room_country` (101, string), `big_style` (102, bool), `room_style` (103, int32), `ext_gang_up` (150, V5GangUpParam)
- `GetTabChannelsRes` — `result` (1, Result), `channels` (2, RoomTabItem[]), `offset` (3, int64), `has_more` (8, bool), `token` (9, string), `Items` (20, V5SortItem[]), `user_identity` (21, int32)
- `GetTopImChannelsResponse` — `result` (1, Result), `items` (10, TopImChannelItem[])
- `GetUserRecentlyHistoryReq` — `gid` (1, string)
- `GetUserRecentlyHistoryRes` — `result` (1, Result), `cid` (2, string)
- `GetV5AllLabelsRes` — `result` (1, Result), `labels` (2, V5Label[]), `tags` (3, RrecTagMeta[]), `room_plugin_icons` (10, V6RoomPluginIcon[])
- `GetVoiceChatInviteMsgReq` — `hdid` (1, string)
- `GoodChRecomReq` — `is_new_user` (1, bool), `room_type` (2, int32)
- `GoodChRecomRes` — `result` (1, Result), `channel` (2, RoomTabItem)
- `ImRecomReq` — `limit` (1, int32), `im_recom_types` (2, int32[])
- `ImRecomRes` — `result` (1, Result), `is_group_discover` (2, bool), `channels` (10, RoomTabItem[]), `user_identity` (12, int32), `token` (100, string)
- `IMRecomV2Req` — `chat_uids` (1, int64[])
- `IMRecomV2Res` — `result` (1, Result), `recom_users` (10, RecomUser[]), `hot_room` (11, RoomTabItem), `recom_users_title` (12, string), `identity` (13, int32)
- `IncrSyncLabelReq` — `sync_time` (5, int64)
- `IncrSyncLabelRes` — `result` (1, Result), `sync_time` (10, int64), `tags` (11, RrecTagMeta[])
- `InitChannelsReq` — `sex` (2, uint32), `age` (3, uint32), `region` (4, string), `join` (5, bool), `is_reviewer` (6, bool), `first_use_time` (7, int64), `channel` (15, string)
- `InitChannelsRes` — `rooms` (1, RoomTabItem[]), `rids` (2, string[]), `page_size` (3, int64), `result` (4, Result)
- `InitRoomsReq` — `sex` (2, uint32), `age` (3, uint32), `region` (4, string), `join` (5, bool), `is_reviewer` (6, bool)
- `InitRoomsRes` — `rooms` (1, RoomTabItem[]), `rids` (2, string[]), `page_size` (3, int64)
- `MultiVideoMatchReq` — `match_type` (1, int32)
- `MultiVideoMatchRes` — `result` (1, Result), `cid` (2, string)
- `NotifyKTVSongChangeReq` — `songs` (1, RoomSong[])
- `NtAudioMatchReq` — `matched_card_history` (1, NtAudioMatchCard[])
- `NtAudioMatchRes` — `result` (1, Result), `matched_card` (2, NtAudioMatchCard)
- `NtStoryTabAggregateEntranceRes` — `result` (1, Result), `banner_link` (2, string), `banner_img` (3, string)
- `PopupRecomReq` — `new_strategy` (1, bool), `tab_type` (2, int32)
- `PopupRecomRes` — `result` (1, Result), `channel` (2, RoomTabItem)
- `QuickMatchOneReq` — `match_gid` (1, string), `source_entry` (2, int32), `been_ktv` (10, bool), `ctype` (11, bool), `match_gameids` (12, string[])
- `QuickMatchOneRes` — `result` (1, Result), `cid` (2, string), `need_seat_enabled` (3, bool), `need_seat` (4, bool)
- `QuickMatchOne4ClientReq` — `match_gid` (1, string), `source_entry` (2, int32), `sex` (3, string)
- `QuickMatchOne4ClientRes` — `result` (1, Result), `cid` (10, string)
- `QuickSwitchInnerRoomReq` — `page` (1, Page), `path` (2, QuickSwitchPath), `gid` (3, string)
- `QuickSwitchInnerRoomRes` — `result` (1, Result), `page` (2, Page), `rooms` (10, RoomTabItem[])
- `RandomRecomReq` — `cat_id` (1, int32), `num` (2, int32)
- `RandomRecomRes` — `result` (1, Result), `channels` (2, RoomTabItem[])
- `RecomRoomsForMeRes` — `result` (1, Result), `rooms` (10, RoomTabItem[])
- `RecordActChannelReq` — `cid` (1, string), `act_id` (2, string)
- `RecordActChannelRes` — `result` (1, Result)
- `ReportChannelRealTimeInfoReq` — `cid` (1, string), `song` (2, string), `background_music` (3, string)
- `ReportChannelRealTimeInfoRes` — `result` (1, Result)
- `ReportChannelSongReq` — `cid` (1, string), `song` (2, string), `duration` (3, int64)
- `ReportChannelSongRes` — `result` (1, Result)
- `ReportGameConveneStatusReq` — `game_id` (1, string), `cid` (2, string), `game_convene_status` (3, int32)
- `ReportGameConveneStatusRes` — `result` (1, Result)
- `SetGangupStatusReq` — `status` (1, int64)
- `SetGangupStatusRes` — `result` (1, Result)
- `ShowPartyFrameAtBottomRes` — `result` (1, Result), `show` (2, bool)
- `UpdatePersonalizedRecomInfoReq` — `recom_status` (1, bool)
- `UpdatePersonalizedRecomInfoRes` — `result` (1, Result)
- `UpdateRoomRecomInfoReq` — `cid` (1, string), `not_allowed_recom` (2, bool)
- `UpdateRoomRecomInfoRes` — `result` (1, Result)

### `net.ihago.room.srv.celebration` — Celebration

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BuyCustomizedBackgroundPackage | `room.srv.celebration.buy_customized_background_package` | `BuyCustomizedBackgroundPackageReq.java` | `BuyCustomizedBackgroundPackageRes.java` | `?` |
| DeleteRoomBackgroundList | `room.srv.celebration.delete_room_background_list` | `DeleteRoomBackgroundListReq.java` | `DeleteRoomBackgroundListRes.java` | `?` |
| GetRoomBackgroundList | `room.srv.celebration.get_room_background_list` | `GetRoomBackgroundListReq.java` | `GetRoomBackgroundListRes.java` | `?` |
| GetRoomEasyAtmosphereGift | `room.srv.celebration.get_room_easy_atmosphere_gift` | `GetRoomEasyAtmosphereGiftReq.java` | `GetRoomEasyAtmosphereGiftRes.java` | `?` |
| GetRoomPrivilegeConf | `room.srv.celebration.get_room_privilege_conf` | `GetRoomPrivilegeConfReq.java` | `GetRoomPrivilegeConfRes.java` | `?` |
| GetUserEasySwitchFaceGiftAndStatus | `room.srv.celebration.get_user_easy_switch_face_gift_and_status` | `GetUserEasySwitchFaceGiftAndStatusReq.java` | `GetUserEasySwitchFaceGiftAndStatusRes.java` | `?` |
| SetCustomizedBackgroundImageInvalid | `room.srv.celebration.set_customized_background_image_invalid` | `SetCustomizedBackgroundImageInvalidReq.java` | `SetCustomizedBackgroundImageInvalidRes.java` | `?` |
| SetRoomConf | `room.srv.celebration.set_room_conf` | `SetRoomConfReq.java` | `SetRoomConfRes.java` | `?` |
| UploadCustomizedBackground | `room.srv.celebration.upload_customized_background` | `UploadCustomizedBackgroundReq.java` | `UploadCustomizedBackgroundRes.java` | `?` |

- `BuyCustomizedBackgroundPackageReq` — `pack_type` (1, int32), `is_renew` (11, bool)
- `BuyCustomizedBackgroundPackageRes` — `result` (1, Result), `new_remain_secs` (2, int64)
- `DeleteRoomBackgroundListReq` — `number` (1, int64), `serial` (2, string)
- `DeleteRoomBackgroundListRes` — `result` (1, Result)
- `GetRoomBackgroundListRes` — `result` (1, Result), `current_bg_type` (2, int32), `privilege` (10, RoomPrivilege), `pre_set_bg_list` (11, PreSetBackgroundInfo[]), `customized_upload_bg_list` (12, CustomizedBackgroundInfo), `customized_word_content` (13, CustomizeWordContent), `text_color` (14, TextColor), `basic_layout_url` (21, BasicLayoutURL)
- `GetRoomEasyAtmosphereGiftReq` — `plugin_type` (1, int32)
- `GetRoomEasyAtmosphereGiftRes` — `result` (1, Result), `gifts` (12, EasyGift[])
- `GetRoomPrivilegeConfRes` — `result` (1, Result), `pack_type` (10, int32), `expire_sec` (11, int64), `diamond` (12, int64)
- `GetUserEasySwitchFaceGiftAndStatusRes` — `result` (1, Result), `gifts` (11, EasyGift[])
- `SetCustomizedBackgroundImageInvalidReq` — `punish_cb_type` (1, int32), `serial` (2, string[]), `reason` (3, string), `content` (4, string), `urls` (5, string[]), `report_uid` (6, int64), `punish_uid` (7, int64), `report_time` (8, int64), `cid` (9, string)
- `SetCustomizedBackgroundImageInvalidRes` — `result` (1, Result)
- `SetRoomConfReq` — `set_field` (1, RoomConf), `field` (2, RoomConf)
- `SetRoomConfRes` — `result` (1, Result)
- `UploadCustomizedBackgroundReq` — `number` (1, int32), `url` (2, string)
- `UploadCustomizedBackgroundRes` — `result` (1, Result), `serial` (11, string)

### `net.ihago.room.srv.discover_players` — DiscoverPlayers

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| DiscoverPlayers | `room.srv.discover_players.discover_players` | `DiscoverPlayersReq.java` | `DiscoverPlayersRes.java` | `?` |
| GetEntrance | `room.srv.discover_players.get_entrance` | `GetEntranceReq.java` | `GetEntranceRes.java` | `?` |

- `DiscoverPlayersReq` — `sex` (1, int64), `min_age` (2, int32), `max_age` (3, int32), `nearby` (4, bool), `page` (5, Page), `game_ids` (6, string[]), `refresh` (7, bool)
- `DiscoverPlayersRes` — `result` (1, Result), `list` (10, PlayerItem[]), `page` (11, Page)
- `GetEntranceRes` — `result` (1, Result), `list` (10, PlayerItem[])

### `net.ihago.room.srv.follow` — FRelation

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AddBlack | `room.srv.follow.add_black` | `AddBlackReq.java` | `AddBlackRes.java` | `?` |
| AddFakeFans | `room.srv.follow.add_fake_fans` | `AddFakeFansReq.java` | `AddFakeFansRes.java` | `?` |
| AddFriend | `room.srv.follow.add_friend` | `AddFriendReq.java` | `AddFriendRes.java` | `?` |
| BatchFollow | `room.srv.follow.batch_follow` | `BatchFollowReq.java` | `BatchFollowRes.java` | `?` |
| BatchGetBlackList | `room.srv.follow.batch_get_black_list` | `BatchGetBlackListReq.java` | `BatchGetBlackListRes.java` | `?` |
| BatchGetFansNum | `room.srv.follow.batch_get_fans_num` | `BatchGetFansNumReq.java` | `BatchGetFansNumRes.java` | `?` |
| CheckInBlack | `room.srv.follow.check_in_black` | `CheckInBlackReq.java` | `CheckInBlackRes.java` | `?` |
| ClearAllFans | `room.srv.follow.clear_all_fans` | `ClearAllFansReq.java` | `ClearAllFansRes.java` | `?` |
| GetBlackList | `room.srv.follow.get_black_list` | `GetBlackListReq.java` | `GetBlackListRes.java` | `?` |
| GetCommonFollowList | `room.srv.follow.get_common_follow_list` | `GetCommonFollowListReq.java` | `GetCommonFollowListRes.java` | `?` |
| GetEntranceNotice | `room.srv.follow.get_entrance_notice` | `GetEntranceNoticeReq.java` | `GetEntranceNoticeRes.java` | `?` |
| GetFriendRequest | `room.srv.follow.get_friend_request` | `GetFriendRequestReq.java` | `GetFriendRequestRes.java` | `?` |
| GetFullRelations | `room.srv.follow.get_full_relations` | `GetFullRelationsReq.java` | `GetFullRelationsRes.java` | `?` |
| GetInviteByUID | `room.srv.follow.get_invite_by_uid` | `GetInviteByUIDReq.java` | `GetInviteByUIDRes.java` | `?` |
| GetInviteUID | `room.srv.follow.get_invite_uid` | `GetInviteUIDReq.java` | `GetInviteUIDRes.java` | `?` |
| GetNoticeUserChannelInfo | `room.srv.follow.get_notice_user_channel_info` | `GetNoticeUserChannelInfoReq.java` | `GetNoticeUserChannelInfoRes.java` | `?` |
| GetNoticeUserInfo | `room.srv.follow.get_notice_user_info` | `GetNoticeUserInfoReq.java` | `GetNoticeUserInfoRes.java` | `?` |
| GetRelation | `room.srv.follow.get_relation` | `GetRelationReq.java` | `GetRelationRes.java` | `?` |
| GetSecondaryRelation | `room.srv.follow.get_secondary_relation` | `GetSecondaryRelationReq.java` | `GetSecondaryRelationRes.java` | `?` |
| GetUserDataCard | `room.srv.follow.get_user_data_card` | `GetUserDataCardReq.java` | — | `?` |
| Invite | `room.srv.follow.invite` | `InviteReq.java` | `InviteRes.java` | `?` |
| InviteFans | `room.srv.follow.invite_fans` | `InviteFansReq.java` | `InviteFansRes.java` | `?` |
| IsEverUnFollowed | `room.srv.follow.is_ever_un_followed` | `IsEverUnFollowedReq.java` | `IsEverUnFollowedRes.java` | `?` |
| IsUpgrade | `room.srv.follow.is_upgrade` | `IsUpgradeReq.java` | `IsUpgradeRes.java` | `?` |
| MakeFriend | `room.srv.follow.make_friend` | `MakeFriendReq.java` | `MakeFriendRes.java` | `?` |
| ManuallyUpgrade | `room.srv.follow.manually_upgrade` | `ManuallyUpgradeReq.java` | `ManuallyUpgradeRes.java` | `?` |
| PullBifollowList | `room.srv.follow.pull_bifollow_list` | `PullBifollowListReq.java` | `PullBifollowListRes.java` | `?` |
| PullFansList | `room.srv.follow.pull_fans_list` | `PullFansListReq.java` | `PullFansListRes.java` | `?` |
| PullFansRange | `room.srv.follow.pull_fans_range` | `PullFansRangeReq.java` | `PullFansRangeRes.java` | `?` |
| PullFollowList | `room.srv.follow.pull_follow_list` | `PullFollowListReq.java` | `PullFollowListRes.java` | `?` |
| PullFollowRange | `room.srv.follow.pull_follow_range` | `PullFollowRangeReq.java` | `PullFollowRangeRes.java` | `?` |
| PullFriendsList | `room.srv.follow.pull_friends_list` | `PullFriendsReq.java` | `PullFriendsRes.java` | `?` |
| PullFriendsRange | `room.srv.follow.pull_friends_range` | `PullFriendsRangeReq.java` | `PullFriendsRangeRes.java` | `?` |
| PullNewFans | `room.srv.follow.pull_new_fans` | `PullNewFansReq.java` | `PullNewFansRes.java` | `?` |
| PullNewFansAndFriends | `room.srv.follow.pull_new_fans_and_friends` | `PullNewFansAndFriendsReq.java` | `PullNewFansAndFriendsRes.java` | `?` |
| PullNoticeChannelList | `room.srv.follow.pull_notice_channel_list` | `PullNoticeChannelListReq.java` | `PullNoticeChannelListRes.java` | `?` |
| PullNoticeList | `room.srv.follow.pull_notice_list` | `PullNoticeListReq.java` | `PullNoticeListRes.java` | `?` |
| RemoveBlack | `room.srv.follow.remove_black` | `RemoveBlackReq.java` | `RemoveBlackRes.java` | `?` |
| SetFollow | `room.srv.follow.set_follow` | `SetFollowReq.java` | `SetFollowRes.java` | `?` |
| UnFollow | `room.srv.follow.un_follow` | `UnFollowReq.java` | `UnFollowRes.java` | `?` |

- `AddBlackReq` — `black_uid` (11, int64[])
- `AddBlackRes` — `result` (1, Result), `suc_uid` (11, int64[]), `fail_uid` (12, int64[])
- `AddFakeFansReq` — `target_uid` (1, int64), `fake_fans` (2, int64[])
- `AddFakeFansRes` — `res` (1, Result)
- `AddFriendReq` — `uid` (11, int64), `to_uid` (12, int64)
- `AddFriendRes` — `result` (1, Result)
- `BatchFollowReq` — `uids` (11, int64[]), `path` (12, int32)
- `BatchFollowRes` — `res` (1, Result)
- `BatchGetBlackListReq` — `uids` (11, int64[])
- `BatchGetBlackListRes` — `result` (1, Result), `user_blacklist` (11, BatchBlacklist[])
- `BatchGetFansNumReq` — `uids` (11, int64[])
- `BatchGetFansNumRes` — `result` (1, Result), `fans_nums` (11, int64[])
- `CheckInBlackReq` — `uid` (11, int64), `to_uid` (12, int64)
- `CheckInBlackRes` — `result` (1, Result), `InBlacklist` (11, bool)
- `ClearAllFansReq` — `anchor_uid` (1, int64), `all` (2, bool), `fans_uids` (3, int64[])
- `ClearAllFansRes` — `res` (1, Result)
- `GetBlackListReq` — `uid` (11, int64), `offset` (12, int64), `limit` (13, int64)
- `GetBlackListRes` — `result` (1, Result), `list` (11, BlacklistInfo[])
- `GetCommonFollowListReq` — `page` (1, Page), `uid` (2, int64), `target` (3, int64)
- `GetCommonFollowListRes` — `res` (1, Result), `page` (2, Page), `users` (11, UserInfo[])
- `GetEntranceNoticeReq` — `user` (1, User), `app_version` (2, string)
- `GetEntranceNoticeRes` — `err` (1, Error), `users` (3, NoticeUserInfo[]), `token` (4, string)
- `GetFriendRequestReq` — `uid` (11, int64), `offset` (12, int64), `limit` (13, int64), `start_time` (14, int64), `end_time` (15, int64)
- `GetFriendRequestRes` — `result` (1, Result), `FriendReqs` (11, FriendRequest[])
- `GetFullRelationsReq` — `uid` (1, int64), `uids` (2, int64[])
- `GetFullRelationsRes` — `res` (1, Result), `relations` (10, int64[])
- `GetInviteByUIDReq` — `uid` (11, int64), `offset` (12, int64), `limit` (13, int64), `start_time` (14, int64), `end_time` (15, int64)
- `GetInviteByUIDRes` — `result` (1, Result), `uids` (11, int64[])
- `GetInviteUIDReq` — `uid` (11, int64)
- `GetInviteUIDRes` — `result` (1, Result), `invite_uid` (11, int64)
- `GetNoticeUserChannelInfoReq` — `uids` (1, int64[])
- `GetNoticeUserChannelInfoRes` — `res` (1, Result), `list` (10, NoticeChannelInfo[])
- `GetNoticeUserInfoReq` — `uids` (1, int64[])
- `GetNoticeUserInfoRes` — `err` (1, Error), `users` (2, NoticeUserInfo[])
- `GetRelationReq` — `uids` (1, int64[])
- `GetRelationRes` — `err` (1, Error), `relations` (2, Relation[])
- `GetSecondaryRelationReq` — `uid` (1, int64), `target` (2, int64)
- `GetSecondaryRelationRes` — `res` (1, Result), `text` (10, string), `users` (11, UserInfo[]), `type` (12, int32)
- `GetUserDataCardReq` — `uid` (1, int64)
- `InviteReq` — `uid` (1, int64), `url` (2, string), `old` (3, bool), `media_source` (4, string)
- `InviteRes` — `result` (1, Result), `uid` (10, int64)
- `InviteFansReq` — `pid` (1, string), `count` (2, int32), `path` (3, int32)
- `InviteFansRes` — `res` (1, Result)
- `IsEverUnFollowedReq` — `uid` (1, int64), `uids` (2, int64[])
- `IsEverUnFollowedRes` — `res` (1, Result), `unfollowed` (10, bool[])
- `IsUpgradeReq` — `uid` (1, int64)
- `IsUpgradeRes` — `res` (1, Result), `upgraded` (2, bool)
- `MakeFriendReq` — `uid` (11, int64), `to_uid` (12, int64)
- `MakeFriendRes` — `result` (1, Result)
- `ManuallyUpgradeReq` — `uids` (1, int64[])
- `ManuallyUpgradeRes` — `res` (1, Result)
- `PullBifollowListReq` — `ignore_status` (1, bool), `cur_page` (2, int64)
- `PullBifollowListRes` — `err` (1, Error), `users` (2, BifollowUserInfo[]), `page_size` (3, int64), `total` (4, int64)
- `PullFansListReq` — `uid` (1, int64), `cur_page` (2, int64), `next` (3, int64), `timestamp` (4, int64), `get_relation` (5, bool), `get_new_fans_flag` (6, bool)
- `PullFansListRes` — `err` (1, Error), `page_size` (2, int64), `total` (3, int64), `users` (4, FansUserInfo[]), `timestamp` (5, int64), `next` (6, int64)
- `PullFansRangeReq` — `uid` (1, int64), `page` (2, Page), `next` (3, int64), `timestamp` (4, int64), `get_relation` (5, bool), `get_new_fans_flag` (6, bool)
- `PullFansRangeRes` — `result` (1, Result), `page` (2, Page), `users` (4, FansUserInfo[]), `timestamp` (5, int64), `next` (6, int64)
- `PullFollowListReq` — `uid` (1, int64), `version` (2, int64), `cur_page` (3, int64), `get_relation` (4, bool), `get_time` (5, bool)
- `PullFollowListRes` — `err` (1, Error), `version` (2, int64), `users` (3, FollowUserInfo[]), `page_size` (4, int64), `total` (5, int64)
- `PullFollowRangeReq` — `uid` (1, int64), `get_relation` (2, bool), `page` (3, Page), `get_time` (5, bool)
- `PullFollowRangeRes` — `result` (1, Result), `page` (2, Page), `users` (10, FollowUserInfo[])
- `PullFriendsReq` — `uid` (1, int64), `version` (2, int64), `timestamp` (3, int64), `not_get_new_friends` (4, bool)
- `PullFriendsRes` — `res` (1, Result), `uids` (10, int64[]), `version` (11, int64), `first` (12, bool), `new_friends` (13, int64[]), `timestamp` (14, int64), `users` (15, FriendUserInfo[])
- `PullFriendsRangeReq` — `uid` (1, int64), `page` (2, Page), `timestamp` (3, int64), `not_get_new_friends` (4, bool), `version` (5, int64)
- `PullFriendsRangeRes` — `result` (1, Result), `page` (2, Page), `users` (10, FriendUserInfo[]), `new_friends` (11, int64[]), `timestamp` (12, int64), `version` (13, int64)
- `PullNewFansReq` — `uid` (1, int64), `timestamp` (2, int64)
- `PullNewFansRes` — `res` (1, Result), `total` (10, int32), `timestamp` (11, int64)
- `PullNewFansAndFriendsReq` — `uid` (1, int64), `fans_timestamp` (2, int64), `friends_timestamp` (3, int64)
- `PullNewFansAndFriendsRes` — `res` (1, Result), `fans_timestamp` (11, int64), `friends_timestamp` (12, int64), `fans_num` (13, int32), `friends_num` (14, int32)
- `PullNoticeChannelListReq` — `user` (1, User), `limit` (2, int32), `onlyNoLock` (3, bool), `need_friends` (4, bool)
- `PullNoticeChannelListRes` — `res` (1, Result), `uids` (10, int64[]), `list` (11, NoticeChannelInfo[]), `page_size` (12, int64), `token` (13, string)
- `PullNoticeListReq` — `user` (1, User), `app_version` (2, string), `limit` (3, int32), `onlyNoLock` (4, bool)
- `PullNoticeListRes` — `err` (1, Error), `uids` (2, int64[]), `users` (3, NoticeUserInfo[]), `page_size` (4, int64), `token` (5, string)
- `RemoveBlackReq` — `black_uid` (1, int64)
- `RemoveBlackRes` — `result` (1, Result)
- `SetFollowReq` — `uid` (1, int64), `path` (2, int32), `f179122h5` (3, bool)
- `SetFollowRes` — `err` (1, Error), `info` (2, FollowUserInfo)
- `UnFollowReq` — `uid` (1, int64)
- `UnFollowRes` — `err` (1, Error), `relation` (2, int64)

### `net.ihago.room.srv.makefriend` — Friend

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ChangeToShowAnimationStage | `room.srv.makefriend.change_to_show_animation_stage` | `ChangeToShowAnimationStageReq.java` | `ChangeToShowAnimationStageRes.java` | `?` |
| GetCallBackReward | `room.srv.makefriend.get_call_back_reward` | `GetCallBackRewardReq.java` | `GetCallBackRewardRes.java` | `?` |
| GetCallBackRewardConfig | `room.srv.makefriend.get_call_back_reward_config` | `GetCallBackRewardConfigReq.java` | `GetCallBackRewardConfigRes.java` | `?` |
| GetConfig | `room.srv.makefriend.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetRoundInfo | `room.srv.makefriend.get_round_info` | `GetRoundInfoReq.java` | `GetRoundInfoRes.java` | `?` |
| GetVipSeatGiftData | `room.srv.makefriend.get_vip_seat_gift_data` | `GetVipSeatGiftDataReq.java` | `GetVipSeatGiftDataRes.java` | `?` |
| NewRound | `room.srv.makefriend.new_round` | `NewRoundReq.java` | `NewRoundRes.java` | `?` |
| PublishResult | `room.srv.makefriend.publish_result` | `PublishResultReq.java` | `PublishResultRes.java` | `?` |
| QueueGet | `room.srv.makefriend.queue_get` | `QueueGetReq.java` | `QueueGetRes.java` | `?` |
| QueueJoin | `room.srv.makefriend.queue_join` | `QueueJoinReq.java` | `QueueJoinRes.java` | `?` |
| QueueJoinStatus | `room.srv.makefriend.queue_join_status` | `QueueJoinStatusReq.java` | `QueueJoinStatusRes.java` | `?` |
| QueueMemberDel | `room.srv.makefriend.queue_member_del` | `QueueMemberDelReq.java` | `QueueMemberDelRes.java` | `?` |
| QueueResort | `room.srv.makefriend.queue_resort` | `QueueResortReq.java` | `QueueResortRes.java` | `?` |
| SelectFriend | `room.srv.makefriend.select_friend` | `SelectFriendReq.java` | `SelectFriendRes.java` | `?` |
| SetAutomaticOnMic | `room.srv.makefriend.set_automatic_on_mic` | `SetAutomaticOnMicReq.java` | `SetAutomaticOnMicRes.java` | `?` |
| StartPublishResult | `room.srv.makefriend.start_publish_result` | `StartPublishResultReq.java` | `StartPublishResultRes.java` | `?` |
| StartSelectFriend | `room.srv.makefriend.start_select_friend` | `StartSelectFriendReq.java` | `StartSelectFriendRes.java` | `?` |

- `ChangeToShowAnimationStageRes` — `result` (1, Result)
- `GetCallBackRewardRes` — `result` (1, Result), `reward_list` (10, CommodityReward[])
- `GetCallBackRewardConfigRes` — `result` (1, Result), `reward_list` (10, CommodityReward[])
- `GetConfigRes` — `result` (1, Result), `is_queue_white_room` (10, bool), `jump_queue_least_diamond` (11, int64), `show_configs` (21, CPShowConfig[]), `charm_animation_levels` (22, CPShowConfig[]), `cp_diamond` (31, CPDiamond), `host_gift_ids` (41, int64[]), `vip_diamond` (51, int64), `love_confession_stage_duration_sec` (52, int64), `love_val_animation_levels` (55, CPShowConfig[]), `introduction_url` (56, string), `love_value_config` (57, LoveValueConfig), `become_couple` (60, bool), `trigger_hold_hands_animation` (61, bool), `love_val_icon` (62, string)
- `GetRoundInfoReq` — `uid` (1, int64)
- `GetRoundInfoRes` — `res` (1, Result), `cp_values` (2, CPData[]), `user_data` (3, CPData), `status` (10, RoundStatus), `select_friends` (11, FriendInfo[]), `publish_friends` (12, FriendInfo[]), `hasIntroduce` (13, bool), `select_mic_list` (14, SelectMicList)
- `GetVipSeatGiftDataReq` — `uid` (1, int64)
- `GetVipSeatGiftDataRes` — `result` (1, Result), `diamonds` (11, int64), `room_highest_uid` (21, int64), `room_highest_diamonds` (22, int64)
- `NewRoundRes` — `res` (1, Result)
- `PublishResultReq` — `uids` (1, int64[])
- `PublishResultRes` — `res` (1, Result)
- `QueueGetReq` — `page` (1, Page), `ret_uid_joined` (2, bool)
- `QueueGetRes` — `result` (1, Result), `page` (2, Page), `users` (10, UserInfo[]), `is_uid_joined` (11, bool), `current_top_gift` (22, int64), `forbid_automatic_seat` (31, bool)
- `QueueJoinRes` — `result` (1, Result)
- `QueueJoinStatusRes` — `result` (1, Result), `is_user_can_seat` (10, bool)
- `QueueMemberDelReq` — `uid` (1, int64)
- `QueueMemberDelRes` — `result` (1, Result)
- `QueueResortReq` — `sort_uid` (1, int64), `after_uid` (2, int64), `sort_id` (3, int64)
- `QueueResortRes` — `result` (1, Result)
- `SelectFriendReq` — `select_friend_items` (1, SelectFriendItem[])
- `SelectFriendRes` — `res` (1, Result)
- `SetAutomaticOnMicReq` — `isForbid` (1, bool)
- `SetAutomaticOnMicRes` — `result` (1, Result)
- `StartPublishResultRes` — `res` (1, Result)
- `StartSelectFriendRes` — `res` (1, Result)

### `net.ihago.room.srv.micqueue` — Micqueue

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetConfig | `room.srv.micqueue.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| QueueGet | `room.srv.micqueue.queue_get` | `QueueGetReq.java` | `QueueGetRes.java` | `?` |
| QueueJoin | `room.srv.micqueue.queue_join` | `QueueJoinReq.java` | `QueueJoinRes.java` | `?` |
| QueueMemberDel | `room.srv.micqueue.queue_member_del` | `QueueMemberDelReq.java` | `QueueMemberDelRes.java` | `?` |
| QueueResort | `room.srv.micqueue.queue_resort` | `QueueResortReq.java` | `QueueResortRes.java` | `?` |
| SetAutomaticOnMic | `room.srv.micqueue.set_automatic_on_mic` | `SetAutomaticOnMicReq.java` | `SetAutomaticOnMicRes.java` | `?` |
| TurnOnOffRoomMicQueue | `room.srv.micqueue.turn_on_off_room_mic_queue` | `TurnOnOffRoomMicQueueReq.java` | `TurnOnOffRoomMicQueueRes.java` | `?` |

- `GetConfigReq` — `plugin_type` (1, int32)
- `GetConfigRes` — `result` (1, Result), `is_queue_white_room` (10, bool), `jump_queue_least_diamond` (11, int64), `turn_on_mic_queue` (12, bool)
- `QueueGetReq` — `page` (1, Page), `ret_uid_joined` (2, bool)
- `QueueGetRes` — `result` (1, Result), `page` (2, Page), `users` (10, UserInfo[]), `is_uid_joined` (11, bool), `current_top_gift` (22, int64), `forbid_automatic_seat` (31, bool)
- `QueueJoinRes` — `result` (1, Result)
- `QueueMemberDelReq` — `uid` (1, int64), `del_reason` (2, int32)
- `QueueMemberDelRes` — `result` (1, Result)
- `QueueResortReq` — `sort_uid` (1, int64), `after_uid` (2, int64), `sort_id` (3, int64)
- `QueueResortRes` — `result` (1, Result)
- `SetAutomaticOnMicReq` — `isForbid` (1, bool), `plugin_type` (11, int32)
- `SetAutomaticOnMicRes` — `result` (1, Result)
- `TurnOnOffRoomMicQueueReq` — `turn_on_mic_queue` (1, bool), `plugin_type` (11, int32)
- `TurnOnOffRoomMicQueueRes` — `result` (1, Result)

### `net.ihago.room.srv.micup` — MicUP

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ChooseSongLib | `room.srv.micup.choose_song_lib` | `ChooseSongLibReq.java` | `ChooseSongLibRes.java` | `?` |
| Determination | `room.srv.micup.determination` | `DeterminationReq.java` | `DeterminationRes.java` | `?` |
| GetBoard | `room.srv.micup.get_board` | `GetBoardReq.java` | `GetBoardRes.java` | `?` |
| GetResults | `room.srv.micup.get_results` | `GetResultsReq.java` | `GetResultsRes.java` | `?` |
| GetRoundInfo | `room.srv.micup.get_round_info` | `GetRoundInfoReq.java` | `GetRoundInfoRes.java` | `?` |
| GetSongLibType | `room.srv.micup.get_song_lib_type` | `GetSongLibTypeReq.java` | `GetSongLibTypeRes.java` | `?` |
| GetSongList | `room.srv.micup.get_song_list` | `GetSongListReq.java` | `GetSongListRes.java` | `?` |
| GetTheChance | `room.srv.micup.get_the_chance` | `GetTheChanceReq.java` | `GetTheChanceRes.java` | `?` |

- `ChooseSongLibReq` — `song_lib_type` (1, int64)
- `ChooseSongLibRes` — `res` (1, Result)
- `DeterminationReq` — `sample` (1, bytes), `data_type` (2, DataType), `song_id` (3, string), `term` (4, int32)
- `DeterminationRes` — `res` (1, Result)
- `GetBoardReq` — `type` (1, BoardType), `keys` (2, ExtendKey[])
- `GetBoardRes` — `res` (1, Result), `players` (10, PlayerInfo[])
- `GetResultsReq` — `term` (1, int32), `keys` (2, ExtendKey[])
- `GetResultsRes` — `res` (1, Result), `players` (10, PlayerInfo[])
- `GetRoundInfoReq` — `keys` (1, ExtendKey[])
- `GetRoundInfoRes` — `res` (1, Result), `round` (10, int32), `players` (11, PlayerInfo[]), `term` (12, int32), `status` (13, RoundStatus), `max_round` (14, int32), `songs` (15, SongInfo[]), `uid` (16, int64), `is_success` (17, bool), `song_lib_type` (18, SongLibTypeInfo)
- `GetSongLibTypeReq` — `rooms` (1, string[])
- `GetSongLibTypeRes` — `res` (1, Result), `song_lib_ids` (10, int64[]), `list` (11, SongLibTypeInfo[])
- `GetSongListReq` — `term` (1, int32), `keys` (2, ExtendKey[])
- `GetSongListRes` — `res` (1, Result), `songs` (10, SongInfo[])
- `GetTheChanceReq` — `term` (1, int32), `round` (2, int32)
- `GetTheChanceRes` — `res` (1, Result), `is_success` (10, bool)

### `net.ihago.room.srv.navigationbar` — Navigationbar

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BossAddActivity | `room.srv.navigationbar.boss_add_activity` | `BossAddActivityReq.java` | `BossAddActivityRes.java` | `?` |
| BossDelActivity | `room.srv.navigationbar.boss_del_activity` | `BossDelActivityReq.java` | `BossDelActivityRes.java` | `?` |
| BossEditActivity | `room.srv.navigationbar.boss_edit_activity` | `BossEditActivityReq.java` | `BossEditActivityRes.java` | `?` |
| BossGetActivity | `room.srv.navigationbar.boss_get_activity` | `BossGetActivityReq.java` | `BossGetActivityRes.java` | `?` |
| GetValidActivity | `room.srv.navigationbar.get_valid_activity` | `GetValidActivityReq.java` | `GetValidActivityRes.java` | `?` |

- `BossAddActivityReq` — `act_info` (1, ActivityConfig)
- `BossAddActivityRes` — `result` (1, Result)
- `BossDelActivityReq` — `act_id` (1, int64)
- `BossDelActivityRes` — `result` (1, Result)
- `BossEditActivityReq` — `act_info` (1, ActivityConfig)
- `BossEditActivityRes` — `result` (1, Result)
- `BossGetActivityReq` — `page` (1, Page), `region` (2, string), `name` (3, string), `f179132app` (4, string), `f179133os` (5, string), `new_frame` (6, bool)
- `BossGetActivityRes` — `result` (1, Result), `act_info` (10, ActivityConfig[])
- `GetValidActivityRes` — `result` (1, Result), `live_button` (12, string), `loop_replay` (13, bool), `bg_url` (15, string), `replay_from` (17, int64), `brand_logo` (18, string)

### `net.ihago.room.srv.teamupmatch` — Teamupmatch

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetGameInfos | `room.srv.teamupmatch.batch_get_game_infos` | `BatchGetGameInfosReq.java` | `BatchGetGameInfosRes.java` | `?` |
| DelGameInfo | `room.srv.teamupmatch.del_game_info` | `DelGameInfoReq.java` | `DelGameInfoRes.java` | `?` |
| DismissTeam | `room.srv.teamupmatch.dismiss_team` | `DismissTeamReq.java` | `DismissTeamRes.java` | `?` |
| FinishTeam | `room.srv.teamupmatch.finish_team` | `FinishTeamReq.java` | `FinishTeamRes.java` | `?` |
| GetConveneInfo | `room.srv.teamupmatch.get_convene_info` | `GetConveneInfoReq.java` | `GetConveneInfoRes.java` | `?` |
| GetFollowRooms | `room.srv.teamupmatch.get_follow_rooms` | `GetFollowRoomsReq.java` | `GetFollowRoomsRes.java` | `?` |
| GetGameConfig | `room.srv.teamupmatch.get_game_config` | `GetGameConfigReq.java` | `GetGameConfigRes.java` | `?` |
| GetGameConveneConfig | `room.srv.teamupmatch.get_game_convene_config` | `GetGameConveneConfigReq.java` | `GetGameConveneConfigRes.java` | `?` |
| GetGangUpPlayers | `room.srv.teamupmatch.get_gang_up_players` | `GetGangUpPlayersReq.java` | `GetGangUpPlayersRes.java` | `?` |
| GetRecommendRoom | `room.srv.teamupmatch.get_recommend_room` | `GetRecommendRoomReq.java` | `GetRecommendRoomRes.java` | `?` |
| GetRecommendTeam | `room.srv.teamupmatch.get_recommend_team` | `GetRecommendTeamReq.java` | `GetRecommendTeamRes.java` | `?` |
| GetTeamUpRoomStatus | `room.srv.teamupmatch.get_team_up_room_status` | `GetTeamUpRoomStatusReq.java` | `GetTeamUpRoomStatusRes.java` | `?` |
| GetTeams | `room.srv.teamupmatch.get_teams` | `GetTeamsReq.java` | `GetTeamsRes.java` | `?` |
| GetUserOption | `room.srv.teamupmatch.get_user_option` | `GetUserOptionReq.java` | `GetUserOptionRes.java` | `?` |
| IncReservedCount | `room.srv.teamupmatch.inc_reserved_count` | `IncReservedCountReq.java` | `IncReservedCountRes.java` | `?` |
| JoinTeam | `room.srv.teamupmatch.join_team` | `JoinTeamReq.java` | `JoinTeamRes.java` | `?` |
| LeaveTeam | `room.srv.teamupmatch.leave_team` | `LeaveTeamReq.java` | `LeaveTeamRes.java` | `?` |
| ReportConvene | `room.srv.teamupmatch.report_convene` | — | — | `?` |
| SummonTeam | `room.srv.teamupmatch.summon_team` | `SummonTeamReq.java` | `SummonTeamRes.java` | `?` |
| TeamUpMatch | `room.srv.teamupmatch.team_up_match` | `TeamUpMatchReq.java` | `TeamUpMatchRes.java` | `?` |
| UpdateGameInfo | `room.srv.teamupmatch.update_game_info` | `UpdateGameInfoReq.java` | `UpdateGameInfoRes.java` | `?` |
| UpdateTeam | `room.srv.teamupmatch.update_team` | `UpdateTeamReq.java` | `UpdateTeamRes.java` | `?` |

- `BatchGetGameInfosReq` — `uids` (1, int64[]), `gid` (2, string)
- `BatchGetGameInfosRes` — `result` (1, Result)
- `DelGameInfoReq` — `gid` (1, string)
- `DelGameInfoRes` — `result` (1, Result)
- `DismissTeamReq` — `f179136id` (1, string)
- `DismissTeamRes` — `result` (1, Result)
- `FinishTeamReq` — `f179138id` (1, string), `cid` (2, string)
- `FinishTeamRes` — `result` (1, Result)
- `GetConveneInfoReq` — `gid` (1, string), `cid` (2, string)
- `GetConveneInfoRes` — `result` (1, Result), `info` (10, GameInfo), `status` (11, ConveneStatus), `latest_convene` (12, GameInfo)
- `GetFollowRoomsReq` — `page` (1, Page)
- `GetFollowRoomsRes` — `result` (1, Result), `uid` (1, int64), `avatar` (2, string), `nickname` (3, string), `online_num` (4, int64), `on_seat` (5, bool), `cid` (6, string), `name` (7, string), `gid` (8, string), `items` (10, GetFollowRoomsRes$Item[]), `page` (11, Page)
- `GetGameConfigReq` — `gid` (1, string)
- `GetGameConfigRes` — `result` (1, Result), `config` (10, GameConfig)
- `GetGameConveneConfigReq` — `gid` (1, string)
- `GetGameConveneConfigRes` — `result` (1, Result), `config` (10, GameConfig)
- `GetGangUpPlayersReq` — `gid` (1, string), `sex` (2, string), `page` (12, Page)
- `GetGangUpPlayersRes` — `result` (1, Result), `players` (10, GangUpPlayer[]), `page` (12, Page)
- `GetRecommendRoomReq` — `gid` (1, string)
- `GetRecommendRoomRes` — `result` (1, Result), `room` (10, RecommendRoomInfo), `user_rank` (11, int32)
- `GetRecommendTeamRes` — `result` (1, Result), `team` (10, Team), `team_rooms` (11, int32)
- `GetTeamUpRoomStatusReq` — `cid` (1, string)
- `GetTeamUpRoomStatusRes` — `result` (1, Result), `room_status` (10, int32)
- `GetTeamsReq` — `cid` (1, string)
- `GetTeamsRes` — `result` (1, Result), `teams` (10, Team[])
- `GetUserOptionReq` — `gid` (1, string)
- `GetUserOptionRes` — `result` (1, Result), `is_expert` (10, bool), `is_new_user` (11, bool), `show_edit_entrance` (12, bool), `have_enter_gangup_room` (13, bool), `recent_play_gangup_30` (14, bool), `gangup_hobbyist` (15, bool)
- `IncReservedCountReq` — `to_uid` (1, int64)
- `IncReservedCountRes` — `result` (1, Result)
- `JoinTeamReq` — `f179140id` (1, string)
- `JoinTeamRes` — `result` (1, Result), `team` (10, Team)
- `LeaveTeamReq` — `f179142id` (1, string)
- `LeaveTeamRes` — `result` (1, Result), `team` (10, Team)
- `SummonTeamReq` — `from_cid` (1, string), `seat_num` (2, int32), `title` (3, string), `gid` (4, string), `info` (5, GameFieldValue[])
- `SummonTeamRes` — `result` (1, Result), `team` (10, Team)
- `TeamUpMatchReq` — `match_type` (1, int32), `gid` (2, string)
- `TeamUpMatchRes` — `result` (1, Result), `cid` (10, string)
- `UpdateGameInfoReq` — `gid` (1, string), `info` (2, GameFieldValue[]), `military_info_str` (11, string), `declaration` (12, string)
- `UpdateGameInfoRes` — `result` (1, Result)
- `UpdateTeamReq` — `seat_num` (2, int32), `title` (3, string), `gid` (4, string), `info` (5, GameFieldValue[])
- `UpdateTeamRes` — `result` (1, Result), `team` (10, Team)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
