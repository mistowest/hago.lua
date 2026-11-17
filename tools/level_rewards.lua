#!/usr/bin/env luajit
-- List and collect the tasks on the Hago user-level page.
--
-- The level page pays EXP for simple tasks (enter a room, stay a while, send
-- a message). It is a web app, so these calls use the JSON gateway with the
-- session cookies -- not the protobuf client:
--
--   CTaskAPP.GetStatus  {uid}
--   CTaskAPP.Receive    {act_id, task_id = { ... }}
--
-- The Android page posts to `/ymicro/sapi` (the `simpleMicro` envelope) and
-- keeps `uaasCookie`/`hagouid`; that is the route this tool uses.
--
-- Without arguments the tool is read-only. `--claim` collects every ready
-- task, spacing the calls. A task whose reply has no `suc_list` is not called
-- collected until a fresh read shows it at `received`; otherwise it is
-- retried. The per-level rewards and the medal preview are granted
-- automatically when the level goes up; there is no claim call for them.
--
--   luajit tools/level_rewards.lua
--   luajit tools/level_rewards.lua --claim
--   luajit tools/level_rewards.lua --claim --limit 3 --json
--
-- Exit codes: 0 ok, 1 the gateway failed, 2 bad usage.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local hago = require("hagolua")
local core = hago.core

local opts = {
  session = ".session.json",
  claim = false,
  delay = 1.0,
  retries = 2,
  backoff = 1.5,
  limit = nil,
  host = nil,
  timeout = 20,
  json = false,
}

local function usage()
  io.write([[
usage: luajit tools/level_rewards.lua [options]

  --session FILE  session file (default .session.json)
  --claim         collect every ready task (writes to the account)
  --limit N       claim at most N tasks
  --delay SEC     pause between claims (default 1.0)
  --retries N     retries when the server did not grant a task (default 2)
  --backoff SEC   pause before each retry (default 1.5)
  --host URL      gateway base URL (default: the session host)
  --timeout SEC   HTTP timeout (default 20)
  --json          print JSON
  --help          this text
]])
end

local index = 1
while index <= #arg do
  local name = arg[index]
  if name == "--claim" then
    opts.claim = true
    index = index + 1
  elseif name == "--json" then
    opts.json = true
    index = index + 1
  elseif name == "--session" or name == "--host" then
    local value = arg[index + 1]
    if not value then
      io.stderr:write(name, " needs a value\n")
      os.exit(2)
    end
    opts[name:sub(3)] = value
    index = index + 2
  elseif name == "--limit" or name == "--delay" or name == "--timeout"
    or name == "--retries" or name == "--backoff" then
    local value = tonumber(arg[index + 1])
    if not value then
      io.stderr:write(name, " needs a number\n")
      os.exit(2)
    end
    opts[name:sub(3)] = value
    index = index + 2
  elseif name == "--help" or name == "-h" then
    usage()
    os.exit(0)
  else
    io.stderr:write("unknown option ", name, "\n")
    os.exit(2)
  end
end

local function reason(err)
  if type(err) == "table" then
    local code = err.code and (" " .. tostring(err.code)) or ""
    return tostring(err.message or err.kind or err) .. code
  end
  return tostring(err)
end

local function describe(status)
  local counts = hago.level_rewards.counts(status)
  return string.format("%d task(s): %d ready, %d doing, %d received",
    #status.tasks, counts.ready, counts.doing, counts.received)
end

local ok_session, session = pcall(hago.load_session, opts.session)
if not ok_session then
  io.stderr:write(tostring(session), "\n")
  os.exit(1)
end

local client = hago.level_rewards.new(session, {
  host = opts.host,
  timeout = opts.timeout,
})

local ok_status, status = pcall(client.status, client)
if not ok_status then
  io.stderr:write("error: ", reason(status), "\n")
  os.exit(1)
end

local claimed = {}
local failures = 0
local before = nil
local after = nil

if opts.claim and #hago.level_rewards.ready(status) > 0 then
  before = describe(status)
  local results = client:claim_ready(status, {
    delay = opts.delay,
    limit = opts.limit,
    retries = opts.retries,
    backoff = opts.backoff,
  })
  for _, result in ipairs(results) do
    if result.error then
      failures = failures + 1
      claimed[#claimed + 1] = {
        task = result.task.id,
        tid = result.task.tid,
        title = result.task.title,
        ok = false,
        error = reason(result.error),
      }
    elseif result.rewards == nil then
      claimed[#claimed + 1] = {
        task = result.task.id,
        tid = result.task.tid,
        title = result.task.title,
        ok = true,
        skipped = true,
      }
    else
      claimed[#claimed + 1] = {
        task = result.task.id,
        tid = result.task.tid,
        title = result.task.title,
        ok = true,
        rewards = hago.level_rewards.rewards_label(result.rewards),
      }
    end
  end
  local ok_after, next_status = pcall(client.status, client)
  if ok_after then
    status = next_status
    after = describe(status)
  else
    io.stderr:write("warning: could not re-read the task list: ", reason(next_status), "\n")
  end
end

if opts.json then
  local ready = {}
  for _, task in ipairs(hago.level_rewards.ready(status)) do
    ready[#ready + 1] = {
      task = task.id,
      tid = task.tid,
      title = task.title,
      progress = task.current .. "/" .. task.target,
      rewards = hago.level_rewards.rewards_label(task.rewards),
    }
  end
  local payload = {
    account = session.uid,
    act = status.act_id,
    summary = hago.level_rewards.counts(status),
  }
  if #ready > 0 then
    payload.ready = ready
  end
  if #claimed > 0 then
    payload.claimed = claimed
  end
  io.write(core.json_encode(payload), "\n")
else
  io.write(before or describe(status), "\n")
  if not opts.claim then
    for _, task in ipairs(hago.level_rewards.ready(status)) do
      local rewards = hago.level_rewards.rewards_label(task.rewards)
      if rewards == "" then
        rewards = "-"
      end
      io.write(string.format("  [ ] %s  (%s)  %s\n",
        task.title ~= "" and task.title or task.tid, task.tid, rewards))
    end
    if #hago.level_rewards.ready(status) > 0 then
      io.write("use --claim to collect them\n")
    end
  else
    if #claimed == 0 then
      io.write("nothing to collect\n")
    end
    for _, item in ipairs(claimed) do
      local title = item.title ~= "" and item.title or item.tid
      if not item.ok then
        io.write(string.format("  fail %s  %s\n", title, item.error))
      elseif item.skipped then
        io.write(string.format("  skip %s  (already collected)\n", title))
      else
        io.write(string.format("  ok   %s  %s\n", title,
          item.rewards ~= "" and item.rewards or "-"))
      end
    end
    if after then
      io.write(after, "\n")
    end
  end
end

os.exit(failures > 0 and 1 or 0)
