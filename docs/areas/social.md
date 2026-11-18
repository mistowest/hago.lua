# Area `social`

[← index](INDEX.md)

**13** classes under `sources/net/ihago/social` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.social.api.aiencourage` | AiEncourageService | 2 |

## Routes and messages

### `net.ihago.social.api.aiencourage` — AiEncourageService

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| InvokeAiMsg | `social.api.aiencourage.invoke_ai_msg` | `InvokeAiMsgReq.java` | `InvokeAiMsgRsp.java` | `?` |
| InvokePushGame | `social.api.aiencourage.invoke_push_game` | `InvokePushGameReq.java` | `InvokePushGameRsp.java` | `?` |

- `InvokeAiMsgReq` — `ai_uid` (1, int64), `invoke_type` (2, int32)
- `InvokeAiMsgRsp` — `ret` (1, int32)
- `InvokePushGameReq` — `game_id` (1, string)
- `InvokePushGameRsp` — `ret` (1, int32)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
