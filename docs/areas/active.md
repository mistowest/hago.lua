# Area `active`

[← index](INDEX.md)

**21** classes under `sources/net/ihago/active` · **1** services · **4** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.active.api.activity` | Active | 4 |

## Routes and messages

### `net.ihago.active.api.activity` — Active

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| ActItemGet | `active.api.activity.act_item_get` | `ActItemGetReq.java` | `ActItemGetRes.java` | `?` |
| FreeGiftGet | `active.api.activity.free_gift_get` | `FreeGiftGetReq.java` | `FreeGiftGetRes.java` | `?` |
| FreeGiftGetLimit | `active.api.activity.free_gift_get_limit` | `FreeGiftGetLimitReq.java` | `FreeGiftGetLimitRes.java` | `?` |
| SendGiftNotifyGet | `active.api.activity.send_gift_notify_get` | `SendGiftNotifyGetReq.java` | `SendGiftNotifyGetRes.java` | `?` |

- `ActItemGetReq` — `item_id` (1, int64), `type` (2, int32), `token` (3, string)
- `ActItemGetRes` — `err` (1, Error), `item_id` (2, int64), `add_count` (3, int64)
- `FreeGiftGetReq` — `prop_id` (1, int64)
- `FreeGiftGetRes` — `err` (1, Error), `prop_id` (2, int64), `add_count` (3, int64)
- `FreeGiftGetLimitRes` — `err` (1, Error), `props` (2, PropOneLimit[])
- `SendGiftNotifyGetReq` — `type` (1, GiftType), `token` (2, string)
- `SendGiftNotifyGetRes` — `err` (1, Error), `type` (2, GiftType), `token` (3, string)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
