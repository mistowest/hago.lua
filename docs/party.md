# Parties

A party is a channel. Its canonical id is the `cid`
(`C_<n>_V2_<region>_<n>_<region>`), but nobody types that: invite links and
share codes carry a short ref that the server resolves. `hagolua.party` runs the
same three steps the app runs:

1. **resolve** — `Channel.GetCinfoByVCID` turns the ref into the full `CInfo`
   (or `Channel.GetCInfo` when the input already is a `cid`);
2. **enter** — `Channel.Enter` visits/joins the channel by `cid`;
3. **send** — `Channel.SendMsg` posts a section list to the `cid`.

Entering is what makes a party you found through a link usable: `SendMsg` goes
through for a channel the account has entered, even when the party never shows
up in `GetMyJoined` — that only lists parties the account *joined*.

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

The steps are also available separately:

```lua
local header = hago.party.resolve(client, ref)     -- CInfo
local entered = hago.party.enter(client, header.cid) -- EnterRes (cinfo, onlines)
local message = hago.party.send(client, header.cid, "hi", { nick = "me" })
```

`send` builds a single `text` section; pass `cseq` to control the client-side
sequence id, otherwise a random one shaped like the app's is generated. The
reply's `msg` is the created message (`msgid`, `ts`, `sections`).

## From the shell

```sh
luajit tools/send_msg.lua --to <ref|link|cid> --text "hello"
luajit tools/send_msg.lua --to https://…/d/abc123456 --text "hi" --json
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
