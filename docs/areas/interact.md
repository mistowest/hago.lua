# Area `interact`

[← index](INDEX.md)

**19** classes under `sources/net/ihago/interact` · **1** services · **4** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.interact.api.room` | GameFootballApi | 4 |

## Routes and messages

### `net.ihago.interact.api.room` — GameFootballApi

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ClearScore | `interact.api.room.clear_score` | `ClearScoreReq.java` | `ClearScoreRes.java` | `?` |
| GetGameInfo | `interact.api.room.get_game_info` | `GetGameInfoReq.java` | `GetGameInfoRes.java` | `?` |
| JoinTeam | `interact.api.room.join_team` | `JoinTeamReq.java` | `JoinTeamRes.java` | `?` |
| LeaveTeam | `interact.api.room.leave_team` | `LeaveTeamReq.java` | `LeaveTeamRes.java` | `?` |

- `ClearScoreReq` — `cid` (1, string), `uid` (2, int64), `gid` (3, string)
- `ClearScoreRes` — `result` (1, Result)
- `GetGameInfoReq` — `cid` (1, string), `uid` (2, int64), `gid` (3, string)
- `GetGameInfoRes` — `result` (1, Result), `info` (2, GameFootball)
- `JoinTeamReq` — `cid` (1, string), `uid` (2, int64), `gid` (3, string), `team` (4, TeamType)
- `JoinTeamRes` — `result` (1, Result)
- `LeaveTeamReq` — `cid` (1, string), `uid` (2, int64), `gid` (3, string)
- `LeaveTeamRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
