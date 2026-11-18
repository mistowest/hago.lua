# Area `activity`

[← index](INDEX.md)

**9** classes under `sources/net/ihago/activity` · **2** services · **3** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.activity.srv.baseactivity` | BaseActivity | 1 |
| `net.ihago.activity.srv.mpl` | MPL | 2 |

## Routes and messages

### `net.ihago.activity.srv.baseactivity` — BaseActivity

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ShareCallBack | `activity.srv.baseactivity.share_call_back` | `ShareCallBackReq.java` | `ShareCallBackRes.java` | `?` |

- `ShareCallBackReq` — `uid` (1, int64), `url` (2, string), `type` (3, int32)
- `ShareCallBackRes` — `result` (1, Result)

### `net.ihago.activity.srv.mpl` — MPL

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| IsMplValid | `activity.srv.mpl.is_mpl_valid` | `IsMplValidReq.java` | `IsMplValidRes.java` | `?` |
| ResultPage | `activity.srv.mpl.result_page` | `ResultPageReq.java` | `ResultPageRes.java` | `?` |

- `IsMplValidRes` — `result` (1, Result), `activityErrCode` (2, int32)
- `ResultPageReq` — `roomId` (1, string), `uid` (2, int64), `gameId` (3, string)
- `ResultPageRes` — `result` (1, Result), `singleResults` (2, SingleResult[]), `pkResult` (3, PkResult[])

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
