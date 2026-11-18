# Parties

A party is a channel. Its canonical id is the `cid`
(`C_<n>_V<version>_<region>_<n>_<region>`, with `V1` and `V2` both in the
wild), but nobody types that: invite links and share codes carry a short ref
that the server resolves. `hagolua.party` runs the same three steps the app runs:

1. **resolve** — `Channel.GetCinfoByVCID` turns the ref into the full `CInfo`
   (or `Channel.GetCInfo` when the input already is a `cid`);
2. **enter** — `Channel.Enter` visits/joins the channel by `cid`;
3. **send** — `Channel.SendMsg` posts a section list to the `cid`.

Entering is what makes a party you found through a link usable: `SendMsg` goes
through for a channel the account has entered, even when the party never shows
up in `GetMyJoined` — that only lists parties the account *joined*.

A locked party needs one more step before `Enter`: `Channel.GetCInfoDynamic`
answers with `CInfo.password` (`tag 22`) in the clear, so `party.password` reads
the passcode without entering and without spending `Channel.Enter` attempts,
which are rate limited.

The app itself never asks for that passcode: it reads the field from the header
and forwards it to `EnterReq`. `biz.CInfo` declares `password` at tag 22,
`GetCInfoDynamicRes` carries the whole `CInfo` at field 10 and the request needs
only the `cid` — `selector` is optional. `Channel.GetCinfoByVCID` also fills the
field, so a share link alone is enough to read the code.

A/B against the live server, with an account that is **not** a member of the
party:

| Call | Relevant reply |
| --- | --- |
| `Channel.GetCInfo` without a selector | `{cid, name}` |
| `Channel.GetCInfo` with `selector.password` | `{cid, name}` |
| `Channel.GetCInfoList` with the same selectors | `{cid, name}` |
| `Channel.GetCInfoDynamic` | `{cid, name, password}` |
| `Channel.GetCinfoByVCID` | `{cid, name, password}` |
| `Channel.GetUserJoined` | the account's channels, no passcode |

`Channel.Enter` with the code read this way answers `result.magic` instead of
`1102`, which confirms it. Reading does not spend an `Enter` attempt and does
not touch the rate limiter; entering is still a separate, limited call.

If the product wants to hide the passcode, the fix belongs on the server: fill
`password` only when the caller's relation to the channel justifies it, or
replace the value with a short-lived entry token validated on `Enter`. `EnterReq`
already has `enter_token` (tag 11), but it is a different flow and does not
replace the passcode.

## References

`hagolua.party` accepts three spellings and normalizes them itself:

| Input | Example | How it becomes a `cid` |
| --- | --- | --- |
| canonical id | `C_1234_V2_BR_0_BR` | `Channel.GetCInfo` |
| invite ref | `abc123456` | `Channel.GetCinfoByVCID` |
| share link | `https://…/d/abc123456` | the `roomId` query value, else the link is followed and the id read from where it lands |

`party.is_cid`, `party.parse_ref` and `party.id_from_link` are the pieces, if you
need them on their own. `parse_ref` never touches the network; `follow_link`
does, and gives up quietly when the link cannot be followed.

## Using it

```lua
local hago = require("hagolua")
local client = hago.client(hago.load_session(".session.json"))

local header = hago.party.open_party(client, "https://…/d/abc123456")
local room = hago.model.room(header)
print(room.cid, room.name)

local message = hago.party.send(client, room.cid, "hello")
print(hago.model.message(message).text)
```

`open_party` resolves and, by default, enters — entering an already-joined party
is harmless. Pass `{ enter = false }` to resolve only, which is what you want
when you just need the channel header.

A locked party takes its passcode on `Enter`:

```lua
local code = hago.party.password(client, cid)   -- GetCInfoDynamic
local header = hago.party.open_party(client, cid, { password = code })
```

The steps are also available separately:

```lua
local header = hago.party.resolve(client, ref)     -- CInfo
local entered = hago.party.enter(client, header.cid) -- EnterRes (cinfo, onlines)
local message = hago.party.send(client, header.cid, "hi", { nick = "me" })
```

`send` builds a single `text` section; pass `cseq` to control the client-side
sequence id, otherwise a random one shaped like the app's is generated. The
reply's `msg` is the created message (`msgid`, `ts`, `sections`).

## Party card and the people online

`party.info(client, ref)` accepts either spelling — the canonical `cid` or the
short ref — and returns one table with the header and the relationships:

```lua
local data = hago.party.info(client, "<cid or ref>")
print(data.cid, data.vcid, data.type)      -- both ids, "party" or "room"
print(data.owner, data.online, data.locked)
print(data.owner_vid, data.owner_nickname) -- the owner's short id and nickname

for _, tag in ipairs(data.tags) do
  print(tag.text, tag.gid)                 -- the group behind the tag
end
for _, room in ipairs(data.rooms or {}) do
  print(room.cid, room.name, room.vcid)    -- rooms of a party
end
```

The `cid` → ref direction comes from `CInfo.ccute_info.vcid`, which
`GetCInfo` already returns; the ref → `cid` direction stays on `GetCinfoByVCID`.
A room carries `parent` (the party its `pid` points to) instead of `rooms`.

The owner is the account's `uid`; `party.profile(client, uid)` reads the profile
behind it, so `owner_vid` and `owner_nickname` are filled even when the owner is
offline and outside `users`.

The online list is on by default; `{ users = false }` skips it:

```lua
for _, user in ipairs(data.users or {}) do
  print(user.uid, user.nickname, user.role_name, user.seat)
end
```

`party.users` combines `GetStatus` (owner and seats), `GetOnlines` (uids),
`Uinfo.GetUinfoByVer` (profiles) and `GetMembers` (role). Roles follow the app's
`biz.ChannelRoleType`: `1 guest`, `5 member`, `10 admin`, `15 owner`. A uid that
only appears on a seat is kept, so a speaker missing from `GetOnlines` is not
dropped. `GetStatus` did not fill `onlines` on this server, so the count falls
back to the number of uids returned by `GetOnlines`.

| Function | Does |
| --- | --- |
| `party.is_cid(x)` | true for a canonical `cid` (`V1` or `V2`) |
| `party.parse_ref(x)` | reduce a link/`roomId`/ref to a resolvable id, offline |
| `party.resolve(client, ref)` | `CInfo` for the ref, link or `cid` |
| `party.enter(client, cid)` | `Channel.Enter`; returns the `EnterRes` |
| `party.leave(client, cid)` | `Channel.Leave`; `{ min_base = true }` also drops the base |
| `party.send(client, cid, text)` | `Channel.SendMsg`; returns the created message |
| `party.open_party(client, ref, opts)` | resolve and, unless `enter = false`, enter |
| `party.info(client, ref, opts)` | header, ids, owner, tags/groups, parent/rooms and users |
| `party.password(client, cid)` | passcode from `GetCInfoDynamic`, or `nil` when open |
| `party.dynamic_cinfo(client, cid)` | the live `CInfo` plus `online` |
| `party.rooms(client, cid)` | rooms of a party (`GetCInfoList`) |
| `party.status(client, cid)` | `GetStatus`: owner, `onlines` and seats |
| `party.online_uids(client, cid)` | uids online (`GetOnlines`) |
| `party.profiles(client, uids)` | profiles by uid (`GetUinfoByVer`) |
| `party.profile(client, uid)` | profile for one uid, or `{}` when unknown |
| `party.member_rows(client, cid, uids)` | roles by uid (`GetMembers`) |
| `party.users(client, cid)` | online people with profile, role and seat |
| `party.joined(client, uid)` | channels the account joined (`CInfo` list) |
| `party.uid_from_vid(client, vid)` | the `uid` behind a profile's short `vid` |

## From the shell

```sh
luajit tools/send_msg.lua --to <ref|link|cid> --text "hello"
luajit tools/send_msg.lua --to https://…/d/abc123456 --text "hi" --json
luajit tools/party_info.lua <cid|ref>
luajit tools/party_info.lua <cid|ref> --json
```

Without `--no-enter` the channel is entered first. `--json` prints the `cid`,
the `msgid` and the message text, which makes the tool easy to script.

The same flow, as a runnable file, is in `examples/send_party.lua`.

## Reading what came back

Replies are protobuf, and the specs live in `hagolua.protocol`. The decoded
tables are usable as they are; `hagolua.model` adds stable names for the three
shapes that keep coming up:

```lua
local joined = client.channel.srv.mgr.get_my_joined:response("")
local rooms = hago.model.rooms(joined:decode(hago.protocol.MY_JOINED_RES).cinfos or {})

for _, room in ipairs(rooms) do
  print(room.cid, room.name, room.channel_type, room.vcid)
end
```

| View | Fields | From |
| --- | --- | --- |
| `model.room` | `cid`, `name`, `bulletin`, `avatar`, `creator`, `channel_type`, `vcid` | `biz.CInfo` |
| `model.message` | `id`, `ts`, `role`, `seqid`, `cseq`, `text`, `sections` | `biz.IMMsgItem` |
| `model.user` | `uid`, `nickname`, `avatar`, `gender`, `level`, `vip_level` | profile-shaped tables |
| `model.paging` | `items`, `count`, `offset`, `has_more` | list replies |

Every view keeps the original table under `raw`, so nothing is hidden or lost.

## Pacing

A loop that sends or resolves in bulk will trip the server's rate limiter
(`20454`). Two helpers from `hagolua.util` are enough to stay under it:

```lua
local util = hago.util
local bucket = util.bucket(2, 1)          -- 2 calls/s, 1 in flight

for _, ref in ipairs(refs) do
  bucket:acquire()                        -- blocks as needed
  local header = hago.party.resolve(client, ref)
end
```

`util.retry(fn, { attempts = 4, retry_if = ... })` wraps a single call with
exponential backoff and jitter, and `util.rand_seq(n)` is what `party.send` uses
for `cseq`.
