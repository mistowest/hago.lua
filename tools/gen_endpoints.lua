#!/usr/bin/env luajit
-- Regenerate hagolua/endpoints.lua from a decompiled Hago APK.
--
-- Hago's y-micro table lives in one generated class: every request type is
-- registered with its routing tuple:
--
--   map.put(GetReq.class, new a<>("net.ihago.base.api.entry",
--                                 "Entry", "Get", GetReq.class, GetRes.class, 21000));
--
-- The first three strings are the service, module and method. The wire method
-- is "<module>.<method>"; the dotted key is the service path without
-- "net.ihago." plus the snake-cased method.
--
-- Usage:
--   luajit tools/gen_endpoints.lua --decompiled /path/to/apk-decompile
--   luajit tools/gen_endpoints.lua --decompiled ... --out hagolua/endpoints.lua

local here = (debug.getinfo(1, "S").source:gsub("^@", "")):match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/../?.lua;" .. here .. "/../?/init.lua;" .. package.path

local args = { out = "hagolua/endpoints.lua" }
do
  local index = 1
  while index <= #arg do
    local name = arg[index]
    if name == "--decompiled" then
      args.decompiled = arg[index + 1]
      index = index + 2
    elseif name == "--out" then
      args.out = arg[index + 1]
      index = index + 2
    elseif name == "--help" or name == "-h" then
      print("usage: luajit tools/gen_endpoints.lua --decompiled DIR [--out FILE]")
      return
    else
      io.stderr:write("unknown option ", name, "\n")
      os.exit(2)
    end
  end
end

if not args.decompiled then
  io.stderr:write("--decompiled is required\n")
  os.exit(2)
end

local function read_file(path)
  local handle = assert(io.open(path, "r"))
  local body = handle:read("*a")
  handle:close()
  return body
end

local function snake(name)
  local out = {}
  for index = 1, #name do
    local char = name:sub(index, index)
    if char:match("%u") and index > 1 then
      local previous = name:sub(index - 1, index - 1)
      local following = name:sub(index + 1, index + 1)
      if not previous:match("%u") or following:match("%l") then
        out[#out + 1] = "_"
      end
    end
    out[#out + 1] = char:lower()
  end
  return table.concat(out)
end

local path = args.decompiled .. "/sources/c50/b.java"
local source = read_file(path)
if #source == 0 then
  io.stderr:write("empty mapping file: ", path, "\n")
  os.exit(1)
end

local prefix = "net.ihago."
local table_rows = {}

for service, module, method in source:gmatch('new a<>%(%s*"([^"]+)",%s*"([^"]+)",%s*"([^"]+)"') do
  local base = service
  if base:sub(1, #prefix) == prefix then
    base = base:sub(#prefix + 1)
  end
  local key = base:lower() .. "." .. snake(method)
  table_rows[key] = { service = service, method = method, module = module }
end

local count = 0
for _ in pairs(table_rows) do
  count = count + 1
end
if count == 0 then
  io.stderr:write("no routing tuples found in ", path, "\n")
  os.exit(1)
end

local keys = {}
for key in pairs(table_rows) do
  keys[#keys + 1] = key
end
table.sort(keys)

local out = {
  "-- Endpoint inventory extracted from Hago 5.56.2.",
  "--",
  "-- Each entry maps a service+method RPC to its y-micro routing tuple. Hago",
  "-- multiplexes every call over one POST to the dispatch path; the service and",
  "-- method ride in headers, not the URL.",
  "--",
  "-- Data only. Regenerate with tools/gen_endpoints.lua after a client update.",
  "",
  "return {",
}

for _, key in ipairs(keys) do
  local row = table_rows[key]
  out[#out + 1] = string.format(
    '  ["%s"] = { service = "%s", method = "%s", module = "%s" },',
    key, row.service, row.method, row.module)
end
out[#out + 1] = "}"
out[#out + 1] = ""

local handle = assert(io.open(args.out, "w"))
handle:write(table.concat(out, "\n"))
handle:close()

io.stderr:write(string.format("%d routes -> %s\n", count, args.out))
