# Area `chatroom`

[← index](INDEX.md)

**19** classes under `sources/net/ihago/chatroom` · **1** services · **6** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.chatroom.srv.gameplugin` | Gameplugin | 6 |

## Routes and messages

### `net.ihago.chatroom.srv.gameplugin` — Gameplugin

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ChatRoomEndGame | `chatroom.srv.gameplugin.chat_room_end_game` | `ChatRoomEndGameReq.java` | `ChatRoomEndGameRes.java` | `?` |
| ChatRoomGameStatusInfo | `chatroom.srv.gameplugin.chat_room_game_status_info` | `ChatRoomGameStatusInfoReq.java` | `ChatRoomGameStatusInfoRes.java` | `?` |
| ChatRoomStartGame | `chatroom.srv.gameplugin.chat_room_start_game` | `ChatRoomStartGameReq.java` | `ChatRoomStartGameRes.java` | `?` |
| GetHomeGameResultConfig | `chatroom.srv.gameplugin.get_home_game_result_config` | `GetHomeGameResultConfigReq.java` | `GetHomeGameResultConfigRes.java` | `?` |
| GetUserGameResult | `chatroom.srv.gameplugin.get_user_game_result` | `GetUserGameResultReq.java` | `GetUserGameResultRes.java` | `?` |
| RoomPluginStatus | `chatroom.srv.gameplugin.room_plugin_status` | `RoomPluginStatusReq.java` | `RoomPluginStatusRes.java` | `?` |

- `ChatRoomEndGameReq` — `cid` (1, string), `gameid` (11, string)
- `ChatRoomEndGameRes` — `result` (1, Result)
- `ChatRoomGameStatusInfoReq` — `cid` (1, string), `cids` (2, string[])
- `ChatRoomGameStatusInfoRes` — `result` (1, Result), `game_ctx` (11, GameContext), `game_ctxs` (12, GameContext[])
- `ChatRoomStartGameReq` — `cid` (1, string), `gameid` (11, string)
- `ChatRoomStartGameRes` — `result` (1, Result)
- `GetHomeGameResultConfigReq` — `get_rank_page_url` (1, bool), `get_config_game_ids` (2, bool)
- `GetHomeGameResultConfigRes` — `result` (1, Result), `rank_page_url` (11, string), `game_ids` (12, string[])
- `GetUserGameResultReq` — `uid` (1, int64), `game_id` (2, string), `get_home_rank_info` (3, bool), `home_id` (4, string[])
- `GetUserGameResultRes` — `result` (1, Result), `win_count` (11, int64), `rank_details` (12, HomeRankDetail[])
- `RoomPluginStatusReq` — `cids` (1, string[])
- `RoomPluginStatusRes` — `result` (1, Result), `plugins` (2, RoomPlugin[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
