#!/usr/bin/env luajit
-- The smallest useful call: read the entry info with a saved session.
--
--   luajit examples/hello.lua [.session.json]

package.path = "./?.lua;./?/init.lua;" .. package.path

local hago = require("hagolua")

local path = arg[1] or ".session.json"
local session = hago.load_session(path)
local client = hago.client(session)

print(string.format("uid %s  host %s", client:uid(), client.transport.host))

-- The dispatch host answers 408/5xx now and then; this call is a read, so a
-- retry is harmless.
local ran, reply = pcall(hago.util.retry, function()
  return client.base.api.entry.get:response("\8\1")
end, {
  attempts = 4,
  base_delay = 0.5,
  retry_if = hago.rest.transient,
})

if not ran then
  print(string.format("failed: %s", tostring(reply.message or reply)))
  os.exit(1)
end

if not reply:ok() then
  print(string.format("failed: code=%s message=%s", tostring(reply:code()), reply:message()))
  os.exit(1)
end

print(string.format("ok: %d bytes in %d ms", #reply.body, reply.elapsed_ms))
