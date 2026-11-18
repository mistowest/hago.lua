# Area `diamond`

[← index](INDEX.md)

**6** classes under `sources/net/ihago/diamond` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.diamond.srv.share` | DiamondShare | 2 |

## Routes and messages

### `net.ihago.diamond.srv.share` — DiamondShare

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CheckDiamondNotify | `diamond.srv.share.check_diamond_notify` | `CheckDiamondNotifyReq.java` | `CheckDiamondNotifyRes.java` | `?` |
| GetCurrency | `diamond.srv.share.get_currency` | `GetCurrencyReq.java` | `GetCurrencyRes.java` | `?` |

- `CheckDiamondNotifyReq` — `uid` (1, int64)
- `CheckDiamondNotifyRes` — `result` (1, Result), `gray` (10, bool), `needNotify` (11, bool), `incrDiamonds` (12, int64), `version` (13, int32)
- `GetCurrencyReq` — `uid` (1, int64)
- `GetCurrencyRes` — `result` (1, Result), `amount` (10, int64), `endTime` (11, int64), `historyTotal` (12, int64)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
