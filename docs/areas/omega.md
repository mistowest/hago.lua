# Area `omega`

[← index](INDEX.md)

**30** classes under `sources/net/ihago/omega` · **3** services · **11** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.omega.api.gamelead` | Gamelead | 2 |
| `net.ihago.omega.api.socialmedia` | SocialMedia | 5 |
| `net.ihago.omega.api.stickies` | Stickies | 4 |

## Routes and messages

### `net.ihago.omega.api.gamelead` — Gamelead

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetGameConfig | `omega.api.gamelead.get_game_config` | `GetGameConfigReq.java` | `GetGameConfigRes.java` | `?` |
| SendOfficialIM | `omega.api.gamelead.send_official_im` | `SendOfficialIMReq.java` | `SendOfficialIMRes.java` | `?` |

- `GetGameConfigRes` — `result` (1, Result), `one_game_ids` (10, string[]), `one_game_win` (11, int32), `other_game_win` (12, int32)
- `SendOfficialIMReq` — `game_id` (1, string)
- `SendOfficialIMRes` — `result` (1, Result)

### `net.ihago.omega.api.socialmedia` — SocialMedia

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetAddFriendsEntry | `omega.api.socialmedia.get_add_friends_entry` | `GetAddFriendsEntryReq.java` | `GetAddFriendsEntryRsp.java` | `?` |
| GetHomePageBar | `omega.api.socialmedia.get_home_page_bar` | `GetHomePageBarReq.java` | `GetHomePageBarRsp.java` | `?` |
| GetPersonalCenter | `omega.api.socialmedia.get_personal_center` | `GetPersonalCenterReq.java` | `GetPersonalCenterRsp.java` | `?` |
| GetVideoConfig | `omega.api.socialmedia.get_video_config` | `GetVideoConfigReq.java` | `GetVideoConfigRes.java` | `?` |
| SendOfficialIM | `omega.api.socialmedia.send_official_im` | `SendOfficialIMReq.java` | `SendOfficialIMRsp.java` | `?` |

- `GetAddFriendsEntryRsp` — `result` (1, Result), `enable` (10, bool), `expose` (11, bool), `text` (12, string), `icon_url` (13, string), `jump_url` (14, string), `launch_pkg` (15, string), `launch_uri` (16, string)
- `GetHomePageBarReq` — `launch_app_count` (1, int32), `launch_app_count_per_day` (2, int32)
- `GetHomePageBarRsp` — `result` (1, Result), `enable` (10, bool), `expose` (11, bool), `text` (12, string), `icon_url` (13, string), `jump_url` (14, string), `launch_pkg` (15, string), `launch_uri` (16, string)
- `GetPersonalCenterRsp` — `result` (1, Result), `enable` (10, bool), `expose` (11, bool), `text` (12, string), `icon_url` (13, string), `jump_url` (14, string), `launch_pkg` (15, string), `launch_uri` (16, string)
- `GetVideoConfigReq` — `spec` (1, MobileDeviceSpec)
- `GetVideoConfigRes` — `result` (1, Result), `beauty` (10, BeautyLevelEnum), `transcode_id` (11, string)
- `SendOfficialIMRsp` — `result` (1, Result)

### `net.ihago.omega.api.stickies` — Stickies

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ApplySticky | `omega.api.stickies.apply_sticky` | `ApplyStickyReq.java` | `ApplyStickyRes.java` | `?` |
| GetAllStickies | `omega.api.stickies.get_all_stickies` | `GetAllStickiesReq.java` | `GetAllStickiesRes.java` | `?` |
| GetNowStickies | `omega.api.stickies.get_now_stickies` | `GetNowStickiesReq.java` | `GetNowStickiesRes.java` | `?` |
| RemoveSticky | `omega.api.stickies.remove_sticky` | `RemoveStickyReq.java` | `RemoveStickyRes.java` | `?` |

- `ApplyStickyReq` — `sticky_id` (1, int32), `sticky_position` (2, string), `sticky_text` (3, string), `seq_id` (4, int64)
- `ApplyStickyRes` — `result` (1, Result), `sticky` (10, Sticky)
- `GetAllStickiesRes` — `result` (1, Result), `stickies` (10, Sticky[])
- `GetNowStickiesRes` — `result` (1, Result), `stickies` (10, Sticky[])
- `RemoveStickyReq` — `seq_id` (1, int64[])
- `RemoveStickyRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
