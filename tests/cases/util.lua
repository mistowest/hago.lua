-- Helpers: sequence ids, pacing, retry, and the typed views.

local hago = require("hagolua")
local model = hago.model
local protocol = hago.protocol
local util = hago.util

return {
  ["sequence ids look like the app's"] = function(t)
    local seq = util.rand_seq(13)
    t.equal(#seq, 13)
    t.equal(seq:find("[^0-9a-v]"), nil, seq)
  end,

  ["sequence ids are unique enough"] = function(t)
    local seen, collisions = {}, 0
    for _ = 1, 50 do
      local seq = util.rand_seq(13)
      if seen[seq] then
        collisions = collisions + 1
      end
      seen[seq] = true
    end
    t.equal(collisions, 0)
  end,

  ["percent_decode undoes escapes"] = function(t)
    t.equal(util.percent_decode("a%20b"), "a b")
    t.equal(util.percent_decode("%C3%A9"), "\195\169")
    t.equal(util.percent_decode("plain"), "plain")
  end,

  ["chunks split without losing items"] = function(t)
    t.same(util.chunks({ 1, 2, 3, 4, 5 }, 2), { { 1, 2 }, { 3, 4 }, { 5 } })
    t.same(util.chunks({}, 3), {})
    t.same(util.chunks({ 1 }, 10), { { 1 } })
  end,

  ["retry returns the first success"] = function(t)
    local calls = 0
    local value = util.retry(function()
      calls = calls + 1
      if calls < 3 then
        error("flaky")
      end
      return "done", calls
    end, { attempts = 5, base_delay = 0.001 })
    t.equal(value, "done")
    t.equal(calls, 3)
  end,

  ["retry keeps the winner's extra returns"] = function(t)
    local function winner()
      return "a", nil, "c"
    end
    local count = select("#", util.retry(winner, { base_delay = 0.001 }))
    local first, second, third = util.retry(winner, { base_delay = 0.001 })
    t.equal(count, 3)
    t.equal(first, "a")
    t.equal(second, nil)
    t.equal(third, "c")
  end,

  ["retry gives up on a non-retryable error"] = function(t)
    local calls = 0
    t.fail(function()
      util.retry(function()
        calls = calls + 1
        error("permanent")
      end, {
        attempts = 5,
        base_delay = 0.001,
        retry_if = function(err)
          return tostring(err):find("permanent", 1, true) == nil
        end,
      })
    end, "permanent")
    t.equal(calls, 1)
  end,

  ["retry re-raises the last error"] = function(t)
    local calls = 0
    t.fail(function()
      util.retry(function()
        calls = calls + 1
        error("always")
      end, { attempts = 2, base_delay = 0.001 })
    end, "always")
    t.equal(calls, 2)
  end,

  ["the bucket hands out its burst immediately"] = function(t)
    local bucket = util.bucket(1000, 2)
    t.equal(bucket:acquire(), bucket)
    t.equal(bucket:acquire(), bucket)
    bucket:acquire(1) -- refilled; the call is what matters
    t.ok(true)
  end,

  ["the bucket rejects a bad rate"] = function(t)
    t.fail(function()
      util.bucket(0, 1)
    end, "rate")
  end,

  ["room views keep the raw channel"] = function(t)
    local raw = { cid = "C_1_V2_br_2_br", name = "party", channel_type = 7,
      ccute_info = { vcid = "abc123" }, creator = 42 }
    local room = model.room(raw)
    t.equal(room.cid, "C_1_V2_br_2_br")
    t.equal(room.name, "party")
    t.equal(room.channel_type, 7)
    t.equal(room.vcid, "abc123")
    t.equal(room.creator, "42")
    t.equal(room.raw, raw)
    t.equal(model.room(nil), nil)
    t.equal(model.room({}), nil)
  end,

  ["message views join the text sections"] = function(t)
    local raw = {
      msgid = "m-1",
      ts = 1758000000000,
      role = 2,
      sections = {
        { type = protocol.IM_SEC_TYPE.text, content = "hello " },
        { type = protocol.IM_SEC_TYPE.image, content = "http://x/y.png" },
        { type = protocol.IM_SEC_TYPE.text, content = "world" },
      },
    }
    local message = model.message(raw)
    t.equal(message.id, "m-1")
    t.equal(message.ts, 1758000000000)
    t.equal(message.text, "hello world")
    t.equal(#message.sections, 3)
    t.equal(model.message(nil), nil)
  end,

  ["paging envelopes know where the page ended"] = function(t)
    local page = model.paging({ items = { { cid = "a" }, { cid = "b" } }, offset = 20, has_more = true })
    t.equal(page.count, 2)
    t.equal(page.offset, 20)
    t.equal(page.has_more, true)
    t.equal(page.items[1].cid, "a")

    local alias = model.paging({ list = { 1 } })
    t.equal(alias.count, 1)

    local named = model.paging({ sessions = { 1, 2 }, items = { 9 } }, "sessions")
    t.equal(named.count, 2)

    local missing = model.paging({ list = { 1 } }, "sessions")
    t.equal(missing.count, 0)

    t.same(model.paging(nil), { items = {}, count = 0, offset = 0, has_more = false, raw = {} })
  end,

  ["user views accept the profile spellings"] = function(t)
    local user = model.user({ id = "9", name = "someone", head_url = "http://a/b.png", sex = 1 })
    t.equal(user.uid, "9")
    t.equal(user.nickname, "someone")
    t.equal(user.avatar, "http://a/b.png")
    t.equal(user.gender, 1)
    t.equal(model.user(nil), nil)
  end,

  ["user lists skip empty entries"] = function(t)
    local users = model.users({ { id = "1", name = "a" }, false, { id = "2" } })
    t.equal(#users, 2)
    t.equal(users[1].nickname, "a")
    t.equal(users[2].uid, "2")
    t.equal(#model.users(nil), 0)
  end,
}
