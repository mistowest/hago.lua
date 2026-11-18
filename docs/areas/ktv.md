# Area `ktv`

[← index](INDEX.md)

**110** classes under `sources/net/ihago/ktv` · **3** services · **29** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.ktv.api.biz` | Biz | 16 |
| `net.ihago.ktv.api.search` | Search | 10 |
| `net.ihago.ktv.srv.popularity` | Popularity | 3 |

## Routes and messages

### `net.ihago.ktv.api.biz` — Biz

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchGetRoomSong | `ktv.api.biz.batch_get_room_song` | `BatchGetRoomSongReq.java` | `BatchGetRoomSongRes.java` | `?` |
| BroadcastTransmission | `ktv.api.biz.broadcast_transmission` | `BroadcastTransmissionReq.java` | `BroadcastTransmissionRsp.java` | `?` |
| GetConfig | `ktv.api.biz.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetRoomKaraokeInfo | `ktv.api.biz.get_room_karaoke_info` | `GetRoomKaraokeInfoReq.java` | `GetRoomKaraokeInfoRsp.java` | `?` |
| KaraokeAddSong | `ktv.api.biz.karaoke_add_song` | `KaraokeAddSongReq.java` | `KaraokeAddSongRsp.java` | `?` |
| KaraokeDelSong | `ktv.api.biz.karaoke_del_song` | `KaraokeDelSongReq.java` | `KaraokeDelSongRsp.java` | `?` |
| KaraokePauseSong | `ktv.api.biz.karaoke_pause_song` | `KaraokePauseSongReq.java` | `KaraokePauseSongRsp.java` | `?` |
| KaraokeSongDragSort | `ktv.api.biz.karaoke_song_drag_sort` | `KaraokeSongDragSortReq.java` | `KaraokeSongDragSortRes.java` | `?` |
| KaraokeSongSetTop | `ktv.api.biz.karaoke_song_set_top` | `KaraokeSongSetTopReq.java` | `KaraokeSongSetTopRsp.java` | `?` |
| KaraokeStartSing | `ktv.api.biz.karaoke_start_sing` | `KaraokeStartSingReq.java` | `KaraokeStartSingRsp.java` | `?` |
| KaraokeTerminateSong | `ktv.api.biz.karaoke_terminate_song` | `KaraokeTerminateSongReq.java` | `KaraokeTerminateSongRsp.java` | `?` |
| QueryVideoAuthority | `ktv.api.biz.query_video_authority` | `QueryVideoAuthorityReq.java` | `QueryVideoAuthorityRsp.java` | `?` |
| ReportAudioPosition | `ktv.api.biz.report_audio_position` | `ReportAudioPositionReq.java` | `ReportAudioPositionRsp.java` | `?` |
| SwitchAVMode | `ktv.api.biz.switch_av_mode` | `SwitchAVModeReq.java` | `SwitchAVModeRsp.java` | `?` |
| UserLevelMick | `ktv.api.biz.user_level_mick` | `UserLevelMickReq.java` | `UserLevelMickRes.java` | `?` |
| UserTermOwnConSongList | `ktv.api.biz.user_term_own_con_song_list` | `UserTermOwnConSongListReq.java` | `UserTermOwnConSongListRes.java` | `?` |

- `BatchGetRoomSongReq` — `cids` (1, string[])
- `BatchGetRoomSongRes` — `result` (1, Result), `song_infos` (10, KaraokeSongInfo[])
- `BroadcastTransmissionReq` — `data` (1, bytes)
- `BroadcastTransmissionRsp` — `common_ret` (1, CommonRetInfo)
- `GetConfigRes` — `result` (1, Result), `is_queue_white_room` (10, bool)
- `GetRoomKaraokeInfoReq` — `offset` (1, int32), `query_count` (2, int32), `keys` (3, ExtendKey[])
- `GetRoomKaraokeInfoRsp` — `common_ret` (1, CommonRetInfo), `songs` (2, KaraokeSongInfo[]), `cursor` (3, int32), `version` (4, int32), `total_songs_count` (5, int32)
- `KaraokeAddSongReq` — `resource_id` (1, string)
- `KaraokeAddSongRsp` — `common_ret` (1, CommonRetInfo), `version` (2, int32), `song_id` (3, string)
- `KaraokeDelSongReq` — `song_id` (1, string)
- `KaraokeDelSongRsp` — `common_ret` (1, CommonRetInfo), `version` (2, int32)
- `KaraokePauseSongReq` — `song_id` (1, string)
- `KaraokePauseSongRsp` — `common_ret` (1, CommonRetInfo), `version` (2, int32)
- `KaraokeSongDragSortReq` — `drag_song_id` (1, string), `after_song_id` (2, string)
- `KaraokeSongDragSortRes` — `result` (1, Result), `version` (10, int32)
- `KaraokeSongSetTopReq` — `song_id` (1, string)
- `KaraokeSongSetTopRsp` — `common_ret` (1, CommonRetInfo), `version` (2, int32)
- `KaraokeStartSingReq` — `song_id` (1, string), `stream_id` (2, string), `mode` (3, SwitchAVModeReq$AVMode)
- `KaraokeStartSingRsp` — `common_ret` (1, CommonRetInfo), `version` (2, int32), `equalizer` (4, int32[]), `limiter` (6, float[])
- `KaraokeTerminateSongReq` — `song_id` (1, string), `flag` (2, uint32)
- `KaraokeTerminateSongRsp` — `common_ret` (1, CommonRetInfo), `version` (2, int32)
- `QueryVideoAuthorityRsp` — `common_ret` (1, CommonRetInfo), `has_authority` (11, bool)
- `ReportAudioPositionReq` — `pos` (1, AudioPosition)
- `ReportAudioPositionRsp` — `common_ret` (1, CommonRetInfo)
- `SwitchAVModeReq` — `mode` (1, SwitchAVModeReq$AVMode)
- `SwitchAVModeRsp` — `common_ret` (1, CommonRetInfo)
- `UserLevelMickReq` — `cid` (1, string), `uid` (2, int64)
- `UserLevelMickRes` — `result` (1, Result)
- `UserTermOwnConSongListRes` — `result` (1, Result), `version` (11, int32)

### `net.ihago.ktv.api.search` — Search

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| DirectlySearch | `ktv.api.search.directly_search` | `DirectlySearchReq.java` | `DirectlySearchRsp.java` | `?` |
| Get | `ktv.api.search.get` | `GetReq.java` | `GetRes.java` | `?` |
| Get3DSongList | `ktv.api.search.get3_d_song_list` | `Get3DSongListReq.java` | `Get3DSongListRes.java` | `?` |
| GetBucket | `ktv.api.search.get_bucket` | `GetBucketReq.java` | `GetBucketRsp.java` | `?` |
| GetHotQueries | `ktv.api.search.get_hot_queries` | `GetHotRequest.java` | `GetHotResponse.java` | `?` |
| GetRanking | `ktv.api.search.get_ranking` | `GetRankingReq.java` | `GetRankingRsp.java` | `?` |
| GetSinger | `ktv.api.search.get_singer` | `GetSingerReq.java` | `GetSingerRsp.java` | `?` |
| GetSongBySinger | `ktv.api.search.get_song_by_singer` | `GetSongBySingerReq.java` | `GetSongBySingerRsp.java` | `?` |
| GetSuggestQueries | `ktv.api.search.get_suggest_queries` | `GetSuggestRequest.java` | `GetSuggestResponse.java` | `?` |
| Search | `ktv.api.search.search` | `SearchRequest.java` | `SearchResponse.java` | `?` |

- `DirectlySearchReq` — `query` (1, string), `cursor` (2, string), `type` (3, int32)
- `DirectlySearchRsp` — `err_code` (1, int64), `status` (2, string), `cursor` (3, string), `search_records` (4, SearchRecord[]), `has_next` (5, bool)
- `GetReq` — `f178610id` (1, string)
- `GetRes` — `result` (1, Result), `last_submit_time` (11, int64), `list` (20, QA[])
- `Get3DSongListReq` — `cursor` (2, string)
- `Get3DSongListRes` — `result` (1, Result), `cursor` (3, string), `song_lists` (4, ItemRecord[]), `has_next` (5, bool), `nearest_song_unix` (11, int64)
- `GetBucketRsp` — `err_code` (1, int64), `status` (2, string)
- `GetHotRequest` — `cursor` (2, string)
- `GetHotResponse` — `err_code` (1, int64), `status` (2, string), `cursor` (3, string), `hot_queries` (4, SearchRecord[]), `has_next` (5, bool)
- `GetRankingReq` — `type` (1, RankingType), `cursor` (2, string)
- `GetRankingRsp` — `err_code` (1, int64), `status` (2, string), `cursor` (3, string), `records` (4, SearchRecord[]), `has_next` (5, bool)
- `GetSingerReq` — `cursor` (2, string), `if_none_match` (3, string)
- `GetSingerRsp` — `err_code` (1, int64), `status` (2, string), `cursor` (3, string), `from_a_to_z` (4, Singer[]), `has_next` (5, bool), `top_n` (6, Singer[]), `not_a_to_z` (7, Singer[]), `etag` (8, string)
- `GetSongBySingerReq` — `singer_id` (1, int64), `cursor` (2, string)
- `GetSongBySingerRsp` — `err_code` (1, int64), `status` (2, string), `cursor` (3, string), `records` (4, SearchRecord[]), `has_next` (5, bool)
- `GetSuggestRequest` — `query` (1, string)
- `GetSuggestResponse` — `err_code` (1, int64), `status` (2, string), `suggested_queries` (4, SuggestedRecord[])
- `SearchRequest` — `query` (1, string), `cursor` (2, string), `type` (3, SearchType)
- `SearchResponse` — `err_code` (1, int64), `status` (2, string), `cursor` (3, string), `search_records` (4, SearchRecord[]), `has_next` (5, bool)

### `net.ihago.ktv.srv.popularity` — Popularity

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetKtvPopConfigs | `ktv.srv.popularity.get_ktv_pop_configs` | `GetKtvPopConfigsReq.java` | `GetKtvPopConfigsRes.java` | `?` |
| GetRoomPopInfo | `ktv.srv.popularity.get_room_pop_info` | `GetRoomPopInfoReq.java` | `GetRoomPopInfoRes.java` | `?` |
| GetUserCurrentPopLevel | `ktv.srv.popularity.get_user_current_pop_level` | `GetUserCurrentPopLevelReq.java` | `GetUserCurrentPopLevelRes.java` | `?` |

- `GetKtvPopConfigsRes` — `result` (1, Result), `pop_stage_conf` (11, PopStageConf[]), `pop_level_award_config` (12, PopLevelAwardConfig[]), `pop_rule` (21, PopRule)
- `GetRoomPopInfoRes` — `result` (1, Result), `room_pop_stage_info` (10, RoomPopStageInfo), `pop_level_info` (11, PopLevelInfo)
- `GetUserCurrentPopLevelReq` — `uid` (1, int64)
- `GetUserCurrentPopLevelRes` — `result` (1, Result), `current_level` (10, int32)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
