#!/usr/bin/env luajit
-- Test runner: no framework, no dependency.
--
--   luajit tests/run.lua            run every case file
--   luajit tests/run.lua proto      run the files whose name matches "proto"
--
-- Each file in tests/cases returns a table of `name -> function(t)`. The
-- functions receive a small assertion object; a failed assertion raises, so
-- every case is independent.

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. here .. "/?.lua;" .. package.path

local filter = arg[1]

local function list_cases()
  local cases = {}
  local is_windows = package.config:sub(1, 1) == "\\"
  local dir = here .. "/cases"
  local command
  if is_windows then
    command = 'dir /b "' .. dir:gsub("/", "\\") .. '"'
  else
    command = 'ls "' .. dir .. '" 2>/dev/null'
  end
  local pipe = io.popen(command)
  if not pipe then
    return cases
  end
  for line in pipe:lines() do
    line = line:gsub("\r$", "")
    if line:match("%.lua$") then
      cases[#cases + 1] = line:gsub("%.lua$", "")
    end
  end
  pipe:close()
  table.sort(cases)
  return cases
end

local function deep_equal(a, b, seen)
  if a == b then
    return true
  end
  if type(a) ~= "table" or type(b) ~= "table" then
    return false
  end
  seen = seen or {}
  if seen[a] == b then
    return true
  end
  seen[a] = b
  for key, value in pairs(a) do
    if not deep_equal(value, b[key], seen) then
      return false
    end
  end
  for key in pairs(b) do
    if a[key] == nil then
      return false
    end
  end
  return true
end

local function repr(value)
  if type(value) == "string" then
    return string.format("%q", value)
  end
  if type(value) == "table" then
    local parts = {}
    for key, item in pairs(value) do
      parts[#parts + 1] = tostring(key) .. "=" .. repr(item)
    end
    table.sort(parts)
    return "{" .. table.concat(parts, ",") .. "}"
  end
  return tostring(value)
end

--- Assertions handed to every case.
local function assertions_for(label)
  return {
    label = label,
    ok = function(condition, message)
      if not condition then
        error(message or "expected a truthy value", 2)
      end
    end,
    equal = function(actual, expected, message)
      if actual ~= expected then
        error(string.format("%s: want %s, got %s", message or "value",
          repr(expected), repr(actual)), 2)
      end
    end,
    same = function(actual, expected, message)
      if not deep_equal(actual, expected) then
        error(string.format("%s: want %s, got %s", message or "table",
          repr(expected), repr(actual)), 2)
      end
    end,
    fail = function(fn, pattern, message)
      local ok_call, err = pcall(fn)
      if ok_call then
        error((message or "call") .. ": expected a failure", 2)
      end
      -- table errors carry structured fields; `message` is the readable one
      local text = type(err) == "table" and tostring(err.message or repr(err)) or tostring(err)
      if pattern and not text:find(pattern, 1, true) then
        error(string.format("%s: error %q does not contain %q",
          message or "call", text, pattern), 2)
      end
      return err
    end,
  }
end

local passed, failed = 0, 0

--- Run one case table (`name -> fn`); returns the number of failures.
local function run_file(stem)
  local ok, case = pcall(require, "cases." .. stem)
  if not ok then
    io.write("FAIL ", stem, "\n     cannot load: ", tostring(case), "\n")
    return 1
  end

  local keys = {}
  for key in pairs(case) do
    keys[#keys + 1] = key
  end
  table.sort(keys)

  local failures = 0
  for _, key in ipairs(keys) do
    local label = stem .. "/" .. key
    local ran, err = pcall(case[key], assertions_for(label))
    if ran then
      passed = passed + 1
      io.write("ok   ", label, "\n")
    else
      failures = failures + 1
      io.write("FAIL ", label, "\n     ", tostring(err), "\n")
    end
  end
  return failures
end

for _, stem in ipairs(list_cases()) do
  if not filter or stem:find(filter, 1, true) then
    failed = failed + run_file(stem)
  end
end

io.write(string.format("\n%d ok, %d failed\n", passed, failed))
if failed > 0 then
  os.exit(1)
end
