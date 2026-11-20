-- Send a big emoji (dice, coin, slot machine) or spin the party roulette.
--
--   luajit tools/send_emoji.lua --to <ref|link|cid> --emoji touzi
--   luajit tools/send_emoji.lua --to <ref> --emoji yingbi --emoji touzi
--   luajit tools/send_emoji.lua --to <ref> --roulette
--   luajit tools/send_emoji.lua --catalog
--
-- `BigEmoji.Send` takes the emoji id and puts the room in the `hago-room-id`
-- header; the server draws the value and returns it in
-- `bcinfo.random_vals[].rand_val` (`result_N.png`). There is no field to
-- choose the value — the dice face and the coin side are not ours to pick.
--
-- The sender's app ignores its own realtime broadcast (`FacePresenter` checks
-- `from_uid`), so a plain `Send` shows nothing on the account that sent it.
-- By default the tool also posts an `IST_RAND_EMOJI` (3000) chat section; that
-- is what makes the emoji show in the chat, even to the same account. The
-- server re-draws that section's value before delivering it, so the value in
-- the chat is not the `Send` draw (the `SendMsg` reply just echoes the
-- request). `--no-chat` keeps the raw `Send` only.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")

local SERVICE = "room.api.bigemoji."
local ROOM_HEADER = "hago-room-id"

local opts = { session = ".session.json", enter = true, chat = true, emoji = {} }

local function usage()
  io.write([[
usage: luajit tools/send_emoji.lua --to REF --emoji ID [options]

  --to REF              canonical cid, invite ref or share link
  --emoji ID            emoji to send (repeatable): touzi, yingbi, laohuji
  --roulette [N]        spin the roulette (template, default 1)
  --roulette-config [N] show the roulette config (template, default 0)
  --catalog             list tabs and emojis with the draw bounds
  --no-chat             send the BigEmoji RPC only, without the chat message
  --no-enter            do not enter the channel before sending
  --session FILE        session file (default .session.json)
  --json                print the result as JSON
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
  -- An optional numeric argument: consume it only when the next word is a number.
  local function optional_number(fallback)
    local next_value = arg[index + 1]
    if next_value and next_value:match("^%d+$") then
      index = index + 2
      return tonumber(next_value)
    end
    index = index + 1
    return fallback
  end

  if name == "--to" then
    opts.to = value()
  elseif name == "--emoji" then
    opts.emoji[#opts.emoji + 1] = value()
  elseif name == "--roulette" then
    opts.roulette = optional_number(1)
  elseif name == "--roulette-config" then
    opts.roulette_config = optional_number(0)
  elseif name == "--catalog" then
    opts.catalog = true
    index = index + 1
  elseif name == "--session" then
    opts.session = value()
  elseif name == "--no-chat" then
    opts.chat = false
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
  else
    io.stderr:write("unknown option ", name, "\n")
    usage()
    os.exit(2)
  end
end

local wants_room = #opts.emoji > 0 or opts.roulette ~= nil
if not (opts.catalog or opts.roulette_config ~= nil or wants_room) then
  io.stderr:write("pass --catalog, --emoji, --roulette or --roulette-config\n")
  usage()
  os.exit(2)
end
if wants_room and not opts.to then
  io.stderr:write("--to is required to send emoji or spin the roulette\n")
  usage()
  os.exit(2)
end

local protocol = hago.protocol
local session = hago.load_session(opts.session)
local client = hago.client(session)

--- Fire one bigemoji RPC and return the raw reply body.
local function call(method, body, cid)
  local headers = {}
  if cid then
    headers[ROOM_HEADER] = cid
  end
  local payload = client:route(SERVICE .. method):raw(body or "", headers)
  if not payload.ok then
    error({ kind = "transport", message = payload.message or payload.code or "call failed" }, 0)
  end
  return payload.body or ""
end

local function send(cid, emoji_id)
  local body = protocol.encode(protocol.BIGEMOJI_SEND_REQ, {
    id = emoji_id,
    extra = { { key = "1", value = hago.core.uuid4() } },
  })
  return protocol.decode(protocol.BIGEMOJI_SEND_RES, call("send", body, cid))
end

local function catalog()
  return protocol.decode(protocol.BIGEMOJI_GET_TAB_LIST_RES, call("get_tab_list"))
end

--- Emoji id -> its catalog draw bounds (`key`, `lowerbound`, `upperbound`).
local function catalog_bounds(reply)
  local bounds = {}
  for _, tab in ipairs(reply.tabs or {}) do
    for _, emoji in ipairs(tab.emojis or {}) do
      local list = {}
      for _, rv in ipairs(emoji.random_vals or {}) do
        list[#list + 1] = {
          key = rv.key,
          lowerbound = rv.lowerbound or 0,
          upperbound = rv.upperbound or 0,
        }
      end
      bounds[emoji.id] = list
    end
  end
  return bounds
end

--- `result_4.png` -> the int `4` the chat section stores.
local function draw_value(raw)
  local digits = tostring(raw or ""):match("(%d+)")
  return digits and tonumber(digits) or nil
end

--- Post the drawn emoji as an `IST_RAND_EMOJI` chat message.
local function chat_message(cid, emoji_id, reply, bounds)
  local results = {}
  for _, rv in ipairs((reply.bcinfo or {}).random_vals or {}) do
    local value = draw_value(rv.rand_val)
    if not value then
      error(string.format("non-numeric rand_val %q", tostring(rv.rand_val)), 0)
    end
    results[#results + 1] = hago.core.json_encode({ key = rv.key, rand_val = value })
  end
  local content = hago.core.json_encode({ faceId = emoji_id, randoms = bounds or {} })
  local extention = hago.core.json_encode({ result = results })
  local section = protocol.encode(protocol.IMMSG_SECTION, {
    type = protocol.IM_SEC_RAND_EMOJI,
    content = content,
    extention = extention,
  })
  local body = protocol.encode(protocol.CHANNEL_SEND_MSG_REQ, {
    to_cid = cid,
    cseq = hago.util.rand_seq(13),
    sections = { section },
  })
  local message = client:route("channel.srv.mgr.send_msg"):response(body)
  return message:decode(protocol.CHANNEL_SEND_MSG_RES).msg or {}
end

local function roulette_config(template)
  local body = protocol.encode(protocol.BIGEMOJI_GET_ROULETTE_CONFIG_REQ, { template = template })
  return protocol.decode(protocol.BIGEMOJI_GET_ROULETTE_CONFIG_RES, call("get_roulette_config", body))
end

local function spin(cid, template)
  local body = protocol.encode(protocol.BIGEMOJI_SEND_ROULETTE_REQ, { template = template })
  return protocol.decode(protocol.BIGEMOJI_SEND_ROULETTE_RES, call("send_roulette", body, cid))
end

local function describe_send(emoji_id, reply)
  if (reply.code or 0) ~= 0 then
    return string.format("%s: error code=%d message=%q", emoji_id, reply.code, tostring(reply.message or ""))
  end
  local bcinfo = reply.bcinfo or {}
  local draws = {}
  for _, rv in ipairs(bcinfo.random_vals or {}) do
    draws[#draws + 1] = string.format("%s=%s", tostring(rv.key), tostring(rv.rand_val))
  end
  local where = bcinfo.cid
  if not where or where == "" then
    where = "(no room)"
  end
  return string.format("%s: %s -> %s", emoji_id, #draws > 0 and table.concat(draws, ", ") or "no draw", where)
end

local function show_catalog(reply)
  local tabs = reply.tabs or {}
  print(string.format("tabs=%d version=%q", #tabs, tostring(reply.version or "")))
  for _, tab in ipairs(tabs) do
    local emojis = tab.emojis or {}
    print(string.format("\ntab %s type=%s theme=%s emojis=%d",
      tostring(tab.tab_id), tostring(tab.tab_type), tostring(tab.theme_id), #emojis))
    for _, emoji in ipairs(emojis) do
      local parts = {}
      for _, rv in ipairs(emoji.random_vals or {}) do
        parts[#parts + 1] = string.format("%s[%s..%s]",
          tostring(rv.key), tostring(rv.lowerbound or 0), tostring(rv.upperbound or 0))
      end
      local flag = emoji.available and "" or " (unavailable)"
      print(string.format("  %s  %s%s  %s",
        tostring(emoji.id), tostring(emoji.name), flag, table.concat(parts, " ")))
    end
  end
end

local function show_roulette_config(reply)
  local err = reply.err or {}
  if (err.code or 0) ~= 0 then
    print(string.format("roulette config: error %d: %s", err.code, tostring(err.tips or "")))
    return 1
  end
  local config = reply.config or {}
  local items = config.items or {}
  print(string.format("template=%s items=%d", tostring(config.template), #items))
  for _, item in ipairs(items) do
    local kind = protocol.BIGEMOJI_ROULETTE_TYPE[item.type or 0] or tostring(item.type)
    print(string.format("  %-8s num=%s %s", tostring(kind), tostring(item.num or ""), tostring(item.url or "")))
  end
  return 0
end

local function show_spin(template, reply, cid)
  local err = reply.err or {}
  if (err.code or 0) ~= 0 then
    print(string.format("roulette template=%d: error %d: %s", template, err.code, tostring(err.tips or "")))
    return 1
  end
  local items = (reply.config or {}).items or {}
  print(string.format("roulette template=%d index=%s items=%d text=%q -> %s",
    template, tostring(reply.index), #items, tostring(reply.text or ""), cid))
  return 0
end

local ran, result = pcall(function()
  if opts.catalog then
    show_catalog(catalog())
    return 0
  end
  if opts.roulette_config ~= nil then
    return show_roulette_config(roulette_config(opts.roulette_config))
  end

  local header = hago.party.open_party(client, opts.to, { enter = opts.enter })
  local room = hago.model.room(header)
  local cid = room.cid
  io.stderr:write(string.format("channel %s  %s\n", cid, room.name ~= "" and room.name or "-"))

  local status = 0
  local report = { cid = cid, sent = {}, spins = {} }

  local bounds = {}
  if opts.chat and #opts.emoji > 0 then
    local ok, reply = pcall(catalog)
    if ok then
      bounds = catalog_bounds(reply)
    else
      io.stderr:write("catalog unavailable; the chat message goes without bounds\n")
    end
  end

  for _, emoji_id in ipairs(opts.emoji) do
    local reply = send(cid, emoji_id)
    if not opts.json then
      print(describe_send(emoji_id, reply))
    end
    local row = { id = emoji_id, bcinfo = reply.bcinfo }
    if opts.chat then
      local ok, message = pcall(chat_message, cid, emoji_id, reply, bounds[emoji_id])
      if ok then
        if not opts.json then
          print(string.format("  chat msgid=%s (the server draws the chat value again)",
            tostring(message.msgid or "?")))
        end
        row.msgid = message.msgid
      else
        status = 1
        print("  chat failed: " .. tostring(type(message) == "table" and message.message or message))
      end
    end
    report.sent[#report.sent + 1] = row
  end

  if opts.roulette ~= nil then
    local reply = spin(cid, opts.roulette)
    if not opts.json then
      status = show_spin(opts.roulette, reply, cid)
    end
    report.spins[1] = reply
  end

  if opts.json then
    print(hago.core.json_encode(report))
  end
  return status
end)

if not ran then
  local kind = type(result) == "table" and result.kind or "error"
  local message = type(result) == "table" and result.message or tostring(result)
  io.stderr:write(string.format("%s: %s\n", kind, message))
  os.exit(1)
end

os.exit(result or 0)
