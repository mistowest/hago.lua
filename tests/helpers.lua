-- Portable helpers shared by the test cases.
--
-- The suite runs on POSIX and on Windows. Two things cannot be assumed there:
-- a temporary directory that is writable (Lua's `os.tmpname` may point at a
-- drive root) and a POSIX mode bit.

local M = {}

M.is_windows = package.config:sub(1, 1) == "\\"
M.sep = M.is_windows and "\\" or "/"

--- A path in the platform's temp directory. Never create it: the caller opens.
function M.temp_path(suffix)
  local dir = os.getenv("TEMP") or os.getenv("TMPDIR") or "."
  local name = string.format(
    "hago-test-%d-%04d.%s",
    os.time(),
    math.random(0, 9999),
    suffix or "tmp"
  )
  return dir .. M.sep .. name
end

--- POSIX mode as an octal string ("600"), or nil when the platform has no
--- such bit (Windows). Callers only assert when the value is non-nil.
function M.mode_of(path)
  if M.is_windows then
    return nil
  end
  local pipe = io.popen("stat -c %a '" .. path .. "' 2>/dev/null")
  if not pipe then
    return nil
  end
  local mode = pipe:read("*l")
  pipe:close()
  return mode
end

return M
