# Decompiled-code coverage

**The question this page answers:** which part of the application each fact the
client relies on came from — and what has not been read yet.

The target is Hago 5.56.2 (`com.yy.hiyo`), decompiled with `jadx`. Paths below
are relative to that tree's `sources/` directory.

What **exists** in the dump — the 1,840 routes, the messages behind each one,
the manifest, the native libraries and a dossier per area — is in the
[APK inventory](inventory/README.md). This page records only what has been
**proven** or discarded.

## How to read it

| Mark | Meaning |
| --- | --- |
| **proven** | a real call answered, decoded outside the app |
| **read** | the flow was read in the code, the call was not made |
| **discarded** | the route exists and is not usable (reason recorded) |
| **not tested** | the flow exists and was never exercised |

The **Where** column points at the document that keeps the full evidence; this
page is the index, not a replacement for it.

## Capabilities

| Capability | Route / origin | Path in the app | Where | Status |
| --- | --- | --- | --- | --- |
| HTTP dispatch | `POST /ymicro/api` | `common.Header`, `common.Result` | [protocol](protocol.md) | **proven** |
| route table | 1840 service+method pairs | generated class with `map.put(Req.class, new a<>(…))` | [protocol](protocol.md), `tools/gen_endpoints.lua` | **proven** |
| thirdparty login | `v4/api/thirdparty/login` | `ts`/`nonce` signature, `s_session`/`s_t` | [login](login.md) | **proven** |
| guest login | `v4/api/guest/login` | same envelope | [login](login.md) | **proven** |
| Google OAuth | loopback + PKCE | Play Services `id_token` | [login](login.md), [session](session.md) | **proven** |
| session and device | `X-Auth-Token`, `X-DeviceId` | token↔device binding | [session](session.md) | **proven** |
| realtime | `/ikxd_cproxy` | RFC 6455 + `ikxd.cproxy.InnerV2` | [realtime](realtime.md) | **proven** |
| resolve ref | `Channel.GetCinfoByVCID` | `net/ihago/channel/srv/mgr/GetCinfoByVCID{Req,Res}.java` | [party](party.md) | **proven** |
| enter channel | `Channel.Enter` | `EnterReq.java:34`, `EnterRes.java:90,105` | [party](party.md) | **proven** |
| send message | `Channel.SendMsg` | `biz.IMMsgItem`, `SendMsgReq/Res` | [party](party.md) | **proven** |
| party card | `Channel.GetCInfo`, `GetCInfoDynamic` | `biz/CInfo.java:113,274`, `biz/CCuteInfo.java:24` | [party](party.md) | **proven** |
| rooms of a party | `Channel.GetCInfoList` | `CInfo.pid` | [party](party.md) | **proven** |
| people online | `Channel.GetOnlines`, `GetMembers`, `Uinfo.GetUinfoByVer` | `biz.ChannelMember`, `biz.UserInfo` | [party](party.md) | **proven** |
| seat map | `Channel.GetStatus` | `com/yy/hiyo/channel/base/k0.java` (bitmask), `biz.SeatUser` | [party](party.md) | **proven** |
| sit | `Channel.Sitdown` | `com/yy/hiyo/channel/service/seat/c.java` `ia()` | [party](party.md) | **proven** |
| change seat | `Channel.ChangeSeat` | `c.java` `A0()` | [party](party.md) | **proven** |
| stand | `Channel.Standup` | `c.java` `V1()` (no `uid`) / `Q1()` (owner) | [party](party.md) | **proven** |
| seat errors | — | `net/ihago/channel/srv/mgr/ECode.java` | [party](party.md) | **read** |
| lock / freeze seat | `Channel.LockSeat`, `FreezeSeat` | `c.java` `u2()` | [party](party.md) | **read** |
| dedicated seat list | `Channel.GetChannelSeats` | — | [party](party.md) | **discarded** — `1004 only server` |
| ask to sit / mic queue | `SitdownPlz`, `AddJoinMicQueue` | — | — | **not tested** |
| level rewards | JSON gateway + cookies | `UriProvider.s1()`, `com/yy/appbase/envsetting/uriprovider/UriProvider.java` | [level rewards](level-rewards.md) | **proven** |
| official group | `official.srv.group.GetGroupInfoByGid` | — | [party](party.md) | **discarded** — HTTP 404 |
| native ABI | JSON ↔ base64 over FFI | `core/src/lib.rs` (this repository) | [core](core.md) | **proven** |

## Known gaps

- `LockSeat` and `FreezeSeat` have their call site read, but no real call was
  made: the body and what the map shows afterwards are still unproven.
- `SitdownPlz` / `AcceptSitdown` and the mic queue were never exercised.
- The official group is not reachable from this host (`404`); the link the card
  shows is the `gid` on the `CInfo` tags.
- Realtime is proven for connect, join, heartbeat and the inbound probe; the
  full list of `uri` values the app subscribes to was not enumerated.

## Maintenance

- A new capability enters this page **before** the client code.
- A call that failed becomes a `discarded` row with the reason, never silence.
- Evidence carrying real account data stays in the handoff, outside the repo.
- When a scope closes, this table should answer without opening the decompiled
  tree: what was read, where, and what is still missing.
