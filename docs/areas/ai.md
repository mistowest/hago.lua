# Area `ai`

[← index](INDEX.md)

**2** classes under `sources/net/ihago/ai` · **1** services · **1** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.ai.srv.chatagent` | Chatagent | 1 |

## Routes and messages

### `net.ihago.ai.srv.chatagent` — Chatagent

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ChatFeedback | `ai.srv.chatagent.chat_feedback` | `ChatFeedbackReq.java` | `ChatFeedbackRes.java` | `?` |

- `ChatFeedbackReq` — `self_uid` (1, int64), `bot_uid` (2, int64), `msg_uuid` (3, string), `like` (4, bool), `appraise` (5, string)
- `ChatFeedbackRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
