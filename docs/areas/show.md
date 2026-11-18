# Area `show`

[← index](INDEX.md)

**141** classes under `sources/net/ihago/show` · **1** services · **33** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.show.api.pk` | Pk | 33 |

## Routes and messages

### `net.ihago.show.api.pk` — Pk

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AcceptPk | `show.api.pk.accept_pk` | `AcceptPkReq.java` | `AcceptPkRes.java` | `?` |
| AddCompetitionConfig | `show.api.pk.add_competition_config` | `AddCompetitionConfigReq.java` | `AddCompetitionConfigRes.java` | `?` |
| AddMatchWhitelist | `show.api.pk.add_match_whitelist` | `AddMatchWhitelistReq.java` | `AddMatchWhitelistRes.java` | `?` |
| CancelInvite | `show.api.pk.cancel_invite` | `CancelInviteReq.java` | `CancelInviteRes.java` | `?` |
| CancelMatch | `show.api.pk.cancel_match` | `CancelMatchReq.java` | `CancelMatchRes.java` | `?` |
| CreatePkSession | `show.api.pk.create_pk_session` | `CreatePkSessionReq.java` | `CreatePkSessionRes.java` | `?` |
| DeleteCompetitionConfig | `show.api.pk.delete_competition_config` | `DeleteCompetitionConfigReq.java` | `DeleteCompetitionConfigRes.java` | `?` |
| ExitPk | `show.api.pk.exit_pk` | `ExitPkReq.java` | `ExitPkRes.java` | `?` |
| GetAnchorEntrance | `show.api.pk.get_anchor_entrance` | `GetAnchorEntranceReq.java` | `GetAnchorEntranceRes.java` | `?` |
| GetCompetitionConfig | `show.api.pk.get_competition_config` | `GetCompetitionConfigReq.java` | `GetCompetitionConfigRes.java` | `?` |
| GetContributionRank | `show.api.pk.get_contribution_rank` | `GetContributionRankReq.java` | `GetContributionRankRes.java` | `?` |
| GetMatchStatus | `show.api.pk.get_match_status` | `GetMatchStatusReq.java` | `GetMatchStatusRes.java` | `?` |
| GetMatchWhitelist | `show.api.pk.get_match_whitelist` | `GetMatchWhitelistReq.java` | `GetMatchWhitelistRes.java` | `?` |
| GetOtherMediaStatus | `show.api.pk.get_other_media_status` | `GetOtherMediaStatusReq.java` | `GetOtherMediaStatusRes.java` | `?` |
| GetPKChannels | `show.api.pk.get_pk_channels` | `GetPKChannelsReq.java` | `GetPKChannelsRes.java` | `?` |
| GetPkConfig | `show.api.pk.get_pk_config` | `GetPkConfigReq.java` | `GetPkConfigRes.java` | `?` |
| GetPkInfo | `show.api.pk.get_pk_info` | `GetPkInfoReq.java` | `GetPkInfoRes.java` | `?` |
| GetPkInfos | `show.api.pk.get_pk_infos` | `GetPkInfosReq.java` | `GetPkInfosRes.java` | `?` |
| GetPkInviteUsers | `show.api.pk.get_pk_invite_users` | `GetPkInviteUsersReq.java` | `GetPkInviteUsersRes.java` | `?` |
| GetPkRooms | `show.api.pk.get_pk_rooms` | `GetPkRoomsReq.java` | `GetPkRoomsRes.java` | `?` |
| GetPkSessionRecords | `show.api.pk.get_pk_session_records` | `GetPkSessionRecordsReq.java` | `GetPkSessionRecordsRes.java` | `?` |
| GetUserLevels | `show.api.pk.get_user_levels` | `GetUserLevelsReq.java` | `GetUserLevelsRes.java` | `?` |
| InvitePk | `show.api.pk.invite_pk` | `InvitePkReq.java` | `InvitePkRes.java` | `?` |
| Match | `show.api.pk.match` | `MatchReq.java` | `MatchRes.java` | `?` |
| OperatePkSession | `show.api.pk.operate_pk_session` | `OperatePkSessionReq.java` | `OperatePkSessionRes.java` | `?` |
| RejectPk | `show.api.pk.reject_pk` | `RejectPkReq.java` | `RejectPkRes.java` | `?` |
| RPCCallInternalMethod | `show.api.pk.rpc_call_internal_method` | `RPCCallInternalMethodReq.java` | `RPCCallInternalMethodRes.java` | `?` |
| SetAnchorEntrance | `show.api.pk.set_anchor_entrance` | `SetAnchorEntranceReq.java` | `SetAnchorEntranceRes.java` | `?` |
| SetAnchorLabel | `show.api.pk.set_anchor_label` | `SetAnchorLabelReq.java` | `SetAnchorLabelRes.java` | `?` |
| SetOtherSideMediaStatus | `show.api.pk.set_other_side_media_status` | `SetOtherSideMediaStatusReq.java` | `SetOtherSideMediaStatusRes.java` | `?` |
| StopMatchWhitelist | `show.api.pk.stop_match_whitelist` | `StopMatchWhitelistReq.java` | `StopMatchWhitelistRes.java` | `?` |
| SwitchFriendInvite | `show.api.pk.switch_friend_invite` | `SwitchFriendInviteReq.java` | `SwitchFriendInviteRes.java` | `?` |
| SwitchMatchInvite | `show.api.pk.switch_match_invite` | `SwitchMatchInviteReq.java` | `SwitchMatchInviteRes.java` | `?` |

- `AcceptPkReq` — `pk_id` (1, string), `mode` (2, PkMode), `session_id` (3, string), `cid` (4, string), `team` (5, PkSessionTeam), `invite_id` (6, string)
- `AcceptPkRes` — `result` (1, Result), `session` (10, PkSessionInfo)
- `AddCompetitionConfigReq` — `configs` (1, CompetitionConfig[])
- `AddCompetitionConfigRes` — `result` (1, Result)
- `AddMatchWhitelistReq` — `region` (1, string), `dest_region` (2, string[]), `dest_country` (3, string[]), `uids` (4, int64[]), `operator` (5, string), `start` (6, int64), `end` (7, int64), `time_zone` (8, string)
- `AddMatchWhitelistRes` — `result` (1, Result)
- `CancelInviteReq` — `pk_id` (1, string), `mode` (2, PkMode), `session_id` (3, string), `invite_id` (4, string)
- `CancelInviteRes` — `result` (1, Result), `session` (10, PkSessionInfo)
- `CancelMatchRes` — `result` (1, Result)
- `CreatePkSessionReq` — `mode` (1, PkMode), `cid` (2, string), `duration` (3, int64), `punish` (4, string), `layout` (5, PkSessionLayout)
- `CreatePkSessionRes` — `result` (1, Result), `session` (10, PkSessionInfo)
- `DeleteCompetitionConfigReq` — `ids` (1, string[])
- `DeleteCompetitionConfigRes` — `result` (1, Result)
- `ExitPkReq` — `pk_id` (1, string), `mode` (2, PkMode), `session_id` (3, string), `cid` (4, string)
- `ExitPkRes` — `result` (1, Result), `session` (10, PkSessionInfo)
- `GetAnchorEntranceRes` — `result` (1, Result), `is_open` (11, bool), `round_time` (12, int64), `entrances` (13, AnchorEntrance[])
- `GetCompetitionConfigReq` — `cid1` (1, string), `cid2` (2, string), `page` (3, Page)
- `GetCompetitionConfigRes` — `result` (1, Result), `configs` (2, CompetitionConfig[])
- `GetContributionRankReq` — `uid` (1, int64), `pk_id` (2, string), `type` (3, int32), `offset` (4, int32), `limit` (5, int32), `mode` (6, PkMode), `session_id` (7, string), `round_id` (8, string)
- `GetContributionRankRes` — `result` (1, Result), `contribution_ranks` (11, RankItem[]), `my_rank` (12, RankItem)
- `GetMatchStatusRes` — `result` (1, Result), `status` (2, MatchStatus), `wait` (3, int64)
- `GetMatchWhitelistReq` — `region` (1, string), `dest_region` (2, string), `dest_country` (3, string), `start` (5, int64), `end` (6, int64), `page` (11, Page)
- `GetMatchWhitelistRes` — `result` (1, Result), `data` (10, MatchWhitelist[]), `page` (15, Page)
- `GetOtherMediaStatusRes` — `result` (1, Result), `media_status` (5, MediaStatus)
- `GetPKChannelsReq` — `offset` (1, int32), `limit` (2, int32), `random` (3, bool)
- `GetPKChannelsRes` — `result` (1, Result), `channels` (2, PKChannel[])
- `GetPkConfigReq` — `offset` (1, int32), `limit` (2, int32), `search` (3, string), `carousel` (4, bool), `mode` (5, PkMode)
- `GetPkConfigRes` — `result` (1, Result), `duration` (10, int64), `punish_text` (11, string[]), `users` (12, PkUserInfo[]), `show_match_invite_switch` (13, bool), `enable_match_invite` (14, bool), `mode_configs` (15, PkModeConfig[]), `enable_friend_invite` (16, bool)
- `GetPkInfoReq` — `mode` (1, PkMode), `session_id` (2, string), `cid` (3, string)
- `GetPkInfoRes` — `result` (1, Result), `connect_info` (11, ConnectInfo), `pk_phase_info` (12, PkPhaseInfo), `activity_entry` (13, ActivityEntry), `pk_session` (14, PkSessionInfo)
- `GetPkInfosReq` — `cids` (1, string[])
- `GetPkInfosRes` — `result` (1, Result), `connect_infos` (11, ConnectInfo[]), `pk_phase_infos` (12, SimplePkPhaseInfo[]), `pk_sessions` (13, PkSessionInfo[])
- `GetPkInviteUsersReq` — `mode` (1, PkMode)
- `GetPkInviteUsersRes` — `result` (1, Result), `friend_users` (10, PkInviteUserInfo[]), `recommended_users` (11, PkInviteUserInfo[])
- `GetPkRoomsReq` — `uids` (1, int64[])
- `GetPkRoomsRes` — `result` (1, Result)
- `GetPkSessionRecordsReq` — `mode` (1, PkMode), `layout` (2, PkSessionLayout), `page` (3, Page)
- `GetPkSessionRecordsRes` — `result` (1, Result), `page` (2, Page), `records` (10, PkSessionRecord[])
- `GetUserLevelsReq` — `uids` (1, int64[])
- `GetUserLevelsRes` — `result` (1, Result), `data` (2, UserLevel[])
- `InvitePkReq` — `to_uid` (1, int64), `from_cid` (2, string), `punish_text` (3, string), `duration` (4, int64), `to_cid` (5, string), `mode` (6, PkMode), `session_id` (7, string), `team` (8, PkSessionTeam)
- `InvitePkRes` — `result` (1, Result), `ttl` (10, int64), `timestamp` (11, int64), `pk_id` (12, string), `session_id` (13, string), `session` (14, PkSessionInfo)
- `MatchReq` — `activity` (1, string), `punish` (2, string)
- `MatchRes` — `result` (1, Result), `wait` (2, int64)
- `OperatePkSessionReq` — `session_id` (1, string), `operation` (2, PkSessionOperation), `operator_cid` (3, string), `target_team` (4, PkSessionTeam), `target_slot` (5, int32), `target_member_uid` (6, int64), `target_member_cid` (7, string), `apply_id` (8, string), `accept` (9, bool), `duration` (10, int64), `punish` (11, string), `invite_uids` (12, int64[])
- `OperatePkSessionRes` — `result` (1, Result), `session` (10, PkSessionInfo), `switch_info` (11, PkSessionSwitchNotify), `invite` (12, PkSessionInviteInfo), `invites` (13, PkSessionInviteInfo[])
- `RejectPkReq` — `pk_id` (1, string), `mode` (2, PkMode), `session_id` (3, string), `reason` (4, string), `invite_id` (5, string)
- `RejectPkRes` — `result` (1, Result), `session` (10, PkSessionInfo)
- `RPCCallInternalMethodReq` — `method` (1, string), `params` (2, string)
- `RPCCallInternalMethodRes` — `result` (1, Result), `ret` (10, string)
- `SetAnchorEntranceReq` — `uid` (1, int64), `round_time` (2, int64), `entrances` (3, SetEntrance[]), `start_ts` (4, int64), `end_ts` (5, int64)
- `SetAnchorEntranceRes` — `result` (1, Result)
- `SetAnchorLabelReq` — `uid` (1, int64), `label_icon` (2, string), `label_jump` (3, string), `start_ts` (4, int64), `end_ts` (5, int64)
- `SetAnchorLabelRes` — `result` (1, Result)
- `SetOtherSideMediaStatusReq` — `media_status` (1, MediaStatus)
- `SetOtherSideMediaStatusRes` — `result` (1, Result)
- `StopMatchWhitelistReq` — `f179154id` (1, string)
- `StopMatchWhitelistRes` — `result` (1, Result)
- `SwitchFriendInviteReq` — `enable` (1, bool)
- `SwitchFriendInviteRes` — `result` (1, Result), `enable` (10, bool)
- `SwitchMatchInviteReq` — `enable` (1, bool)
- `SwitchMatchInviteRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
