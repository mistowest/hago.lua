-- The few places where Lua has to talk to the operating system instead of the
-- network: launching a browser and restricting a file to its owner.
--
-- Everything else in the client is portable Lua plus the Rust core. Keeping the
-- differences here means the session and OAuth code reads the same on every
-- platform.

local ffi = require("ffi")

ffi.cdef[[int chmod(const char *path, unsigned int mode);]]

local M = {}

M.is_windows = package.config:sub(1, 1) == "\\"
M.os_name = (jit and jit.os) or (M.is_windows and "Windows" or "Linux")

--- Open a URL in the default browser. Best effort on purpose: the caller also
--- prints the URL and the loopback redirect keeps waiting, so a machine with no
--- opener can still finish the flow by pasting the address elsewhere.
function M.open_url(url)
  local command
  if M.os_name == "Windows" then
    -- The empty title argument is required: `start` treats the first quoted
    -- argument as a window title, not as the target.
    command = string.format('start "" "%s"', url)
  elseif M.os_name == "OSX" then
    command = string.format("open '%s'", url)
  else
    command = string.format("xdg-open '%s' >/dev/null 2>&1 &", url)
  end
  os.execute(command)
end

--- Make a file readable only by its owner where the platform has POSIX modes.
--- Windows has no such bit: the file inherits the ACL of the profile directory,
--- which is what protects it there.
function M.restrict(path)
  if not M.is_windows then
    ffi.C.chmod(path, 384) -- 0600
  end
end

return M
