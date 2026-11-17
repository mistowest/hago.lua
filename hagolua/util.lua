-- Small helpers: sequence ids, percent decoding, pacing and retry.

local core = require("hagolua.core")

local M = {}

-- LuaJIT 2.1 built from source has neither `table.pack` nor `table.unpack`
-- unless it was compiled with `LUAJIT_ENABLE_LUA52COMPAT`; a distro package
-- may have that flag, a Windows build from `msvcbuild.bat` does not. Use the
-- 5.1 names, which every LuaJIT has.
local unpack = table.unpack or unpack

local function pack(...)
  return { n = select("#", ...), ... }
end

-- The alphabet the IM layer uses for client-side sequence ids (32 symbols, so
-- a random byte maps onto it without bias).
local ALPHABET = "0123456789abcdefghijklmnopqrstuv"

do
  local seed = core.rand_bytes(4)
  math.randomseed((seed:byte(1) * 16777216 + seed:byte(2) * 65536
    + seed:byte(3) * 256 + seed:byte(4)) % 2 ^ 31)
end

--- A message sequence id shaped like the app's own (`cseq`).
function M.rand_seq(length)
  length = math.floor(length or 13)
  local raw = core.rand_bytes(length)
  local out = {}
  for index = 1, length do
    local pick = raw:byte(index) % #ALPHABET + 1
    out[index] = ALPHABET:sub(pick, pick)
  end
  return table.concat(out)
end

--- Percent-decode (used when reading query strings out of invite links).
function M.percent_decode(text)
  return (tostring(text):gsub("%%(%x%x)", function(pair)
    return string.char(tonumber(pair, 16))
  end))
end

--- Split a list into groups of at most `size`.
function M.chunks(list, size)
  size = math.max(1, math.floor(size or 1))
  local out = {}
  for index = 1, #list, size do
    local chunk = {}
    for offset = 0, size - 1 do
      local item = list[index + offset]
      if item == nil then
        break
      end
      chunk[#chunk + 1] = item
    end
    out[#out + 1] = chunk
  end
  return out
end

function M.now_ms()
  return core.now_ms()
end

function M.sleep_ms(ms)
  core.sleep_ms(math.floor(ms))
end

--- Retry `fn` with exponential backoff and jitter.
---
--- `opts.attempts` (default 3), `opts.base_delay`/`opts.max_delay` in seconds,
--- `opts.retry_if(error)` to stop early on errors that will not change.
--- Returns what `fn` returned; re-raises the last error when it gives up.
function M.retry(fn, opts)
  opts = opts or {}
  local attempts = math.max(1, math.floor(opts.attempts or 3))
  local base = opts.base_delay or 0.4
  local ceiling = opts.max_delay or 8
  local retry_if = opts.retry_if or function()
    return true
  end

  local last
  for attempt = 1, attempts do
    local results = pack(pcall(fn))
    if results[1] then
      return unpack(results, 2, results.n)
    end
    last = results[2]
    if attempt == attempts or not retry_if(last) then
      break
    end
    local delay = math.min(ceiling, base * 2 ^ (attempt - 1))
    M.sleep_ms(delay * (0.6 + math.random() * 0.8) * 1000)
  end
  error(last, 0)
end

-- -- pacing ----------------------------------------------------------------

local Bucket = {}
Bucket.__index = Bucket

--- Token bucket: `rate` calls per second, `burst` back-to-back calls.
--- `bucket:acquire()` blocks until a token is free.
function M.bucket(rate, burst)
  assert(rate and rate > 0, "rate must be positive")
  local capacity = math.max(1, math.floor(burst or 1))
  return setmetatable({
    rate = rate,
    burst = capacity,
    tokens = capacity,
    stamp = core.now_ms(),
  }, Bucket)
end

function Bucket:acquire(tokens)
  tokens = tokens or 1
  while true do
    local now = core.now_ms()
    local elapsed = (now - self.stamp) / 1000
    self.tokens = math.min(self.burst, self.tokens + elapsed * self.rate)
    self.stamp = now
    if self.tokens >= tokens then
      self.tokens = self.tokens - tokens
      return self
    end
    M.sleep_ms((tokens - self.tokens) / self.rate * 1000)
  end
end

function Bucket:__call(tokens)
  return self:acquire(tokens)
end

return M
