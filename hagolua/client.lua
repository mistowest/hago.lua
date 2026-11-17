-- The client object: one transport, one reply layer, every namespace bound.
--
-- ```lua
-- local client = require("hagolua").client(session)
-- local reply = client.base.api.entry.get:response("\8\1")
-- print(reply:ok(), reply:code())
-- ```
--
-- Every RPC in `hagolua.endpoints` is reachable through nested namespaces; the
-- leaf is a callable object with `:raw`, `:try` and `:response`.

local rest = require("hagolua.rest")
local transport = require("hagolua.transport")
local endpoints = require("hagolua.endpoints")

local M = {}

local Client = {}
Client.__index = Client

local Rpc = {}
Rpc.__index = Rpc

--- Fire the RPC and return the transport payload untouched.
function Rpc:raw(body)
  return self.client.transport:rpc({
    service = self.service,
    method = self.method,
    module = self.module,
    body = body or "",
  })
end

--- Fire the RPC and return a Response, business errors included.
function Rpc:try(body)
  return rest.try(self:raw(body), self.key)
end

--- Fire the RPC and return a Response, raising on any failure.
function Rpc:response(body)
  return rest.parse(self:raw(body), self.key)
end

function Rpc:call(body)
  return self:response(body)
end

local function rpc_for(client, key)
  local entry = endpoints[key]
  return setmetatable({
    key = key,
    service = entry.service,
    method = entry.method,
    module = entry.module,
    client = client,
  }, Rpc)
end

local function namespace(client, path)
  return setmetatable({}, {
    __index = function(_, key)
      local child = path == "" and key or (path .. "." .. key)
      if endpoints[child] then
        return rpc_for(client, child)
      end
      if client:has_prefix(child) then
        return namespace(client, child)
      end
      return nil
    end,
  })
end

--- Create a client. `session` may be nil for unauthenticated calls.
function M.new(session, opts)
  local client = setmetatable({
    session = session,
    transport = transport.new(session, opts),
  }, Client)
  return client
end

--- Resolve a dotted key to its RPC object.
function Client:route(key)
  if not endpoints[key] then
    error(string.format("unknown endpoint %q", key), 2)
  end
  return rpc_for(self, key)
end

--- Call by dotted key (same as `client:route(key):response(body)`).
function Client:call(key, body)
  return rest.parse(self:route(key):raw(body), key)
end

function Client:try_call(key, body)
  return rest.try(self:route(key):raw(body), key)
end

--- True when at least one endpoint lives under this dotted prefix.
function Client:has_prefix(prefix)
  local prefixes = rawget(self, "_prefixes")
  if not prefixes then
    prefixes = {}
    for key in pairs(endpoints) do
      local start = 1
      while true do
        local dot = key:find(".", start, true)
        if not dot then
          break
        end
        prefixes[key:sub(1, dot - 1)] = true
        start = dot + 1
      end
    end
    rawset(self, "_prefixes", prefixes)
  end
  return prefixes[prefix] or false
end

function Client:adopt(session)
  self.session = session
  self.transport:set_session(session)
  return self
end

--- Run several calls and return one `Response` per spec.
---
--- A spec is `{ key = "base.api.entry.get", body = "\8\1" }` or
--- `{ route = "base.api.entry/get", body = … }`. Nothing raises per call:
--- a failed spec yields a Response whose `:error()` says why, so one bad call
--- does not drop the rest. Calls run one after another — LuaJIT has a single
--- thread per client, so this is not the parallel batch a threaded client can
--- offer.
function Client:batch(specs)
  local out = {}
  for index, spec in ipairs(specs) do
    local key = spec.key
    if not key and spec.route then
      key = spec.route:gsub("/", ".", 1)
    end
    if not key then
      error(string.format("batch entry %d has no key/route", index), 2)
    end
    out[index] = self:try_call(key, spec.body)
  end
  return out
end

--- Group the route table as `namespace -> sorted method names`. No network.
function M.namespaces()
  local out = {}
  for key in pairs(endpoints) do
    local prefix, name = key:match("^(.*)%.([^.]*)$")
    if prefix then
      local bucket = out[prefix]
      if not bucket then
        bucket = {}
        out[prefix] = bucket
      end
      bucket[#bucket + 1] = name
    end
  end
  for _, bucket in pairs(out) do
    table.sort(bucket)
  end
  return out
end

--- The routing tuple for a dotted key: service, method, module.
function M.endpoint(key)
  local entry = endpoints[key]
  if not entry then
    error(string.format("unknown endpoint %q", key), 2)
  end
  return entry.service, entry.method, entry.module
end

function Client:uid()
  return self.session and self.session.uid or ""
end

function Client:__tostring()
  return string.format("hagolua.client(uid=%s host=%s)", self:uid(), self.transport.host)
end

-- Instance lookup: a method, then a full route, then a namespace.
-- `rawget` keeps the metatable out of this path, so it cannot recurse.
Client.__index = function(self, key)
  local direct = rawget(Client, key)
  if direct ~= nil then
    return direct
  end
  if endpoints[key] then
    return rpc_for(self, key)
  end
  if self:has_prefix(key) then
    return namespace(self, key)
  end
  return nil
end

return M
