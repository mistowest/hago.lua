#!/usr/bin/env luajit
-- Resolve a party reference, enter it and say hello.
--
--   luajit examples/send_party.lua <ref|link|cid> [.session.json]
--
-- The reference can be a short invite ref, a share link, or a canonical cid.

package.path = "./?.lua;./?/init.lua;" .. package.path

local hago = require("hagolua")

local ref = arg[1]
if not ref then
  io.stderr:write("usage: luajit examples/send_party.lua <ref|link|cid> [.session.json]\n")
  os.exit(2)
end

local session = hago.load_session(arg[2] or ".session.json")
local client = hago.client(session)

local header = hago.party.open_party(client, ref)
local room = hago.model.room(header)
print(string.format("channel %s  %s", room.cid, room.name ~= "" and room.name or "-"))
print(string.format("entered: %s", header.enter and "yes" or "no"))

local message = hago.model.message(hago.party.send(client, room.cid, "hello from LuaJIT"))
if message then
  print(string.format("sent %s: %s", message.id, message.text))
else
  print("sent (the reply carried no message)")
end
