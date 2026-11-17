-- The user-level page's task rewards, over the web JSON gateway.
--
-- The level page (`/a/user-level/`) is a web app: it posts JSON to
-- `/ymicro/sapi` and authenticates with the cookies the app injects into its
-- WebView (`uaasCookie` and `hagouid`), not with `X-Auth-Token`. On Android the
-- page's `simpleMicro` middleware moves the `X-*` headers to the query string
-- and sends `Content-Type: text/plain`; that is the envelope used here. The two
-- calls that matter are `CTaskAPP.GetStatus` (`{uid}` -> act + tasks) and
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
M.WEB_PATH = "/ymicro/sapi"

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

--- The `simpleMicro` query: service, method and the device headers.
function Client:params(method)
  local seq = core.now_ms()
  local params = self.session.device:header_map()
  params["method"] = M.MODULE .. "." .. method
  params["sname"] = M.SERVICE
  params["hago-seq-id"] = tostring(seq)
  params["X-Request-Id"] = "hago-level-" .. seq
  return params
end

function Client:url(method)
  local parts = {}
  for name, value in pairs(self:params(method)) do
    parts[#parts + 1] = config.percent_encode(name) .. "=" .. config.percent_encode(value)
  end
  table.sort(parts)
  return self.host .. M.WEB_PATH .. "?" .. table.concat(parts, "&")
end

function Client:headers(method)
  return {
    ["Content-Type"] = "text/plain",
    ["Accept"] = "application/json, text/plain, */*",
    ["Cookie"] = "uaasCookie=" .. self.session:header_token()
      .. "; hagouid=" .. self.session.uid,
    ["Origin"] = M.ORIGIN,
    ["Referer"] = M.ORIGIN .. "/a/user-level/index.html",
  }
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
  local reply = core.post(self:url(method), core.json_encode(payload), self:headers(method), self.timeout_ms)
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

function M.find(status, task_id)
  for _, task in ipairs(status.tasks) do
    if task.id == task_id then
      return task
    end
  end
end

function M.status_name(status)
  return STATUS_NAMES[status] or tostring(status)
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

--- Collect one task. `nil` means the server did not list it in `suc_list`;
--- that is not proof it was granted, so the caller re-reads the list.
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

--- One task, retried until it is granted or a fresh read proves it received.
--- Returns `rewards` on a grant, `nil` for a verified skip, or an error.
function Client:_claim_one(act_id, task, retries, backoff)
  local last
  for attempt = 0, retries do
    if attempt > 0 then
      core.sleep_ms(math.floor(backoff * attempt * 1000))
    end
    local ok, rewards = pcall(self.claim, self, act_id, task.id)
    if not ok then
      last = rewards
    elseif rewards ~= nil then
      return rewards
    else
      local ok_status, fresh = pcall(self.status, self)
      if not ok_status then
        return nil, fresh
      end
      local current = M.find(fresh, task.id)
      if current == nil or current.status == M.RECEIVED then
        return nil
      end
      last = {
        kind = "api",
        message = "not granted: " .. (task.tid ~= "" and task.tid or task.id)
          .. " is still " .. M.status_name(current.status),
      }
    end
  end
  return nil, last
end

--- Claim every ready task. An empty `suc_list` is verified against a fresh
--- read: only a task at `received` counts as already collected. One that is
--- still ready is retried, and one failure does not discard the rest.
function Client:claim_ready(status, opts)
  opts = opts or {}
  local delay = opts.delay or 1.0
  local limit = opts.limit
  local retries = opts.retries or 2
  local backoff = opts.backoff or 1.5
  local ready = M.ready(status)
  local done = {}
  for index, task in ipairs(ready) do
    if limit and index > limit then
      break
    end
    if index > 1 and delay > 0 then
      core.sleep_ms(math.floor(delay * 1000))
    end
    local rewards, err = self:_claim_one(status.act_id, task, retries, backoff)
    if err then
      done[#done + 1] = { task = task, error = err }
    else
      done[#done + 1] = { task = task, rewards = rewards }
    end
  end
  return done
end

return M
