# Area `msg`

[← index](INDEX.md)

**7** classes under `sources/net/ihago/msg` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.msg.api.msg` | Msg | 2 |

## Routes and messages

### `net.ihago.msg.api.msg` — Msg

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BatchSetDisturbSwitch | `msg.api.msg.batch_set_disturb_switch` | `BatchSetDisturbSwitchReq.java` | `BatchSetDisturbSwitchRsp.java` | `?` |
| SetDisturbSwitch | `msg.api.msg.set_disturb_switch` | `SetDisturbSwitchReq.java` | `SetDisturbSwitchRes.java` | `?` |

- `BatchSetDisturbSwitchRsp` — `result` (1, Result)
- `SetDisturbSwitchReq` — `switch_` (1, int32), `status` (2, int32), `valid_ts` (3, int64)
- `SetDisturbSwitchRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
