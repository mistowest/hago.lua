-- Client surface: route discovery, dotted keys and the sequential batch.

local hago = require("hagolua")
local protocol = hago.protocol

local function session()
  return hago.session({ uid = "17214523902", token = "abc,def" })
end

--- Reply body with a valid envelope.
local function good_body()
  return protocol.encode(protocol.RESPONSE, {
    result = { errcode = 0, errmsg = "", magic = protocol.MAGIC },
  })
end

--- A client whose transport never touches the network.
local function stubbed(replies)
  local client = hago.client(session())
  local index = 0
  client.transport.rpc = function(_, spec)
    index = index + 1
    local reply = replies[index]
    if reply == nil then
      reply = replies[#replies]
    end
    if reply == false then
      return { ok = false, code = "transport", message = "boom" }
    end
    return {
      ok = true,
      status = 200,
      body = good_body(),
      headers = {},
      elapsed_ms = 3,
      route = spec.method,
    }
  end
  return client
end

return {
  ["namespaces groups the route table"] = function(t)
    local namespaces = hago.namespaces()
    local entry = namespaces["base.api.entry"]
    t.ok(entry, "expected the base.api.entry namespace")
    local found = false
    for _, name in ipairs(entry) do
      if name == "get" then
        found = true
      end
    end
    t.ok(found, "expected entry.get in the namespace")
    local sorted = true
    for index = 2, #entry do
      if entry[index - 1] > entry[index] then
        sorted = false
      end
    end
    t.ok(sorted, "method names should be sorted")
  end,

  ["endpoint returns the routing tuple"] = function(t)
    local service, method, module = hago.endpoint("base.api.entry.get")
    t.equal(service, "net.ihago.base.api.entry")
    t.equal(method, "Get")
    t.equal(module, "Entry")
    t.fail(function()
      hago.endpoint("nope.nope.nope")
    end, "unknown endpoint")
  end,

  ["a dotted key resolves to the same route"] = function(t)
    local client = stubbed({ true })
    local reply = client:try_call("base.api.entry.get", "\8\1")
    t.equal(reply:ok(), true)
    t.equal(reply.route, "base.api.entry.get")
    t.equal(client:route("base.api.entry.get").service, "net.ihago.base.api.entry")
  end,

  ["batch keeps order and survives one failure"] = function(t)
    local client = stubbed({ true, false, true })
    local replies = client:batch({
      { key = "base.api.entry.get", body = "\8\1" },
      { route = "base.api.entry/get", body = "\8\1" },
      { key = "base.api.entry.get", body = "\8\1" },
    })
    t.equal(#replies, 3)
    t.equal(replies[1]:ok(), true)
    t.equal(replies[2]:ok(), false)
    t.equal(replies[2]:error().kind, "transport")
    t.equal(replies[3]:ok(), true)
  end,

  ["batch accepts routing tuples"] = function(t)
    local client = stubbed({ true, true })
    local replies = client:batch({
      { service = "net.ihago.base.api.entry", method = "Get", body = "\8\1" },
      { service = "net.ihago.base.api.entry", method = "Entry.Get", body = "\8\1" },
    })
    t.equal(#replies, 2)
    t.equal(replies[1]:ok(), true)
    t.equal(replies[1].route, "base.api.entry.get")
    t.equal(replies[2].route, "base.api.entry.get")
  end,

  ["batch rejects a spec without a key"] = function(t)
    local client = stubbed({ true })
    t.fail(function()
      client:batch({ { body = "" } })
    end, "no key/route")
  end,

  ["uid comes from the session"] = function(t)
    t.equal(stubbed({}):uid(), "17214523902")
    t.equal(hago.client(nil):uid(), "")
  end,
}
