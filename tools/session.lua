#!/usr/bin/env luajit
-- Show the saved session, and optionally prove it still works.
--
--   luajit tools/session.lua                 # what the file says
--   luajit tools/session.lua --check         # live Entry.Get
--   luajit tools/session.lua --check --json
--
-- Exit codes: 0 ok, 1 the session failed, 2 bad usage.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = { session = ".session.json", check = false }

local index = 1
while index <= #arg do
  local name = arg[index]
  if name == "--check" then
    opts.check = true
    index = index + 1
  elseif name == "--json" then
    opts.json = true
    index = index + 1
  elseif name == "--session" then
    opts.session = arg[index + 1]
    if not opts.session then
      io.stderr:write("--session needs a value\n")
      os.exit(2)
    end
    index = index + 2
  elseif name == "--help" or name == "-h" then
    io.write([[
usage: luajit tools/session.lua [--session FILE] [--check] [--json]

  --session FILE  session file (default .session.json)
  --check         make one live call and report whether it worked
  --json          print as JSON
]])
    os.exit(0)
  else
    io.stderr:write("unknown option ", name, "\n")
    os.exit(2)
  end
end

local ok, session = pcall(hago.load_session, opts.session)
if not ok then
  io.stderr:write(tostring(session), "\n")
  os.exit(1)
end

local client = hago.client(session)
local report = {
  file = opts.session,
  uid = session.uid,
  nick = session.nickname or "",
  env = session.env,
  host = client.transport.host,
  device_id = session.device.device_id,
  token_prefix = session.token:sub(1, 12) .. "...",
  live = nil,
  status = nil,
  message = nil,
}

if opts.check then
  -- The dispatch host answers 408/5xx now and then; a read is safe to retry.
  local call = function()
    return client.base.api.entry.get:response("\8\1")
  end
  local done, reply = pcall(hago.util.retry, call, {
    attempts = 4,
    base_delay = 0.5,
    retry_if = function(err)
      return hago.rest.transient(err)
    end,
  })
  if done then
    report.live = true
    report.status = reply.status
  else
    report.live = false
    report.status = reply.kind == "http" and reply.status or nil
    report.message = tostring(reply.message or reply)
  end
end

if opts.json then
  print(hago.core.json_encode(report))
else
  print(string.format("file      %s", report.file))
  print(string.format("uid       %s", report.uid))
  if report.nick ~= "" then
    print(string.format("nick      %s", report.nick))
  end
  print(string.format("env       %s", report.env))
  print(string.format("host      %s", report.host))
  print(string.format("device_id %s", report.device_id))
  print(string.format("token     %s", report.token_prefix))
  if report.live == true then
    print(string.format("live      ok (HTTP %d)", report.status))
  elseif report.live == false then
    print(string.format("live      failed: %s", tostring(report.message)))
  end
end

if report.live == false then
  os.exit(1)
end
