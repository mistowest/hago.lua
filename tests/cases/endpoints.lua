-- Route table and the client's namespace lookup (no network involved).

local hago = require("hagolua")
local endpoints = hago.endpoints

local function count_routes()
  local total = 0
  for _ in pairs(endpoints) do
    total = total + 1
  end
  return total
end

local SESSION = hago.session({ uid = "1", token = "c_auth,s_t" })

return {
  ["the table is complete"] = function(t)
    t.equal(count_routes(), 1840)
  end,

  ["every row has a routing tuple"] = function(t)
    for key, row in pairs(endpoints) do
      t.ok(type(key) == "string" and key ~= "", "key is a string")
      t.ok(type(row.service) == "string" and row.service ~= "", key .. " service")
      t.ok(type(row.method) == "string" and row.method ~= "", key .. " method")
      t.ok(type(row.module) == "string", key .. " module")
    end
  end,

  ["keys derive from the routing tuple"] = function(t)
    local prefix = "net.ihago."
    for key, row in pairs(endpoints) do
      local base = row.service
      if base:sub(1, #prefix) == prefix then
        base = base:sub(#prefix + 1)
      end
      t.equal(key:sub(1, #base + 1), base:lower() .. ".", key)
      t.ok(row.method:match("^%u") ~= nil, key .. " method starts upper case")
      t.ok(row.method:find("%s") == nil, key .. " method has no space")
    end
  end,

  ["a known route is exact"] = function(t)
    t.same(endpoints["base.api.entry.get"], {
      service = "net.ihago.base.api.entry",
      method = "Get",
      module = "Entry",
    })
  end,

  ["keys are snake_cased methods"] = function(t)
    for key in pairs(endpoints) do
      t.ok(key:find("[A-Z]", 1) == nil, key)
    end
  end,

  ["routes resolve to RPC objects"] = function(t)
    local client = hago.client(SESSION)
    local rpc = client.base.api.entry.get
    t.equal(rpc.key, "base.api.entry.get")
    t.equal(rpc.method, "Get")
    t.equal(rpc.service, "net.ihago.base.api.entry")
  end,

  ["route() and the namespace agree"] = function(t)
    local client = hago.client(SESSION)
    t.equal(client:route("base.api.entry.get").method, client.base.api.entry.get.method)
  end,

  ["prefixes are only namespaces that exist"] = function(t)
    local client = hago.client(SESSION)
    t.equal(client:has_prefix("base"), true)
    t.equal(client:has_prefix("base.api.entry"), true)
    t.equal(client:has_prefix("base.api.entry.get"), false)
    t.equal(client:has_prefix("nope"), false)
  end,

  ["unknown names are nil, not errors"] = function(t)
    local client = hago.client(SESSION)
    t.equal(client.nope, nil)
    t.equal(client.base.nope, nil)
  end,

  ["route() rejects an unknown key"] = function(t)
    local client = hago.client(SESSION)
    t.fail(function()
      client:route("base.api.nope")
    end, "unknown endpoint")
  end,

  ["adopting a session swaps credentials"] = function(t)
    local client = hago.client()
    local other = hago.session({ uid = "9", token = "a,b", device = hago.device({ device_id = "d" }) })
    client:adopt(other)
    t.equal(client:uid(), "9")
    t.equal(client.transport.device.device_id, "d")
    t.equal(client:route("base.api.entry.get").method, "Get")
  end,

  ["tostring names the session"] = function(t)
    local text = tostring(hago.client(SESSION))
    t.ok(text:find("uid=1", 1, true) ~= nil, text)
    t.ok(text:find("api.ihago.net", 1, true) ~= nil, text)
  end,
}
