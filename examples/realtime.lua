#!/usr/bin/env luajit
-- Listen to a party's realtime channel: join, print frames, leave.
--
--   luajit examples/realtime.lua <ref|link|cid> [seconds] [.session.json]

package.path = "./?.lua;./?/init.lua;" .. package.path

local hago = require("hagolua")

local ref = arg[1]
if not ref then
  io.stderr:write("usage: luajit examples/realtime.lua <ref|link|cid> [seconds] [.session.json]\n")
  os.exit(2)
end

local seconds = tonumber(arg[2]) or 20
local session = hago.load_session(arg[3] or ".session.json")
local client = hago.client(session)

local header
if hago.party.is_cid(ref) then
  header = hago.party.cinfo(client, ref)
else
  header = hago.party.resolve(client, ref)
end
local room = hago.model.room(header)

local rt = hago.realtime.connect(client)
rt:join(room.cid)

print(string.format("channel %s  %s", room.cid, room.name ~= "" and room.name or "-"))
print(string.format("listening for %ds", seconds))

local _, reason = rt:run(function(frame)
  local detail = ""
  if frame.toast then
    detail = " toast=" .. tostring(frame.toast.msg)
  elseif frame.heartbeat then
    detail = " next=" .. tostring(frame.heartbeat.next)
  end
  print(string.format("uri=%-2d %-14s %d bytes%s", frame.uri,
    tostring(frame.kind or "?"), #frame.body, detail))
end, { timeout_ms = 5000, interval_ms = 15000, duration_ms = seconds * 1000 })

rt:leave(room.cid)
rt:close()
print("stopped: " .. tostring(reason))
