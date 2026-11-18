# hago.lua — documentation index

The client speaks to Hago 5.56.2 (`com.yy.hiyo`) through the y-micro dispatch
and a realtime socket. These pages go from the wire to the modules that wrap it.

## Start here

- [Wire protocol](protocol.md) — the single dispatch endpoint, headers,
  `common.Result`, error codes
- [Login](login.md) — `thirdparty/login` and `guest/login`, signatures and
  failure codes
- [Two sessions](session.md) — the two credentials a Google login produces and
  when each one is renewed
- [Parties](party.md) — resolve a ref or `cid`, enter, send, read the card and
  the seats

## Reference

- [Realtime](realtime.md) — `/ikxd_cproxy` handshake, `InnerV2` frames and the
  `uri` table
- [Level rewards](level-rewards.md) — the web page, the JSON gateway with
  WebView cookies and the EXP tasks
- [Native core](core.md) — the Rust cdylib, the JSON/base64 FFI and its limits
- [Decompiled-code coverage](coverage.md) — what was read in the app, where,
  and what is still missing
- [APK inventory](inventory/README.md) — 1,840 routes, messages, manifest and
  native libraries
- [Areas](areas/INDEX.md) — one dossier per `net/ihago` area

## Quick reference

| Constant | Value |
| --- | --- |
| Host | `https://api.ihago.net` |
| Dispatch | `POST /ymicro/api` |
| Service | header `X-Ymicro-Api-Service-Name` |
| Method | header `X-Ymicro-Api-Method-Name`, as `Module.Method` |
| Body | raw protobuf request |
| Reply | protobuf; field 1 = `common.Result` |
| Success | `errcode == 0` and `magic == 1214343023` |
| Auth | `X-Auth-Token`, percent-encoded, bound to `X-DeviceId` |
| Realtime | `/ikxd_cproxy`, `ikxd.cproxy.InnerV2` |
