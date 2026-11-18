# Area `policy`

[← index](INDEX.md)

**7** classes under `sources/net/ihago/policy` · **1** services · **2** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.policy.srv.minors` | Minors | 2 |

## Routes and messages

### `net.ihago.policy.srv.minors` — Minors

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetAgeLevel | `policy.srv.minors.get_age_level` | `GetAgeLevelReq.java` | `GetAgeLevelRes.java` | `?` |
| GetMinorInactiveInfo | `policy.srv.minors.get_minor_inactive_info` | `GetMinorInactiveInfoReq.java` | `GetMinorInactiveInfoRes.java` | `?` |

- `GetAgeLevelReq` — `infos` (1, AgeInfo[])
- `GetAgeLevelRes` — `result` (1, Result), `infos` (10, AgeInfo[])
- `GetMinorInactiveInfoRes` — `result` (1, Result), `is_policy_available` (2, bool), `last_login_unix` (11, int64), `is_inactive_user` (12, bool)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
