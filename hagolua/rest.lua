-- Reply handling: protobuf in, typed results or typed errors out.
--
-- The transport is bytes-in / bytes-out. Every dispatch reply embeds
-- `common.Result` in field 1 (`errcode`, `errmsg`, `magic`, `details`); magic
-- must be 1214343023 or the body is not a y-micro reply at all.

local protocol = require("hagolua.protocol")

local M = {}

local Response = {}
Response.__index = Response

local function int(value, default)
  return tonumber(value) or default or 0
end

function Response:code()
  if self.failure then
    return -1
  end
  return int(self.result.errcode)
end

function Response:message()
  if self.failure then
    return self.failure.message
  end
  return tostring(self.result.errmsg or "")
end

function Response:magic()
  return int(self.result.magic)
end

function Response:ok()
  return not self.failure and self:code() == 0 and self:magic() == protocol.MAGIC
end

--- Localized details the server attaches to an error (`common.Detail`).
function Response:details()
  return self.result.details or {}
end

--- Why the request failed for reasons other than the server's answer.
--- `nil` when the transport and the HTTP layer were fine.
function Response:error()
  return self.failure
end

--- Decode the reply body against a message spec from `hagolua.protocol`.
function Response:decode(spec)
  if not self.body or #self.body == 0 then
    error(string.format("%s: reply carried no payload", self.route), 0)
  end
  return protocol.decode(spec, self.body)
end

local function hago_error(kind, message, extra)
  local err = { kind = kind, message = message }
  for key, value in pairs(extra or {}) do
    err[key] = value
  end
  return err
end

--- Build a Response, raising for transport/HTTP/business failures.
function M.parse(payload, route)
  if not payload.ok then
    local code = payload.code or "api"
    local message = payload.message or ""
    if code == "transport" then
      error(hago_error("transport", message, { elapsed_ms = payload.elapsed_ms }), 0)
    elseif code == "http" then
      error(hago_error("http", message, { status = payload.status }), 0)
    end
    error(hago_error("api", message or ("request failed (" .. code .. ")")), 0)
  end

  local body = payload.body or ""
  local result = protocol.result_of(body)
  if not result or next(result) == nil then
    error(hago_error("proto", route .. ": reply has no common.Result"), 0)
  end

  local response = setmetatable({
    status = int(payload.status, 200),
    body = body,
    result = result,
    headers = payload.headers or {},
    elapsed_ms = int(payload.elapsed_ms),
    route = route,
  }, Response)

  if response:magic() ~= protocol.MAGIC then
    error(hago_error("proto", string.format(
      "%s: bad reply magic %d (want %d)", route, response:magic(), protocol.MAGIC)), 0)
  end
  if response:code() ~= 0 then
    local service, method = route:match("^([^/]+)/(.+)$")
    error(hago_error("api", response:message(), {
      code = response:code(),
      service = service,
      method = method,
      raw = body,
    }), 0)
  end
  return response
end

--- Failures worth trying again: the request did not complete, or the server
--- was busy. Deliberately *not* applied automatically — a retried `SendMsg`
--- posts the message twice.
function M.transient(err)
  if type(err) ~= "table" then
    return false
  end
  if err.kind == "transport" then
    return true
  end
  if err.kind ~= "http" then
    return false
  end
  local status = tonumber(err.status) or 0
  return status == 408 or status == 429 or status >= 500
end

--- Never raises: transport/HTTP failures come back as `response:error()`,
--- and a body that is not a y-micro reply leaves `result` empty. Business
--- errors are visible through `code()` and `message()`.
function M.try(payload, route)
  local body = payload.body or ""
  local response = setmetatable({
    status = int(payload.status, 200),
    body = body,
    result = {},
    headers = payload.headers or {},
    elapsed_ms = int(payload.elapsed_ms),
    route = route,
  }, Response)

  if not payload.ok then
    response.failure = {
      kind = payload.code or "api",
      message = payload.message or "",
      status = payload.status,
    }
    return response
  end

  if #body > 0 then
    local ok, result = pcall(protocol.result_of, body)
    if ok and result then
      response.result = result
    end
  end
  return response
end

return M
