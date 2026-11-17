-- Reply handling and header building, with hand-made dispatch payloads.

local hago = require("hagolua")
local protocol = hago.protocol
local rest = require("hagolua.rest")
local transport = require("hagolua.transport")

local ROUTE = "base.api.entry/get"

--- Body of a successful dispatch reply.
local function reply_body(code, magic)
  return protocol.encode(protocol.RESPONSE, {
    result = {
      errcode = code or 0,
      errmsg = code == 0 and "" or "nope",
      magic = magic == nil and protocol.MAGIC or magic,
    },
  })
end

local function payload(body, extra)
  local value = { ok = true, status = 200, body = body, headers = {}, elapsed_ms = 12 }
  for key, item in pairs(extra or {}) do
    value[key] = item
  end
  return value
end

local function error_of(fn)
  local ok, err = pcall(fn)
  return ok and nil or err
end

return {
  ["a good reply parses"] = function(t)
    local response = rest.parse(payload(reply_body(0)), ROUTE)
    t.equal(response:ok(), true)
    t.equal(response:code(), 0)
    t.equal(response:magic(), protocol.MAGIC)
    t.equal(response.elapsed_ms, 12)
  end,

  ["decode reads the payload"] = function(t)
    local body = protocol.encode(protocol.CHANNEL_INFO_RES, {
      result = { errcode = 0, magic = protocol.MAGIC },
      cinfo = { cid = "123", name = "room" },
      my_role = 3,
    })
    local response = rest.parse(payload(body), "channel.srv.mgr/get_cinfo")
    local decoded = response:decode(protocol.CHANNEL_INFO_RES)
    t.equal(decoded.cinfo.cid, "123")
    t.equal(decoded.cinfo.name, "room")
    t.equal(decoded.my_role, 3)
  end,

  ["an empty body fails as proto"] = function(t)
    local err = error_of(function()
      rest.parse(payload(""), ROUTE)
    end)
    t.equal(err.kind, "proto")
  end,

  ["a bad magic fails as proto"] = function(t)
    local err = error_of(function()
      rest.parse(payload(reply_body(0, 42)), ROUTE)
    end)
    t.equal(err.kind, "proto")
    t.ok(err.message:find("magic", 1, true) ~= nil, err.message)
  end,

  ["a business error fails with its code"] = function(t)
    local err = error_of(function()
      rest.parse(payload(reply_body(20453)), ROUTE)
    end)
    t.equal(err.kind, "api")
    t.equal(err.code, 20453)
    t.equal(err.service, "base.api.entry")
    t.equal(err.method, "get")
    t.equal(err.message, "nope")
  end,

  ["transport failures keep their kind"] = function(t)
    local err = error_of(function()
      rest.parse({ ok = false, code = "transport", message = "connection refused" }, ROUTE)
    end)
    t.equal(err.kind, "transport")
    t.equal(err.message, "connection refused")
  end,

  ["http failures keep the status"] = function(t)
    local err = error_of(function()
      rest.parse({ ok = false, code = "http", status = 502, message = "HTTP 502" }, ROUTE)
    end)
    t.equal(err.kind, "http")
    t.equal(err.status, 502)
  end,

  ["transient failures are recognised"] = function(t)
    t.equal(rest.transient({ kind = "transport", message = "reset" }), true)
    t.equal(rest.transient({ kind = "http", status = 408 }), true)
    t.equal(rest.transient({ kind = "http", status = 429 }), true)
    t.equal(rest.transient({ kind = "http", status = 503 }), true)
    t.equal(rest.transient({ kind = "http", status = 401 }), false)
    t.equal(rest.transient({ kind = "api", code = 20453 }), false)
    t.equal(rest.transient("boom"), false)
  end,

  ["error details are exposed"] = function(t)
    local body = protocol.encode(protocol.RESPONSE, {
      result = {
        errcode = 20453,
        errmsg = "nope",
        magic = protocol.MAGIC,
        details = { { type_uri = 1, localize_message = { lang = "pt", message = "sessao" } } },
      },
    })
    local response = rest.try(payload(body), ROUTE)
    local details = response:details()
    t.equal(#details, 1)
    t.equal(details[1].localize_message.message, "sessao")
  end,

  ["try() returns errors instead of raising"] = function(t)
    local response = rest.try(payload(reply_body(20453)), ROUTE)
    t.equal(response:ok(), false)
    t.equal(response:code(), 20453)
    t.equal(response:message(), "nope")
  end,

  ["try() survives a body that is not protobuf"] = function(t)
    local response = rest.try(payload("not a protobuf"), ROUTE)
    t.ok(response ~= nil)
    t.equal(response:ok(), false)
    t.equal(response:error(), nil)
  end,

  ["try() never raises on transport failures"] = function(t)
    local response = rest.try({ ok = false, code = "transport", message = "no route" }, ROUTE)
    t.equal(response:ok(), false)
    t.equal(response:code(), -1)
    t.equal(response:message(), "no route")
    t.equal(response:error().kind, "transport")
  end,

  ["try() keeps the HTTP status"] = function(t)
    local response = rest.try({ ok = false, code = "http", status = 503, message = "HTTP 503" }, ROUTE)
    t.equal(response.status, 503)
    t.equal(response:error().kind, "http")
    t.equal(response:error().status, 503)
  end,

  ["device headers are always present"] = function(t)
    local device = hago.device({ device_id = "device-1" })
    local pipe = transport.new(hago.session({ uid = "1", token = "a,b", device = device }))
    local headers = pipe:headers()
    t.equal(headers["X-DeviceId"], "device-1")
    t.equal(headers["X-App-Name"], "hago")
    t.equal(headers["Content-Type"], protocol.PROTO_CONTENT_TYPE)
    t.ok(headers["X-App-Ver"] ~= nil, "app version")
    t.ok(headers["User-Agent"] ~= nil, "user agent")
  end,

  ["the auth token is percent-encoded once"] = function(t)
    local device = hago.device({ device_id = "device-1" })
    local session = hago.session({ uid = "1", token = "a+b/c,d", device = device })
    local headers = transport.new(session):headers()
    t.equal(headers[protocol.AUTH_HEADER], "a%2Bb%2Fc%2Cd")
  end,

  ["an anonymous transport sends no token"] = function(t)
    local headers = transport.new(nil, { device = hago.device({ device_id = "d" }) }):headers()
    t.equal(headers[protocol.AUTH_HEADER], nil)
    t.equal(headers["X-DeviceId"], "d")
  end,

  ["rpc adds the routing headers"] = function(t)
    local device = hago.device({ device_id = "device-1" })
    local pipe = transport.new(hago.session({ uid = "1", token = "a,b", device = device }))
    local seen
    local original = hago.core.post
    hago.core.post = function(url, body, headers)
      seen = { url = url, body = body, headers = headers }
      return { status = 200, body = reply_body(0), headers = {}, elapsed_ms = 1 }
    end
    local ok, reply = pcall(pipe.rpc, pipe, {
      service = "net.ihago.base.api.entry",
      module = "Entry",
      method = "Get",
      body = "\8\1",
    })
    hago.core.post = original
    t.equal(ok, true, tostring(reply))
    t.equal(seen.url, hago.config.DEFAULT_HOST .. hago.config.DISPATCH_PATH)
    t.equal(seen.body, "\8\1")
    t.equal(seen.headers[protocol.YMICRO_SERVICE_HEADER], "net.ihago.base.api.entry")
    t.equal(seen.headers[protocol.YMICRO_METHOD_HEADER], "Entry.Get")
  end,

  ["transport errors never raise"] = function(t)
    local original = hago.core.post
    hago.core.post = function()
      error("boom")
    end
    local pipe = transport.new(hago.session({ uid = "1", token = "a,b" }))
    local reply = pipe:rpc({ service = "s", module = "M", method = "X", body = "" })
    hago.core.post = original
    t.equal(reply.ok, false)
    t.equal(reply.code, "transport")
    t.ok(reply.message:find("boom", 1, true) ~= nil, reply.message)
  end,
}
