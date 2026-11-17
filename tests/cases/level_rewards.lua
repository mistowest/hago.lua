-- The user-level JSON gateway: parsing, headers and the claim loop.

local hago = require("hagolua")

local STATUS = {
  result = { magic = 1214343023 },
  act = { id = "A_TEST" },
  list = {
    {
      status = 1,
      tasks = {
        {
          id = "TD_1",
          tid = "enter_audio_or_live_room",
          status = 2,
          current = 1,
          target = 1,
          show_field = { { key = "taskText", value = "Enter a room" } },
          reward = { { reward_type = 1000, reward_id = 2105111114, amount = 10 } },
          ext = '{"pid":"chat"}',
        },
        {
          id = "TD_2",
          tid = "in_chat_or_live_room_duration",
          status = 1,
          current = 3,
          target = 20,
          show_field = { { key = "taskText", value = "Stay 20 minutes" } },
          reward = {},
        },
      },
    },
  },
}

local function client(send)
  local session = hago.session({
    uid = "42",
    token = "a+b/c,d",
    device = hago.device({ device_id = string.rep("d", 32) }),
  })
  return hago.level_rewards.new(session, { send = send })
end

return {
  ["status reads the act, the tasks and the ready filter"] = function(t)
    local status = hago.level_rewards.parse_status(STATUS)
    t.equal(status.act_id, "A_TEST")
    t.equal(#status.tasks, 2)
    t.equal(#hago.level_rewards.ready(status), 1)
    t.equal(hago.level_rewards.ready(status)[1].id, "TD_1")
    t.equal(status.tasks[1].title, "Enter a room")
    t.equal(status.tasks[1].status, hago.level_rewards.READY)
    t.equal(status.tasks[1].ext.pid, "chat")
    t.equal(hago.level_rewards.reward_label(status.tasks[1].rewards[1]), "1000:2105111114x10")
    local counts = hago.level_rewards.counts(status)
    t.equal(counts.ready, 1)
    t.equal(counts.doing, 1)
  end,

  ["requests send uid as a number and use the H5 service"] = function(t)
    local calls = {}
    local c = client(function(method, payload)
      calls[#calls + 1] = { method = method, payload = payload }
      return STATUS
    end)
    local status = c:status()
    t.equal(status.act_id, "A_TEST")
    t.equal(#calls, 1)
    t.equal(calls[1].method, "GetStatus")
    t.equal(type(calls[1].payload.uid), "number")
    t.equal(calls[1].payload.uid, 42)
  end,

  ["the request uses the Android sapi envelope"] = function(t)
    local c = client(function()
      return STATUS
    end)
    local headers = c:headers("GetStatus")
    t.equal(headers["Cookie"], "uaasCookie=a%2Bb%2Fc%2Cd; hagouid=42")
    t.equal(headers["Content-Type"], "text/plain")
    t.equal(headers["X-Ymicro-Api-Service-Name"], nil)

    local params = c:params("GetStatus")
    t.equal(params["method"], "CTaskAPP.GetStatus")
    t.equal(params["sname"], "net.ihago.money.api.userlevel")
    t.equal(params["X-DeviceId"], string.rep("d", 32))

    local url = c:url("GetStatus")
    t.ok(url:find(c.host .. "/ymicro/sapi?", 1, true) == 1)
    t.ok(url:find("method=CTaskAPP.GetStatus", 1, true) ~= nil)
  end,

  ["claim posts the act id and one task id"] = function(t)
    local calls = {}
    local c = client(function(method, payload)
      calls[#calls + 1] = { method = method, payload = payload }
      return {
        suc_list = {
          {
            task_id = "TD_1",
            reward = { { reward_type = 1000, reward_id = 2105111114, amount = 10 } },
          },
        },
      }
    end)
    local rewards = c:claim("A_TEST", "TD_1")
    t.equal(calls[1].method, "Receive")
    t.equal(calls[1].payload.act_id, "A_TEST")
    t.equal(#calls[1].payload.task_id, 1)
    t.equal(calls[1].payload.task_id[1], "TD_1")
    t.equal(hago.level_rewards.rewards_label(rewards), "1000:2105111114x10")
  end,

  ["a reply without the task in suc_list is a skip"] = function(t)
    local c = client(function()
      return { result = {} }
    end)
    t.equal(c:claim("A_TEST", "TD_1"), nil)
  end,

  ["a non-zero errcode is a structured error"] = function(t)
    local c = client(function()
      return { result = { errcode = 1000, errmsg = "EC_PARAM_ERR" } }
    end)
    local err = t.fail(function()
      c:status()
    end, "EC_PARAM_ERR")
    t.equal(err.code, 1000)
    t.equal(err.method, "GetStatus")
  end,

  ["claim_ready keeps going after one failure"] = function(t)
    local calls = {}
    local c = client(function(method, payload)
      calls[#calls + 1] = payload
      if payload.task_id[1] == "TD_2" then
        error({ kind = "api", code = 1500, message = "RATELIMIT" }, 0)
      end
      return {
        suc_list = {
          { task_id = payload.task_id[1], reward = { { reward_type = 5, reward_id = 7, amount = 1 } } },
        },
      }
    end)
    local status = hago.level_rewards.parse_status({
      act = { id = "A_TEST" },
      list = {
        { tasks = {
          { id = "TD_1", tid = "a", status = 2 },
          { id = "TD_2", tid = "b", status = 2 },
          { id = "TD_3", tid = "c", status = 3 },
        } },
      },
    })
    local results = c:claim_ready(status, { delay = 0, retries = 0 })
    t.equal(#results, 2)
    t.equal(results[1].task.id, "TD_1")
    t.equal(results[1].rewards[1].id, 7)
    t.equal(results[2].task.id, "TD_2")
    t.equal(results[2].error.code, 1500)
    t.equal(calls[1].task_id[1], "TD_1")
    t.equal(calls[2].task_id[1], "TD_2")
  end,

  ["an empty claim that stays ready is an error"] = function(t)
    local c = client(function(method)
      if method == "Receive" then
        return { result = {} }
      end
      return STATUS
    end)
    local status = hago.level_rewards.parse_status(STATUS)
    local results = c:claim_ready(status, { delay = 0, retries = 1, backoff = 0 })
    t.equal(#results, 1)
    t.equal(results[1].task.id, "TD_1")
    t.ok(results[1].error ~= nil)
    t.ok(tostring(results[1].error.message):find("still ready", 1, true) ~= nil)
  end,

  ["an empty claim that flips to received is a skip"] = function(t)
    local c = client(function(method)
      if method == "Receive" then
        return { result = {} }
      end
      return { act = { id = "A_TEST" }, list = { { tasks = {
        { id = "TD_1", tid = "enter_audio_or_live_room", status = 3 },
      } } } }
    end)
    local status = hago.level_rewards.parse_status(STATUS)
    local results = c:claim_ready(status, { delay = 0, retries = 1, backoff = 0 })
    t.equal(#results, 1)
    t.equal(results[1].task.id, "TD_1")
    t.equal(results[1].error, nil)
    t.equal(results[1].rewards, nil)
  end,
}
