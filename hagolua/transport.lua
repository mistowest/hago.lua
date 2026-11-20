-- Dispatch transport: one POST per RPC, routing in headers.
--
-- The Rust core owns TLS and the connection pool; this module builds the
-- headers, encodes nothing (the caller passes raw protobuf) and normalises the
-- outcome into a plain table.

local core = require("hagolua.core")
local config = require("hagolua.config")
local protocol = require("hagolua.protocol")

local M = {}

local Transport = {}
Transport.__index = Transport

--- `session` may be nil for unauthenticated calls (userCheck, login helpers).
function M.new(session, opts)
  opts = opts or {}
  return setmetatable({
    session = session,
    device = (session and session.device) or opts.device or config.device(),
    host = opts.host or (session and session:host()) or config.DEFAULT_HOST,
    user_agent = opts.user_agent or config.DEFAULT_USER_AGENT,
    timeout_ms = math.floor((opts.timeout or 20) * 1000),
    extra_headers = opts.headers,
  }, Transport)
end

function Transport:headers(extra)
  local headers = self.device:header_map()
  headers["User-Agent"] = self.user_agent
  headers["Content-Type"] = protocol.PROTO_CONTENT_TYPE
  if self.session then
    headers[protocol.AUTH_HEADER] = self.session:header_token()
  end
  for name, value in pairs(self.extra_headers or {}) do
    headers[name] = value
  end
  for name, value in pairs(extra or {}) do
    headers[name] = value
  end
  return headers
end

--- Swap the credentials in place (the Rust client keeps its pool).
function Transport:set_session(session)
  self.session = session
  if session and session.device then
    self.device = session.device
  end
end

--- Fire one y-micro RPC.
--- `spec` = {service=, method=, module=, body=} — `body` is raw protobuf.
function Transport:rpc(spec)
  local method = spec.method or ""
  if spec.module and spec.module ~= "" then
    method = spec.module .. "." .. method
  end
  local headers = self:headers({
    [protocol.YMICRO_SERVICE_HEADER] = spec.service or "",
    [protocol.YMICRO_METHOD_HEADER] = method,
  })
  for name, value in pairs(spec.headers or {}) do
    headers[name] = value
  end

  local ok, reply = pcall(core.post, self.host .. config.DISPATCH_PATH, spec.body or "", headers, self.timeout_ms)
  if not ok then
    return { ok = false, code = "transport", message = tostring(reply) }
  end
  if reply.status ~= 200 then
    return {
      ok = false,
      code = "http",
      status = reply.status,
      message = string.format("HTTP %d", reply.status),
      headers = reply.headers,
      elapsed_ms = reply.elapsed_ms,
    }
  end
  return {
    ok = true,
    status = reply.status,
    body = reply.body,
    headers = reply.headers,
    elapsed_ms = reply.elapsed_ms,
  }
end

return M
