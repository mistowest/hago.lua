-- Send a text message to a party (channel).
--
--   luajit tools/send_msg.lua --to <ref|link|cid> --text "hello"
--   luajit tools/send_msg.lua --to https://.../d/abc123 --text "hi" --no-enter
--
-- The reference can be a canonical `cid`, a short invite ref, or a share link
-- (followed to read the id out of where it lands). The channel is entered
-- before sending unless --no-enter is given; entering is what makes a party the
-- account has not joined usable for sending.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = { session = ".session.json", enter = true, text = "" }

local function usage()
  io.write([[
usage: luajit tools/send_msg.lua --to REF --text TEXT [options]

  --to REF        canonical cid, invite ref or share link
  --text TEXT     message body
  --session FILE  session file (default .session.json)
  --no-enter      do not enter the channel before sending
  --nick NAME     nickname shown next to the message
  --json          print the result as JSON
]])
end

local index = 1
while index <= #arg do
  local name = arg[index]
  local function value()
    local next_value = arg[index + 1]
    if not next_value then
      io.stderr:write(name, " needs a value\n")
      os.exit(2)
    end
    index = index + 2
    return next_value
  end

  if name == "--to" then
    opts.to = value()
  elseif name == "--text" then
    opts.text = value()
  elseif name == "--session" then
    opts.session = value()
  elseif name == "--nick" then
    opts.nick = value()
  elseif name == "--no-enter" then
    opts.enter = false
    index = index + 1
  elseif name == "--json" then
    opts.json = true
    index = index + 1
  elseif name == "--help" or name == "-h" then
    usage()
    os.exit(0)
  else
    io.stderr:write("unknown option ", name, "\n")
    usage()
    os.exit(2)
  end
end

if not opts.to or opts.text == "" then
  io.stderr:write("--to and --text are required\n")
  usage()
  os.exit(2)
end

local session = hago.load_session(opts.session)
local client = hago.client(session)

local ran, result = pcall(function()
  local header = hago.party.open_party(client, opts.to, { enter = opts.enter })
  local room = hago.model.room(header)
  io.stderr:write(string.format("channel %s  %s\n", room.cid, room.name ~= "" and room.name or "-"))

  local message = hago.party.send(client, room.cid, opts.text, { nick = opts.nick })
  return { room = room, message = hago.model.message(message) }
end)

if not ran then
  local kind = type(result) == "table" and result.kind or "error"
  local message = type(result) == "table" and result.message or tostring(result)
  io.stderr:write(string.format("%s: %s\n", kind, message))
  os.exit(1)
end

local room, message = result.room, result.message
if opts.json then
  print(hago.core.json_encode({
    cid = room.cid,
    name = room.name,
    msgid = message and message.id or "",
    text = message and message.text or "",
    ts = message and message.ts or 0,
  }))
else
  print(string.format("sent to %s", room.cid))
  if message then
    print(string.format("  id   %s", message.id))
    print(string.format("  text %s", message.text))
  end
end
