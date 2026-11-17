# Wire protocol

Everything after login goes through one dispatch endpoint:

```
POST https://api.ihago.net/ymicro/api
```

The routing lives in headers, so the URL never changes:

| Header | Value |
| --- | --- |
| `X-Ymicro-Api-Service-Name` | the service, e.g. `net.ihago.base.api.entry` |
| `X-Ymicro-Api-Method-Name` | `<module>.<method>`, e.g. `Entry.Get` |
| `X-Auth-Token` | percent-encoded session token |
| `Content-Type` | `application/proto` |
| `X-App-Ver`, `X-App-Name`, `X-App-Channel`, `X-DeviceId`, `X-DeviceType`, `X-Client-Net`, `X-OsType`, `X-Os-Ver`, `X-Lang`, `X-Reg-Country`, `X-Region`, `X-Sdk-Ver`, `X-CpuArch`, `X-Apk-Abi`, `X-Pcid` | device identity |

The bare method name is rejected (`malformed method name`); the module prefix is
part of the header. The body is the serialized request message, and a request
with no fields is an empty body.

## The reply envelope

Every reply body starts with field 1 of `common.Response`, which is
`common.Result`:

```
common.Response {
  common.Result result = 1;
}

common.Result {
  int32   errcode = 1;
  string  errmsg  = 2;
  int32   magic   = 3;   // 1214343023 on every real reply
  Detail  details = 10;  // repeated, localized messages
}
```

A reply is successful when `errcode == 0` **and** `magic == 1214343023`. The
magic is the cheapest way to tell a real y-micro reply from an HTML error page
or a proxy response; `hagolua.rest` treats a missing or wrong magic as a
protocol error, not a business error.

The rest of the reply (field 10 onwards) is message-specific.

## Encoding messages

There is no usable `.proto` in the app, so messages are declared as field tables
in `hagolua/protocol.lua` and encoded by `hagolua/proto.lua`:

```lua
local proto = require("hagolua.proto")

local REQ = proto.define("example.Req", function(m)
  m:add(1, "cid", "string")
  m:add(2, "limit", "int")
  m:add(3, "tags", "string", { repeated = true })
end)

local body = proto.encode(REQ, { cid = "123", limit = 20, tags = { "a", "b" } })
local values = proto.decode(REQ, body)   -- { cid = "123", limit = 20, tags = { "a", "b" } }
```

Supported kinds: `int` (varint), `sint` (zigzag), `bool`, `string`, `bytes`,
`double`, `fixed64`, `message`. `repeated` and `packed` are options.

Numbers are Lua numbers, so integers are exact up to 2^53. That covers uids and
millisecond timestamps, but not everything: the realtime probe timestamp is in
nanoseconds (around 1.7e18) and would lose precision in a round-trip. For a
field like that, keep the raw `body` and send the bytes back instead of
decoding and re-encoding.

Decoding keeps unknown fields in `_unknown`, so a reply can be partially
decoded without losing what the specs do not model yet — the realtime channel
uses that to read a body whose uri has no spec.

## Route keys

`hagolua/endpoints.lua` maps dotted keys to routing tuples:

```lua
["base.api.entry.get"] = { service = "net.ihago.base.api.entry", method = "Get", module = "Entry" },
```

The key is the service path without the `net.*` prefix, plus the method in
snake case. `client.base.api.entry.get` resolves the same entry, and
`client:call("base.api.entry.get", body)` skips the namespace walk.

## Errors the transport can produce

`:response` raises a table with `kind`; `:try` never raises and reports the
same facts through `:error()` (plus `:code()` / `:message()`):

| `kind` | Meaning |
| --- | --- |
| `transport` | the request never completed (DNS, TLS, timeout) |
| `http` | a non-200 status, with `status` |
| `proto` | the body is not a y-micro reply (no `common.Result`, wrong magic) |
| `api` | the server answered with a business error, with `code`, `service`, `method` |
