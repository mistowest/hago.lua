-- Describe a party from a canonical `cid` or from its short ref.
--
-- The same party has two spellings: the canonical `cid`
-- (`C_..._V2_BR_0_BR`) and the short `vcid`/ref that invite links carry
-- (`abc123456`). Either one is accepted, and the report always shows both.
--
-- With `--no-users` the people list is skipped; by default the tool reads the
-- online uids, their profiles and their role in the channel.
--
--   luajit tools/party_info.lua C_..._V2_BR_0_BR
--   luajit tools/party_info.lua abc123456 --json

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local opts = { session = ".session.json", rooms = true, users = true, limit = 100 }

local function usage()
  io.write([[
usage: luajit tools/party_info.lua TARGET [options]

  TARGET         canonical cid, invite ref or share link
  --session FILE session file (default .session.json)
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
  elseif name:sub(1, 1) == "-" then
    io.stderr:write("unknown option ", name, "\n")
    usage()
    os.exit(2)
  else
    opts.target = name
    index = index + 1
  end
end

if not opts.target then
  io.stderr:write("TARGET is required\n")
  usage()
  os.exit(2)
end

local function show(value)
  if value == nil or value == "" then
    return "-"
  end
  return tostring(value)
end

local client = hago.client(hago.load_session(opts.session))
local ran, data = pcall(hago.party.info, client, opts.target, {
  rooms = opts.rooms,
  users = opts.users,
  limit = opts.limit,
})

if not ran then
  local kind = type(data) == "table" and data.kind or "error"
  local message = type(data) == "table" and data.message or tostring(data)
  io.stderr:write(string.format("%s: %s\n", kind, message))
  os.exit(1)
end

if opts.json then
  print(hago.core.json_encode(data))
  os.exit(0)
end

print(string.format("cid      %s", show(data.cid)))
print(string.format("ref      %s", show(data.vcid)))
print(string.format("nome     %s", show(data.name)))
print(string.format("tipo     %s (%s)", data.type or "?", show(data.channel_type)))
print(string.format("dono     %s", show(data.creator)))
print(string.format("owner    %s", show(data.owner)))
print(string.format("dono vid %s%s", show(data.owner_vid),
  data.owner_nickname and ("  " .. tostring(data.owner_nickname)) or ""))
print(string.format("online   %s", show(data.online)))
if data.locked then
  print(string.format("senha    %s", show(data.password)))
else
  print("senha    aberta")
end
if data.is_private then
  print("privada  sim")
end
if data.official then
  print("oficial  sim")
end

for _, tag in ipairs(data.tags or {}) do
  print(string.format("tag      %s  gid %s", show(tag.text), show(tag.gid)))
end

if data.parent then
  print(string.format("party    %s  %s  ref %s",
    show(data.parent.cid), show(data.parent.name), show(data.parent.vcid)))
end

if data.rooms then
  print(string.format("salas    %d", #data.rooms))
  for _, room in ipairs(data.rooms) do
    print(string.format("  -      %s  %s  ref %s",
      show(room.cid), show(room.name), show(room.vcid)))
  end
end

if data.users then
  print(string.format("usuários %d", #data.users))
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
    local label = #marks > 0 and table.concat(marks, " ") or "-"
    print(string.format("  -      %s  %s  vid %s  %s",
      show(user.uid), show(user.nickname), show(user.vid), label))
  end
end
