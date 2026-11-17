#!/usr/bin/env luajit
-- Watch the realtime channel: connect, join a party, print every frame.
--
--   luajit tools/realtime.lua --cid C_123_V2_BR_0_BR --seconds 30
--   luajit tools/realtime.lua --cid https://.../d/abc123456 --seconds 60
--
-- Exit codes: 0 ok, 1 the channel failed, 2 bad usage.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = {
  session = ".session.json",
  seconds = 30,
  heartbeat = 15000,
  join = true,
  json = false,
}

local function usage()
  io.write([[
usage: luajit tools/realtime.lua --cid <ref|cid> [options]

  --cid VALUE       party cid, invite ref or link (required)
  --seconds N       how long to listen (default 30)
  --heartbeat MS    heartbeat interval (default 15000, 0 disables)
  --no-join         do not send JoinRoomReq
  --session FILE    session file (default .session.json)
  --json           one JSON object per frame
]])
end

local index = 1
while index <= #arg do
  local name = arg[index]
  if name == "--cid" then
    opts.cid = arg[index + 1]
    index = index + 2
  elseif name == "--seconds" then
    opts.seconds = tonumber(arg[index + 1]) or opts.seconds
    index = index + 2
  elseif name == "--heartbeat" then
    opts.heartbeat = tonumber(arg[index + 1]) or opts.heartbeat
    index = index + 2
  elseif name == "--session" then
    opts.session = arg[index + 1]
    index = index + 2
  elseif name == "--no-join" then
    opts.join = false
    index = index + 1
  elseif name == "--json" then
    opts.json = true
    index = index + 1
  elseif name == "--help" or name == "-h" then
    usage()
    os.exit(0)
  else
    io.stderr:write("unknown option ", name, "\n")
    os.exit(2)
  end
end

if not opts.cid or opts.cid == "" then
  usage()
  os.exit(2)
end

local ok, session = pcall(hago.load_session, opts.session)
if not ok then
  io.stderr:write(tostring(session), "\n")
  os.exit(1)
end

local client = hago.client(session)
local cid = opts.cid
if not hago.party.is_cid(cid) then
  local okr, header = pcall(hago.party.resolve, client, opts.cid)
  if not okr then
    io.stderr:write("cannot resolve ", opts.cid, ": ", tostring(header.message or header), "\n")
    os.exit(1)
  end
  cid = header.cid
end

local started = hago.util.now_ms()
local function elapsed_s()
  return math.floor((hago.util.now_ms() - started) / 1000)
end

local ok_connect, rt = pcall(hago.realtime.connect, client, { timeout_ms = 15000 })
if not ok_connect then
  io.stderr:write("realtime: ", tostring(rt.message or rt), "\n")
  os.exit(1)
end

if not opts.json then
  io.write(string.format("cid %s\nurl %s\n", cid, rt.url))
  io.write(string.format("listening %ds, heartbeat %dms\n", opts.seconds, opts.heartbeat))
end

if opts.join then
  rt:join(cid)
end

local function describe(frame)
  local header = frame.header or {}
  if opts.json then
    local fields = {
      command = "frame",
      at = elapsed_s(),
      uri = frame.uri,
      kind = frame.kind,
      len = #frame.body,
      code = header.code,
      seqid = header.seqid,
    }
    if frame.toast then
      fields.toast = frame.toast.msg
      fields.logout = frame.toast.logout and true or nil
    end
    if frame.heartbeat then
      fields.next = frame.heartbeat.next
    end
    io.write(hago.core.json_encode(fields), "\n")
    return
  end
  local parts = {
    string.format("+%3ds uri=%-2d %-14s %4d bytes", elapsed_s(), frame.uri,
      tostring(frame.kind or "?"), #frame.body),
  }
  if header.code then
    parts[#parts + 1] = "code=" .. tostring(header.code)
  end
  if header.seqid then
    parts[#parts + 1] = "seqid=" .. tostring(header.seqid)
  end
  if frame.toast then
    parts[#parts + 1] = "toast=" .. tostring(frame.toast.msg)
  end
  if frame.heartbeat then
    parts[#parts + 1] = "next=" .. tostring(frame.heartbeat.next)
  end
  io.write(table.concat(parts, " "), "\n")
end

local deadline = opts.seconds
local _, reason = rt:run(function(frame)
  describe(frame)
end, {
  timeout_ms = 1000,
  interval_ms = opts.heartbeat,
  duration_ms = deadline * 1000,
})

if opts.join then
  -- Leaving before the close keeps the server's room list tidy.
  rt:leave(cid)
end
rt:close()

if not opts.json then
  io.write("stopped: ", tostring(reason), "\n")
end
