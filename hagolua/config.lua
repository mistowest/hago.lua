-- Session, device identity and host selection.
--
-- Hago signs in with a third-party identity; there is no password to store.
-- A session is a `uid` plus the `X-Auth-Token` the login returns, kept together
-- with the device identity that produced it (the token only works with the same
-- `X-DeviceId`).

local core = require("hagolua.core")
local platform = require("hagolua.platform")

local M = {}

M.DEFAULT_HOST = "https://api.ihago.net"
M.TEST_HOST = "https://api-test.ihago.net"
M.DISPATCH_PATH = "/ymicro/api"
M.REALTIME_PATH = "/ikxd_cproxy"
M.PACKAGE = "com.yy.hiyo"

M.ENV_HOSTS = { prod = M.DEFAULT_HOST, release = M.DEFAULT_HOST, test = M.TEST_HOST }

M.DEFAULT_APP_VER = "55602"
M.DEFAULT_APP_NAME = "hago"
M.DEFAULT_SDK_VER = "36"
M.DEFAULT_CHANNEL = "officialapk"
M.DEFAULT_USER_AGENT = "Mozilla/5.0 (Linux; Android 16; DesktopECHO Ika Android Build/BP2A.250705.008) "
  .. "AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/120.0 Mobile Safari/537.36"

function M.host_for_env(env)
  return M.ENV_HOSTS[(env or "prod"):lower()] or M.DEFAULT_HOST
end

-- -- percent encoding ------------------------------------------------------

local unreserved = {}
for byte = 0, 255 do
  local char = string.char(byte)
  unreserved[char] = char:match("^[A-Za-z0-9%-%._~]$") ~= nil
end

--- Percent-encode everything except the RFC 3986 unreserved set.
function M.percent_encode(value)
  return (tostring(value):gsub(".", function(char)
    if unreserved[char] then
      return char
    end
    return string.format("%%%02X", char:byte())
  end))
end

-- -- device profile --------------------------------------------------------

local Device = {}
Device.__index = Device

--- Identity injected into every request as headers.
function M.device(fields)
  local device = {
    brand = "DesktopECHO",
    model = "Ika Android",
    os_type = "android",
    os_ver = "16",
    apk_abi = "abi64",
    cpu_arch = "x86",
    net = "5",
    reg_country = "br",
    region = "BR",
    sim_iso = "",
    lang = "en_br",
    device_id = core.uuid4(),
    device_type = "DesktopECHO Ika Android",
    app_channel = M.DEFAULT_CHANNEL,
    sdk_ver = M.DEFAULT_SDK_VER,
    app_ver = M.DEFAULT_APP_VER,
    pcid = "1152921504630592196",
    uuid = core.uuid4(),
  }
  for key, value in pairs(fields or {}) do
    if device[key] ~= nil and value ~= nil then
      device[key] = value
    end
  end
  return setmetatable(device, Device)
end

function Device:header_map()
  return {
    ["X-App-Ver"] = self.app_ver,
    ["X-App-Name"] = M.DEFAULT_APP_NAME,
    ["X-App-Channel"] = self.app_channel,
    ["X-DeviceId"] = self.device_id,
    ["X-DeviceType"] = self.device_type,
    ["X-Client-Net"] = self.net,
    ["X-OsType"] = self.os_type,
    ["X-Os-Ver"] = self.os_ver,
    ["X-Lang"] = self.lang,
    ["X-Reg-Country"] = self.reg_country,
    ["X-Region"] = self.region,
    ["X-Sdk-Ver"] = self.sdk_ver,
    ["X-CpuArch"] = self.cpu_arch,
    ["X-Apk-Abi"] = self.apk_abi,
    ["X-Pcid"] = self.pcid,
  }
end

function Device:json()
  return core.json_encode({
    brand = self.brand,
    model = self.model,
    cpuAbis = self.apk_abi,
    osType = self.os_type,
    osVersion = self.os_ver,
    package = M.PACKAGE,
  })
end

-- -- session ---------------------------------------------------------------

local Session = {}
Session.__index = Session

function M.session(fields)
  fields = fields or {}
  local session = {
    uid = tostring(fields.uid or ""),
    token = tostring(fields.token or ""),
    env = fields.env or "prod",
    lang = fields.lang or "en_br",
    nickname = fields.nickname,
    avatar = fields.avatar,
    device = fields.device or M.device(),
  }
  return setmetatable(session, Session)
end

function Session:host()
  return M.host_for_env(self.env)
end

--- Token as it goes on the wire. The stored form is raw (`c_auth,s_t`).
---
--- A token that already carries percent escapes is used untouched: the login
--- RPC may hand back a header-ready value, and encoding it twice breaks auth.
function Session:header_token()
  if self.token:find("%", 1, true) then
    return self.token
  end
  return M.percent_encode(self.token)
end

function Session:cookie()
  return "X-Auth-Token=" .. self:header_token()
end

function Session:with_device(fields)
  local device = M.device(self.device)
  for key, value in pairs(fields or {}) do
    if device[key] ~= nil then
      device[key] = value
    end
  end
  self.device = device
  return self
end

--- Write the session (and the device identity it is bound to) as 0600.
---
--- The mode is POSIX; on Windows the file inherits the ACL of the user profile
--- directory, which is what protects it there.
function Session:save(path)
  path = path or ".session.json"
  local payload = {
    uid = self.uid,
    token = self.token,
    env = self.env,
    lang = self.lang,
    nickname = self.nickname,
    avatar = self.avatar,
    device_id = self.device.device_id,
    device_type = self.device.device_type,
    app_ver = self.device.app_ver,
    pcid = self.device.pcid,
    cpu_arch = self.device.cpu_arch,
    apk_abi = self.device.apk_abi,
    net = self.device.net,
    reg_country = self.device.reg_country,
    region = self.device.region,
  }
  local handle = assert(io.open(path, "w"))
  handle:write(core.json_encode(payload), "\n")
  handle:close()
  platform.restrict(path)
  return path
end

function M.load_session(path)
  path = path or ".session.json"
  local handle = io.open(path, "r")
  if not handle then
    error(string.format("cannot read %s", path), 0)
  end
  local raw = handle:read("*a")
  handle:close()
  local data = core.json_decode(raw)
  if not data.uid or data.uid == "" or not data.token or data.token == "" then
    error(string.format("%s is missing uid/token", path), 0)
  end
  return M.session({
    uid = data.uid,
    token = data.token,
    env = data.env,
    lang = data.lang,
    nickname = data.nickname,
    avatar = data.avatar,
    device = M.device({
      device_id = data.device_id,
      device_type = data.device_type,
      app_ver = data.app_ver,
      pcid = data.pcid,
      cpu_arch = data.cpu_arch,
      apk_abi = data.apk_abi,
      net = data.net,
      reg_country = data.reg_country,
      region = data.region,
    }),
  })
end

return M
