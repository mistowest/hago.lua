-- Show a user and the party/room they are in, in one report.
--
-- The two reads this tool joins are already available on their own:
-- `Channel.GetCurrentRoomInfo` (who is where, see `current_room.lua`) and
-- `party.info` (the party card, see `party_info.lua`). Here they run together:
-- the user is resolved from a `uid` or a `vid`, their current room is read, and
-- that room is described with the same card `party_info.lua` prints — owner,
-- passcode, tags, parent party, rooms and the people online, including the
-- user's own role and mic seat.
--
-- The party is only described when the account is actually in a room. Nothing
-- is entered or changed; both calls are read-only.
--
--   luajit tools/user_party.lua 482579534
--   luajit tools/user_party.lua 17213942706 --json
--   luajit tools/user_party.lua 482579534 --no-users

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = { session = ".session.json", rooms = true, users = true, limit = 100 }

local function usage()
  io.write([[
usage: luajit tools/user_party.lua USER [options]

  USER           uid or vid to look up
  --session FILE  session file (default .session.json)
  --no-rooms     do not list the rooms of a party
  --no-users     do not list the online users
  --limit N      maximum online users (default 100)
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
  elseif name == "--limit" then
    opts.limit = tonumber(value())
  elseif name == "--no-rooms" then
    opts.rooms = false
    index = index + 1
  elseif name == "--no-users" then
    opts.users = false
    index = index + 1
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

local function show(value)
  if value == nil or value == "" then
    return "-"
  end
  return tostring(value)
end

--- The party card, the same block `party_info.lua` prints.
local function report(data)
  local lines = {
    string.format("cid      %s", show(data.cid)),
    string.format("ref      %s", show(data.vcid)),
    string.format("nome     %s", show(data.name)),
    string.format("tipo     %s (%s)", data.type or "?", show(data.channel_type)),
    string.format("dono     %s", show(data.creator)),
    string.format("owner    %s", show(data.owner)),
    string.format("dono vid %s%s", show(data.owner_vid),
      data.owner_nickname and ("  " .. tostring(data.owner_nickname)) or ""),
    string.format("online   %s", show(data.online)),
  }
  lines[#lines + 1] = data.locked and ("senha    " .. show(data.password)) or "senha    aberta"
  if data.is_private then
    lines[#lines + 1] = "privada  sim"
  end
  if data.official then
    lines[#lines + 1] = "oficial  sim"
  end
  for _, tag in ipairs(data.tags or {}) do
    lines[#lines + 1] = string.format("tag      %s  gid %s", show(tag.text), show(tag.gid))
  end
  if data.parent then
    lines[#lines + 1] = string.format("party    %s  %s  ref %s",
      show(data.parent.cid), show(data.parent.name), show(data.parent.vcid))
  end
  if data.rooms then
    lines[#lines + 1] = string.format("salas    %d", #data.rooms)
    for _, room in ipairs(data.rooms) do
      lines[#lines + 1] = string.format("  -      %s  %s  ref %s",
        show(room.cid), show(room.name), show(room.vcid))
    end
  end
  if data.users then
    lines[#lines + 1] = string.format("usuários %d", #data.users)
    for _, user in ipairs(data.users) do
      local marks = {}
      if user.owner then
        marks[#marks + 1] = "owner"
      end
      if user.role_name then
        marks[#marks + 1] = user.role_name
      end
      if user.seat then
        marks[#marks + 1] = "seat " .. tostring(user.seat)
      end
      lines[#lines + 1] = string.format("  -      %s  %s  vid %s  %s",
        show(user.uid), show(user.nickname), show(user.vid),
        #marks > 0 and table.concat(marks, " ") or "-")
    end
  end
  return lines
end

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

  local profile = hago.party.profile(client, uid)
  local out = {
    user = {
      input = number,
      read_as = how,
      uid = uid,
      vid = (profile.vid and profile.vid ~= 0 and profile.vid) or (how == "vid" and number or nil),
      nickname = profile.nickname,
    },
    room = {
      cid = room.cid or "",
      room_name = room.room_name or "",
      on_lines = room.on_lines or 0,
      owner = room.owner or 0,
      is_video = room.is_video and true or false,
    },
  }

  if out.room.cid ~= "" then
    local data = hago.party.info(client, out.room.cid, {
      rooms = opts.rooms,
      users = opts.users,
      limit = opts.limit,
    })
    out.party = data
    for _, row in ipairs(data.users or {}) do
      if tonumber(row.uid) == uid then
        out.position = {
          role = row.role,
          role_name = row.role_name,
          seat = row.seat,
          online = row.online,
          owner = row.owner,
        }
        break
      end
    end
  end
  return out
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

local user = result.user
print(string.format("usuário  %s  uid=%s  vid=%s",
  user.nickname and user.nickname ~= "" and user.nickname or "(sem perfil)",
  tostring(user.uid), user.vid and tostring(user.vid) or "-"))
if user.read_as == "vid" then
  print(string.format("  %d é um vid; o uid é %s", user.input, tostring(user.uid)))
end

local room = result.room
if room.cid == "" then
  print("sala     -")
  print("  não está em nenhuma sala")
  os.exit(0)
end
print(string.format("sala     %s%s  %s  online=%s",
  room.room_name ~= "" and room.room_name or "(sem nome)",
  room.is_video and " vídeo" or "", room.cid, tostring(room.on_lines)))
if result.position then
  local marks = {}
  if result.position.owner then
    marks[#marks + 1] = "owner"
  end
  if result.position.role_name then
    marks[#marks + 1] = result.position.role_name
  end
  if result.position.seat then
    marks[#marks + 1] = "assento " .. tostring(result.position.seat)
  end
  print(string.format("papel    %s", #marks > 0 and table.concat(marks, " ") or "-"))
end
print("")
for _, line in ipairs(report(result.party)) do
  print(line)
end
