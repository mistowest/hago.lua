-- Show the party/room a user is in right now.
--
--   luajit tools/current_room.lua 17213942706
--   luajit tools/current_room.lua 482579534 --json
--
-- `Channel.GetCurrentRoomInfo` takes a `uid` and answers with the `cid`, the
-- room name, the owner and how many people are there. A uid that is not in a
-- channel answers the result only (no `cid`) -- that is how "not in a room" is
-- told apart from an error.
--
-- The argument may be either the long `uid` or the short `vid` the app shows
-- on profiles and share links. The tool asks with the number as a uid first;
-- when that finds no room, it resolves the number as a `vid` and asks again.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = { session = ".session.json" }

local function usage()
  io.write([[
usage: luajit tools/current_room.lua USER [options]

  USER           uid or vid to look up
  --session FILE  session file (default .session.json)
  --json         print the result as JSON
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

  if name == "--session" then
    opts.session = value()
  elseif name == "--json" then
    opts.json = true
    index = index + 1
  elseif name == "--help" or name == "-h" then
    usage()
    os.exit(0)
  elseif name:sub(1, 2) == "--" then
    io.stderr:write("unknown option ", name, "\n")
    usage()
    os.exit(2)
  else
    if opts.user then
      io.stderr:write("pass a single uid or vid\n")
      os.exit(2)
    end
    opts.user = name
    index = index + 1
  end
end

if not opts.user then
  io.stderr:write("pass a uid or vid\n")
  usage()
  os.exit(2)
end

local digits = tostring(opts.user):gsub("%D", "")
if digits == "" then
  io.stderr:write("pass a numeric uid or vid\n")
  os.exit(2)
end
local number = tonumber(digits)

local session = hago.load_session(opts.session)
local client = hago.client(session)

local ran, result = pcall(function()
  local room = hago.party.current_room(client, number)
  local uid = number
  local how = "uid"
  if not room.cid or room.cid == "" then
    local resolved = hago.party.uid_from_vid(client, number)
    if resolved and resolved ~= number then
      room = hago.party.current_room(client, resolved)
      uid = resolved
      how = "vid"
    end
  end

  local info = hago.party.profile(client, uid)
  return {
    input = number,
    read_as = how,
    uid = uid,
    vid = (info.vid and info.vid ~= 0 and info.vid) or (how == "vid" and number or nil),
    nickname = info.nickname,
    cid = room.cid or "",
    room_name = room.room_name or "",
    on_lines = room.on_lines or 0,
    owner = room.owner or 0,
    is_video = room.is_video and true or false,
  }
end)

if not ran then
  local kind = type(result) == "table" and result.kind or "error"
  local message = type(result) == "table" and result.message or tostring(result)
  io.stderr:write(string.format("%s: %s\n", kind, message))
  os.exit(1)
end

if opts.json then
  print(hago.core.json_encode(result))
  os.exit(0)
end

print(string.format("%s  uid=%s  vid=%s",
  result.nickname and result.nickname ~= "" and result.nickname or "(no profile)",
  tostring(result.uid), result.vid and tostring(result.vid) or "-"))
if result.read_as == "vid" then
  print(string.format("  %d is a vid; uid is %s", result.input, tostring(result.uid)))
end
if result.cid == "" then
  print("  not in a room")
  os.exit(0)
end
print(string.format("  room %s%s  %s  online=%s",
  result.room_name ~= "" and result.room_name or "(unnamed)",
  result.is_video and " video" or "", result.cid, tostring(result.on_lines)))
if result.owner ~= 0 then
  print(string.format("  owner uid=%s", tostring(result.owner)))
end
