-- Session files: what gets written, what comes back, and how it is protected.

local hago = require("hagolua")
local config = hago.config
local helpers = require("helpers")

local function temp_path()
  return helpers.temp_path("session")
end

return {
  ["a saved session loads back"] = function(t)
    local device = hago.device({ device_id = "device-1", app_ver = "55602", pcid = "99" })
    local session = hago.session({
      uid = "42", token = "c_auth,s_t", env = "prod", nickname = "n", device = device,
    })
    local path = temp_path()
    session:save(path)

    local loaded = hago.load_session(path)
    os.remove(path)

    t.equal(loaded.uid, "42")
    t.equal(loaded.token, "c_auth,s_t")
    t.equal(loaded.nickname, "n")
    t.equal(loaded.env, "prod")
    t.equal(loaded.device.device_id, "device-1")
    t.equal(loaded.device.app_ver, "55602")
    t.equal(loaded.device.pcid, "99")
  end,

  ["the token is stored raw and sent encoded"] = function(t)
    local session = hago.session({ uid = "1", token = "a+b/c,d" })
    local path = temp_path()
    session:save(path)
    local loaded = hago.load_session(path)
    os.remove(path)
    t.equal(loaded.token, "a+b/c,d")
    t.equal(loaded:header_token(), "a%2Bb%2Fc%2Cd")
  end,

  ["an already-encoded token is not encoded twice"] = function(t)
    local session = hago.session({ uid = "1", token = "a%2Bb%2Fc%2Cd" })
    t.equal(session:header_token(), "a%2Bb%2Fc%2Cd")
    t.equal(session:cookie(), "X-Auth-Token=a%2Bb%2Fc%2Cd")
  end,

  ["the file is private"] = function(t)
    local path = temp_path()
    hago.session({ uid = "1", token = "t" }):save(path)
    local mode = helpers.mode_of(path)
    os.remove(path)
    -- Windows has no POSIX mode; the file inherits the profile ACL there.
    if mode then
      t.equal(mode, "600")
    end
  end,

  ["a missing file fails clearly"] = function(t)
    t.fail(function()
      hago.load_session(temp_path())
    end, "cannot read")
  end,

  ["an incomplete file fails clearly"] = function(t)
    local path = temp_path()
    local handle = assert(io.open(path, "w"))
    handle:write('{"uid":"1"}')
    handle:close()
    t.fail(function()
      hago.load_session(path)
    end, "missing uid/token")
    os.remove(path)
  end,

  ["a session without a device gets a fresh identity"] = function(t)
    local session = hago.session({ uid = "1", token = "t" })
    t.ok(session.device ~= nil)
    t.equal(#session.device.device_id, 32)
    t.ok(hago.device().device_id ~= hago.device().device_id)
  end,

  ["device fields can be pinned"] = function(t)
    local device = hago.device({ device_id = "x", lang = "pt_br", bogus = "ignored" })
    t.equal(device.device_id, "x")
    t.equal(device.lang, "pt_br")
    t.equal(device.bogus, nil)
  end,

  ["hosts follow the environment"] = function(t)
    t.equal(config.host_for_env("prod"), "https://api.ihago.net")
    t.equal(config.host_for_env("test"), "https://api-test.ihago.net")
    t.equal(config.host_for_env(nil), "https://api.ihago.net")
    t.equal(config.host_for_env("nonsense"), "https://api.ihago.net")
  end,

  ["percent_encode keeps only the unreserved set"] = function(t)
    t.equal(config.percent_encode("aZ0-._~"), "aZ0-._~")
    t.equal(config.percent_encode(" "), "%20")
    t.equal(config.percent_encode("é"), "%C3%A9")
    t.equal(config.percent_encode("\0"), "%00")
  end,

  ["device headers are complete"] = function(t)
    local headers = hago.device({ device_id = "d" }):header_map()
    for _, name in ipairs({
      "X-App-Ver", "X-App-Name", "X-App-Channel", "X-DeviceId", "X-DeviceType",
      "X-Client-Net", "X-OsType", "X-Os-Ver", "X-Lang", "X-Reg-Country",
      "X-Region", "X-Sdk-Ver", "X-CpuArch", "X-Apk-Abi", "X-Pcid",
    }) do
      t.ok(headers[name] ~= nil, name)
    end
  end,

  ["device_json is the payload the transport expects"] = function(t)
    local decoded = hago.core.json_decode(hago.device({ device_id = "d" }):json())
    t.equal(decoded.package, config.PACKAGE)
    t.equal(decoded.osType, "android")
    t.equal(decoded.brand, "DesktopECHO")
  end,
}
