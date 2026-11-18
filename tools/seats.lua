-- List the mic seats of a room and try to take one.
--
-- A seat is identified by its number. `Channel.GetStatus` carries the whole
-- map: `uid` is who sits there and `status` is the bitmask the app reads --
-- bit 1 locks the seat, 2 marks it game-ready, 4/8 close the mic and 64
-- freezes it. So a free number with bit 1 is *blocked* by the owner, and a
-- free number without it is *open* for anyone.
--
--   --seat N   try exactly that number (blocked or open)
--   --auto     take the first open number
--
-- With neither, the tool lists the map and runs the two probes in order: a
-- blocked seat first (expecting a refusal), then an open one (expecting to
-- sit).
--
--   luajit tools/seats.lua --ref https://api.ihago.net/d/<ref>
--   luajit tools/seats.lua --ref <ref> --auto
--   luajit tools/seats.lua --ref <ref> --seat 4 --json

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")
local party = hago.party

local opts = { session = ".session.json", enter = true, test = true, keep = false }

local function usage()
  io.write([[
usage: luajit tools/seats.lua --ref TARGET [options]

  TARGET         invite link, short ref or canonical cid (passed to --ref)
  --session FILE session file (default .session.json)
  --seat N       try exactly that seat number
  --auto         take the first open seat
  --no-test      only list the map
  --keep         stay seated after a successful attempt
  --no-enter     do not enter the channel before sitting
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

  if name == "--ref" then
    opts.ref = value()
  elseif name == "--session" then
    opts.session = value()
  elseif name == "--seat" then
    opts.seat = tonumber(value())
  elseif name == "--auto" then
    opts.auto = true
    index = index + 1
  elseif name == "--no-test" then
    opts.test = false
    index = index + 1
  elseif name == "--keep" then
    opts.keep = true
    index = index + 1
  elseif name == "--no-enter" then
    opts.enter = false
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
    opts.ref = name
    index = index + 1
  end
end

if not opts.ref then
  io.stderr:write("--ref is required\n")
  usage()
  os.exit(2)
end
if opts.auto and opts.seat then
  io.stderr:write("use --seat or --auto, not both\n")
  os.exit(2)
end

local function show(value)
  if value == nil or value == "" then
    return "-"
  end
  return tostring(value)
end

local function join_numbers(list)
  if not list or #list == 0 then
    return "-"
  end
  local parts = {}
  for _, number in ipairs(list) do
    parts[#parts + 1] = tostring(number)
  end
  return table.concat(parts, ", ")
end

local function verify(client, cid, seat, uid)
  for _, row in ipairs(party.seat_rows(client, cid)) do
    if row.seat == seat then
      return (row.uid or 0) == uid
    end
  end
  return nil
end

local function run_test(client, cid, seat, expected_ok, uid)
  local attempt = party.take_seat(client, cid, seat)
  local outcome = {
    seat = seat,
    expected_ok = expected_ok,
    attempt = attempt,
    matched = attempt.ok == expected_ok,
  }
  if attempt.ok then
    outcome.seated = verify(client, cid, seat, uid)
    if opts.keep then
      outcome.stood = nil
    else
      local stood_ok, stood = pcall(party.stand, client, cid)
      outcome.stood = stood_ok and true or false
      if not stood_ok then
        outcome.stand_error = type(stood) == "table" and stood.message or tostring(stood)
      else
        outcome.cleared = verify(client, cid, seat, 0)
      end
    end
  end
  return outcome
end

local client = hago.client(hago.load_session(opts.session))

local resolved_ok, header = pcall(party.resolve, client, opts.ref)
if not resolved_ok then
  io.stderr:write("error: ", type(header) == "table" and header.message or tostring(header), "\n")
  os.exit(1)
end
local cid = header.cid
local uid = tonumber(client.session.uid)

local listed_ok, data = pcall(party.seats, client, cid)
if not listed_ok then
  io.stderr:write("error: ", type(data) == "table" and data.message or tostring(data), "\n")
  os.exit(1)
end

local result = {
  cid = cid,
  uid = uid,
  ref = (header.ccute_info or {}).vcid,
  seats = data,
  tests = {},
}

if opts.enter and opts.test then
  local entered_ok, entered = pcall(party.enter, client, cid)
  result.enter = entered_ok
  if not entered_ok then
    result.enter_error = type(entered) == "table" and entered.message or tostring(entered)
  end
end

if opts.test then
  if opts.seat then
    local known = {}
    for _, row in ipairs(data.seats) do
      known[row.seat] = row
    end
    local row = known[opts.seat]
    local open_seat = row ~= nil and not row.occupied and not row.locked
    result.tests[#result.tests + 1] = run_test(client, cid, opts.seat, open_seat, uid)
  elseif opts.auto then
    if #data.available == 0 then
      io.stderr:write("error: no open seat in this room\n")
      os.exit(2)
    end
    result.tests[#result.tests + 1] = run_test(client, cid, data.available[1], true, uid)
  else
    if #data.blocked > 0 then
      result.tests[#result.tests + 1] = run_test(client, cid, data.blocked[1], false, uid)
    end
    if #data.available > 0 then
      result.tests[#result.tests + 1] = run_test(client, cid, data.available[1], true, uid)
    end
  end
end

if opts.json then
  print(hago.core.json_encode(result))
else
  local lines = { string.format("ref      %s", show(result.ref)) }
  lines[#lines + 1] = string.format("cid      %s", show(data.cid))
  lines[#lines + 1] = string.format("total    %s", show(data.total))
  lines[#lines + 1] = string.format("livres   %s", join_numbers(data.available))
  lines[#lines + 1] = string.format("bloqueados %s", join_numbers(data.blocked))
  if #data.occupied > 0 then
    lines[#lines + 1] = string.format("ocupados %d", #data.occupied)
    for _, row in ipairs(data.occupied) do
      lines[#lines + 1] = string.format("  -      assento %s  %s  %s  vid %s",
        show(row.seat), show(row.uid), show(row.nickname), show(row.vid))
    end
  else
    lines[#lines + 1] = "ocupados -"
  end
  if result.enter ~= nil then
    lines[#lines + 1] = result.enter and "entrou   sim" or "entrou   não"
  end

  for _, outcome in ipairs(result.tests) do
    local attempt = outcome.attempt
    lines[#lines + 1] = ""
    lines[#lines + 1] = string.format("teste    assento %d (%s)",
      outcome.seat, outcome.expected_ok and "livre" or "bloqueado")
    if attempt.ok then
      lines[#lines + 1] = string.format("         ok: sentou no assento %s", show(attempt.seat))
      if outcome.seated ~= nil then
        lines[#lines + 1] = "         verificado: " ..
          (outcome.seated and "uid confere" or "uid NÃO confere")
      end
      if outcome.stood == true then
        lines[#lines + 1] = "         saiu do assento"
      elseif outcome.stood == false then
        lines[#lines + 1] = "         falha ao sair: " .. show(outcome.stand_error)
      elseif outcome.stood == nil then
        lines[#lines + 1] = "         continua sentado (--keep)"
      end
    else
      lines[#lines + 1] = string.format("         recusado: %s %s",
        show(attempt.code), show(attempt.error or "?"))
    end
    if not outcome.matched then
      lines[#lines + 1] = "         resultado INESPERADO"
    end
  end

  print(table.concat(lines, "\n"))
end

for _, outcome in ipairs(result.tests) do
  if not outcome.matched then
    os.exit(2)
  end
end
