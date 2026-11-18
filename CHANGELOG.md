# Changelog

## Unreleased

- Docs/tools: `tools/scan_apk.py` reads the decompiled tree and the route table
  and generates the structural inventory as versioned Markdown:
  `docs/inventory/` (manifest, permissions, exported components, 1,840 routes
  across 203 services, request/response fields, 36 native libraries and package
  counts) and `docs/areas/` (one dossier per `net/ihago` area, 46). 1,766 of
  the routes have both request and response located; the other 74 are server or
  admin routes with no class in the APK. The inventory says what exists; the
  [coverage page](docs/coverage.md) says what works.
- Docs: `docs/README.md` now indexes every page, and `docs/coverage.md`
  records, per capability, the route, the path in the decompiled tree, where
  the evidence lives and whether it is proven, read, discarded or not tested.
  The table that lived in `docs/party.md` moved there, so the coverage page is
  the single place to answer "what was read and what is missing".
- Parties: `party.seats` reads the seat map from `Channel.GetStatus` and splits
  it into `available`, `blocked` and `occupied`; `party.seat_rows` is the
  per-seat view and `party.take_seat` tries `Channel.Sitdown` without raising,
  returning `ok`, `code` and the error name. `party.sit` and `party.stand` are
  the raw calls. The seat `status` field is a bitmask in the app
  (`com/yy/hiyo/channel/base/k0`), not the `biz.SeatStatus` enum: `1` locks,
  `2` marks game-ready, `4`/`8` close the mic, `64` freezes; absent means open.
  `tools/seats.lua` lists the map, probes a blocked seat (expects `1500`) and
  then an open one, checks the result on `GetStatus` and stands up; `--seat N`
  tries one number, `--auto` takes the first open one. Verified live: `Sitdown`
  on a locked seat answered `1500 SEAT_LOCKED` with the map unchanged, on the
  open seat it answered `0` with `res.seat` and the next `GetStatus` showed the
  uid; `ChangeSeat` answered `1500` on the locked seat and `1504 NOT_ON_SEAT`
  on the open one; `Standup` with a foreign `uid` answered `1003 NO_PERMIT`,
  without it `0`; `GetChannelSeats` answered `1004 only server`.
- Parties: `party.info` takes a canonical `cid` or the short ref and returns
  the header (`cid`, `vcid`, name, `creator`, `owner`, `channel_type`), the
  passcode, `online`, `is_private`, `tags`/`groups` and the relationships — the
  `parent` party of a room (from `pid`) or the `rooms` of a party
  (`GetCInfoList`). `party.users` lists who is online with profile, role and
  seat, from `GetStatus` + `GetOnlines` + `GetUinfoByVer` + `GetMembers`;
  `party.status`, `online_uids`, `profiles` and `member_rows` are the pieces.
  The owner is its `uid`, with `owner_vid` and `owner_nickname` resolved through
  `party.profile`, so the short id comes back even when the owner is offline.
  `tools/party_info.lua` prints the whole card (`--json` for the raw table).
  `biz.CInfo` now declares `owner` (tag 4), `is_private` (20), `official` (21)
  and `tags` (42, with `biz.Tag.gid` at 30), and `biz.UserInfo` gained the
  profile fields. Verified live: `GetCInfo` returns `ccute_info.vcid` for a
  `cid`, so the `cid` → ref direction needs no extra call; `GetStatus` returns
  owner and seats but no online count on this server, so the total comes from
  `GetOnlines`; `GetGroupInfoByGid` answers 404 and is not used.
- Session: an `X-Auth-Token` that already contains percent escapes is sent
  untouched instead of being encoded twice, which the server rejected with
  `HTTP 401`. Tokens saved by the login flow are already header-ready.
- Parties: `Channel.GetCInfoDynamic` fills `CInfo.password` (tag 22) in the
  clear, so `hago.party.password` reads a locked party's passcode without
  entering and without spending the rate-limited `Channel.Enter` attempts;
  `open_party` forwards `{ password = … }` to `Enter`. The same pass adds
  `GetUserJoined` (`party.joined`), `Channel.Leave` (`party.leave`) and
  `GetUinfoByVidVer` (`party.uid_from_vid`), and `is_cid` now accepts the `V1`
  channels the API still returns as well as `V2`. The message specs follow the
  app's `CInfo`/`GetCInfoDynamicRes`/`GetUserJoinedRes`/`LeaveReq`/`ShowInfo`
  and the extended `EnterReq`. Ten offline cases (169 total) and
  `docs/party.md`.
- Level rewards (`hagolua/level_rewards.lua`, `hago.level_rewards`): the level
  centre's web page uses a JSON gateway with the WebView cookies (`uaasCookie`
  and `hagouid`), not the protobuf dispatch. On Android the page's
  `simpleMicro` middleware posts to `/ymicro/sapi` with the `X-*` headers in
  the query and a `text/plain` body; that is the route used here.
  `CTaskAPP.GetStatus` lists the tasks and `CTaskAPP.Receive` collects one;
  `claim_ready` walks the ready ones with a pause and records a failure
  without dropping the rest. The per-level rewards and badge are granted
  automatically, and the draw tab spends tickets, so neither is part of this
  module. `tools/level_rewards.lua` lists by default and collects with
  `--claim`. Verified live: 12 tasks, 9 ready, `Receive` flipped one to
  `status = 3`; another kept `status = 2` on an empty `suc_list` but was
  collected later by the page inside the app, so an empty reply is now checked
  against a fresh `GetStatus` and retried instead of being reported as already
  collected. Nine offline cases (159 total) and `docs/level-rewards.md`.
- Windows: `build.ps1` produces `hagolua/_lib/hago_core.dll` without needing
  LuaJIT headers or an import library (mlua links the Lua API through
  raw-dylib); `hagolua/core.lua` now looks for both the `.so` and the `.dll`
  name, and `-Link -LuaJit` keeps the explicit-import-library path for older
  toolchains. `hagolua/platform.lua` holds the only OS-dependent code: the
  browser opener (Windows, macOS, Linux) and the `0600` restriction, skipped
  where the platform has no POSIX mode. The offline suite stopped depending on
  `stat`/`ls`, CI builds and tests on `windows-latest`, and `rand_bytes` uses
  the OS random source through `getrandom` instead of opening `/dev/urandom`
  (which does not exist there). `util.retry` uses the 5.1 `unpack` and a local
  `pack`, so it no longer needs the Lua 5.2 additions that a stock LuaJIT build
  does not enable.
- Realtime channel (`hagolua/realtime.lua`, `hago.realtime`): the
  `ikxd_cproxy` WebSocket, `ikxd.cproxy.CProxy` framing (header, uri, body at
  field number = uri), gzip expansion, join/leave/heartbeat bodies, sequence
  numbering, and the two read loops (`run`, `frames`) with the heartbeat clock
  driven by `HeartbeatRes.next` and an optional `duration_ms` deadline.
- Rust core: `ws_open` (tungstenite) returning a socket userdata with
  `send` / `recv` / `close` / `url` / `alive`, and `gunzip`.
- `hago.realtime` exported; `connect` accepts an injected socket so the module
  is testable offline.
- `tools/realtime.lua`: connect, join a party and print frames (`--json` for
  one object per line).
- Verified against the live server: RFC 6455 upgrade, `JoinRoomReq` accepted,
  `ProbeNotify` on connect, `HeartbeatRes` (`next = 15`) after each heartbeat,
  and an `ack` (`uri = 0`, `header.code = 4`) for an unroutable uri.
- Docs: `docs/realtime.md`, `docs/core.md`; README gains a realtime section and
  the status no longer says pushes are unimplemented. `docs/protocol.md` notes
  the 2^53 limit on int64 fields.
- Examples: `examples/realtime.lua` (join, print frames, leave).
- Client: `client:batch(specs)` (sequential, one Response per spec, failures
  carried in `:error()`), plus `hago.namespaces()` / `hago.endpoint(key)` route
  discovery without touching the network.
- Tests: 25 new cases (149 total).

## 0.1.0

First release.

- Rust core (`core/`, mlua cdylib) with pooled HTTPS, 3DES-CBC, MD5, SHA-256,
  base64, JSON and a one-shot loopback server for the OAuth redirect.
- Protobuf wire codec driven by field tables: varint, zigzag, fixed64, double,
  length-delimited, packed repeated fields, nested messages, unknown fields
  preserved on decode.
- Message specs for the dispatch envelope (`common.Response` /
  `common.Result`), the channel calls and the IM group send.
- Route table with the 1840 service/method pairs, generated by
  `tools/gen_endpoints.lua`.
- Dispatch transport with the full device header set and the percent-encoded
  auth token; replies parsed into `Response` with `:ok`, `:code`, `:message`,
  `:decode`, and typed failures (`transport`, `http`, `proto`, `api`).
- Client with namespaced routes (`client.base.api.entry.get`), dotted-key calls
  and three call styles (`:raw`, `:try`, `:response`).
- Login: third-party (Google token), guest, device-derived `ts`/`nonce`,
  `s_session` decoding, `c_auth` token construction; Google loopback + PKCE
  flow with a stored refresh token, documented as two stages (Google session,
  then Hago session) in `docs/session.md`.
- Parties: ref/link resolution (`GetCinfoByVCID`, `GetCInfo`, link following),
  `Enter` and `SendMsg` in `hagolua/party.lua`, with `tools/send_msg.lua` and
  `examples/send_party.lua`.
- Typed views over decoded rooms, messages, users and paged lists
  (`hagolua/model.lua`).
- Helpers for sequence ids, percent decoding, chunking, pacing (token bucket)
  and retry with backoff (`hagolua/util.lua`).
- `core.get` (redirect-aware) and `core.sleep_ms` for the helpers above.
- CLI (`tools/login.lua`) for all login modes, plus `--write`, `--json`,
  `--env test`.
- Session files at `0600`, device identity carried with the token.
- Self-contained test suite (82 cases) and CI.
