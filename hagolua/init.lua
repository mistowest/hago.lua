-- hagolua: an unofficial Hago client for LuaJIT.
--
-- ```lua
-- local hago = require("hagolua")
--
-- local session = hago.load_session(".session.json")
-- local client = hago.client(session)
-- print(client:call("base.api.entry.get", "\8\1"))
-- ```
--
-- The public surface is deliberately small: a session (identity + token), a
-- client (transport + namespaces over every discovered RPC), the login / OAuth
-- helpers that produce sessions in the first place, and the realtime channel
-- (`hago.realtime`) for the protobuf WebSocket the app keeps open.

local config = require("hagolua.config")
local core = require("hagolua.core")
local crypto = require("hagolua.crypto")
local login = require("hagolua.login")
local level_rewards = require("hagolua.level_rewards")
local oauth = require("hagolua.oauth")
local model = require("hagolua.model")
local party = require("hagolua.party")
local protocol = require("hagolua.protocol")
local rest = require("hagolua.rest")
local util = require("hagolua.util")
local realtime = require("hagolua.realtime")
local client = require("hagolua.client")

local M = {}

M.VERSION = core.version
M.core = core
M.config = config
M.crypto = crypto
M.protocol = protocol
M.rest = rest
M.model = model
M.party = party
M.util = util
M.login = login
M.oauth = oauth
M.level_rewards = level_rewards
M.realtime = realtime
M.endpoints = require("hagolua.endpoints")

--- New device identity (random device id). Pass fields to pin any of them.
M.device = config.device

--- Session from a table, or from a saved file with `config.load_session`.
M.session = config.session
M.load_session = config.load_session

--- Create a client. `session` may be nil for unauthenticated dispatch calls.
M.client = client.new

--- Route table introspection, no network: `hago.namespaces()` groups the
--- endpoints, `hago.endpoint(key)` returns the routing tuple.
M.namespaces = client.namespaces
M.endpoint = client.endpoint

return M
