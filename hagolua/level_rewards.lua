-- The user-level page's task rewards, over the web JSON gateway.
--
-- The level page (`/a/user-level/`) is a web app: it posts JSON to
-- `/ymicro/api` and authenticates with the cookies the app injects into its
-- WebView (`uaasCookie` and `hagouid`), not with `X-Auth-Token`. The two calls
-- that matter are `CTaskAPP.GetStatus` (`{uid}` -> act + tasks) and
-- `CTaskAPP.Receive` (`{act_id, task_id = {id}}` -> `suc_list`). Both live
-- under `net.ihago.money.api.userlevel`.
--
-- The per-level rewards and the medal preview on the same page are granted
-- when the level goes up; there is no claim call for them. The draw/lottery
-- tab spends tickets and is deliberately not part of this module.

local config = require("hagolua.config")
local core = require("hagolua.core")

local M = {}

M.SERVICE = "net.ihago.money.api.userlevel"
M.MODULE = "CTaskAPP"
M.ORIGIN = "https://www.ihago.net"

M.NONE, M.DOING, M.READY, M.RECEIVED = 0, 1, 2, 3

local STATUS_NAMES = { [0] = "none", [1] = "doing", [2] = "ready", [3] = "received" }

local Client = {}
Client.__index = Client

--- New gateway client. `opts.send(method, payload)` replaces HTTP in tests.
function M.new(session, opts)
  opts = opts or {}
  return setmetatable({
    session = session,
    host = (opts.host or session:host()):gsub("/+$", ""),
    timeout_ms = math.floor((opts.timeout or 20) * 1000),
    send = opts.send,
  }, Client)
end

function Client:url()
  return self.host .. config.DISPATCH_PATH
end

function Client:headers(method)
  local seq = core.now_ms()
  local headers = self.session.device:header_map()
  headers["Content-Type"] = "application/json"
  headers["Cookie"] = "uaasCookie=" .. self.session:header_token()
    .. "; hagouid=" .. self.session.uid
  headers["X-Ymicro-Api-Service-Name"] = M.SERVICE
  headers["X-Ymicro-Api-Method-Name"] = M.MODULE .. "." .. method
  headers["hago-seq-id"] = tostring(seq)
  headers["X-Request-Id"] = "hago-level-" .. seq
  headers["Origin"] = M.ORIGIN
  return headers
end

local function check(method, body)
  if type(body) ~= "table" then
    error("level rewards: reply is not an object", 0)
  end
  local result = body.result or {}
  local code = tonumber(result.errcode) or 0
  if code ~= 0 then
    error({
      kind = "api",
      code = code,
      message = tostring(result.errmsg or ""),
      method = method,
    }, 0)
  end
  return body
end

function Client:request(method, payload)
  if self.send then
    return check(method, self.send(method, payload))
  end
  local reply = core.post(self:url(), core.json_encode(payload), self:headers(method), self.timeout_ms)
  if reply.status ~= 200 then
    error(string.format("HTTP %d: %s", reply.status, (reply.body or ""):sub(1, 200)), 0)
  end
  local ok, body = pcall(core.json_decode, reply.body or "")
  if not ok then
    error("level rewards: reply is not JSON: " .. tostring(body):sub(1, 160), 0)
  end
  return check(method, body)
end

local function uid_number(session)
  local uid = tonumber(session.uid)
  if not uid then
    error("session uid is not numeric: " .. tostring(session.uid), 0)
  end
  return uid
end

local function task_title(raw)
  for _, item in ipairs(raw.show_field or {}) do
    if item.key == "taskText" then
      return tostring(item.value or "")
    end
  end
  return ""
end

local function number(value)
  return tonumber(value) or 0
end

local function parse_reward(raw)
  return {
    type = number(raw.reward_type),
    id = number(raw.reward_id),
    amount = number(raw.amount),
    classify = number(raw.reward_classify),
    price = number(raw.reward_price),
  }
end

--- Turn a `GetStatus` body into `{act_id, tasks}`.
function M.parse_status(body)
  local act = body.act or {}
  local tasks = {}
  for _, group in ipairs(body.list or {}) do
    for _, raw in ipairs(group.tasks or {}) do
      local ext = {}
      local ok, decoded = pcall(core.json_decode, raw.ext or "{}")
      if ok and type(decoded) == "table" then
        ext = decoded
      end
      local rewards = {}
      for _, item in ipairs(raw.reward or {}) do
        rewards[#rewards + 1] = parse_reward(item)
      end
      tasks[#tasks + 1] = {
        id = tostring(raw.id or ""),
        tid = tostring(raw.tid or ""),
        status = number(raw.status),
        title = task_title(raw),
        current = number(raw.current),
        target = number(raw.target),
        rewards = rewards,
        ext = ext,
      }
    end
  end
  return { act_id = tostring(act.id or ""), tasks = tasks }
end

function M.ready(status)
  local ready = {}
  for _, task in ipairs(status.tasks) do
    if task.status == M.READY then
      ready[#ready + 1] = task
    end
  end
  return ready
end

function M.counts(status)
  local counts = { none = 0, doing = 0, ready = 0, received = 0 }
  for _, task in ipairs(status.tasks) do
    local name = STATUS_NAMES[task.status] or tostring(task.status)
    counts[name] = (counts[name] or 0) + 1
  end
  return counts
end

function M.reward_label(reward)
  local label = string.format("%d:%d", reward.type, reward.id)
  if reward.amount ~= 0 then
    label = label .. "x" .. tostring(reward.amount)
  end
  return label
end

function M.rewards_label(rewards)
  local parts = {}
  for _, reward in ipairs(rewards or {}) do
    parts[#parts + 1] = M.reward_label(reward)
  end
  return table.concat(parts, " + ")
end

function Client:status()
  local body = self:request("GetStatus", { uid = uid_number(self.session) })
  return M.parse_status(body)
end

--- Collect one task. `nil` means the server did not list it in `suc_list`
--- (already granted, or not grantable).
function Client:claim(act_id, task_id)
  local body = self:request("Receive", { act_id = act_id, task_id = { task_id } })
  for _, item in ipairs(body.suc_list or {}) do
    if tostring(item.task_id or "") == task_id then
      local rewards = {}
      for _, reward in ipairs(item.reward or {}) do
        rewards[#rewards + 1] = parse_reward(reward)
      end
      return rewards
    end
  end
  return nil
end

--- Claim every ready task. One failure is recorded and the loop goes on.
function Client:claim_ready(status, opts)
  opts = opts or {}
  local delay = opts.delay or 0.4
  local limit = opts.limit
  local ready = M.ready(status)
  local done = {}
  for index, task in ipairs(ready) do
    if limit and index > limit then
      break
    end
    if index > 1 and delay > 0 then
      core.sleep_ms(math.floor(delay * 1000))
    end
    local ok, result = pcall(self.claim, self, status.act_id, task.id)
    if ok then
      done[#done + 1] = { task = task, rewards = result }
    else
      done[#done + 1] = { task = task, error = result }
    end
  end
  return done
end

return M
