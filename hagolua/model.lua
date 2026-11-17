-- Typed views over decoded protobuf replies.
--
-- The decoded tables are already usable; these views give the three shapes
-- callers keep needing (a channel, a message, a member) stable field names,
-- and keep the original table under `raw` so nothing is hidden.

local protocol = require("hagolua.protocol")

local M = {}

local function to_int(value, default)
  return math.floor(tonumber(value) or default or 0)
end

local function to_str(value, default)
  if value == nil then
    return default or ""
  end
  if type(value) ~= "string" then
    return tostring(value)
  end
  return value
end

--- The text of a message: its `text` sections, concatenated.
function M.text_of(sections)
  local parts = {}
  for _, section in ipairs(sections or {}) do
    if to_int(section.type) == protocol.IM_SEC_TYPE.text then
      parts[#parts + 1] = to_str(section.content)
    end
  end
  return table.concat(parts)
end

--- A channel (`biz.CInfo`) as a room.
function M.room(cinfo)
  if not cinfo or next(cinfo) == nil then
    return nil
  end
  local ccute = cinfo.ccute_info or {}
  return {
    cid = to_str(cinfo.cid),
    name = to_str(cinfo.name),
    bulletin = to_str(cinfo.bulletin),
    avatar = to_str(cinfo.avatar),
    creator = to_str(cinfo.creator),
    channel_type = to_int(cinfo.channel_type),
    vcid = to_str(ccute.vcid),
    raw = cinfo,
  }
end

function M.rooms(cinfos)
  local out = {}
  for _, cinfo in ipairs(cinfos or {}) do
    local room = M.room(cinfo)
    if room then
      out[#out + 1] = room
    end
  end
  return out
end
--- A channel message (`biz.IMMsgItem`) as a message.
function M.message(item)
  if not item or next(item) == nil then
    return nil
  end
  local sections = item.sections or {}
  return {
    id = to_str(item.msgid),
    ts = to_int(item.ts),
    role = to_int(item.role),
    seqid = to_int(item.seqid),
    cseq = to_str(item.cseq),
    sections = sections,
    text = M.text_of(sections),
    raw = item,
  }
end

function M.messages(items)
  local out = {}
  for _, item in ipairs(items or {}) do
    local message = M.message(item)
    if message then
      out[#out + 1] = message
    end
  end
  return out
end

--- A list reply as a paging envelope: the items plus where the page ended.
---
--- `key` names the field the items live under; without it the usual spellings
--- (`items`, `list`, `data`) are tried in that order.
function M.paging(values, key)
  values = values or {}
  local items = key and values[key]
    or (not key and (values.items or values.list or values.data))
    or {}
  if type(items) ~= "table" then
    items = {}
  end
  return {
    items = items,
    count = #items,
    offset = to_int(values.offset),
    has_more = values.has_more == true or values.hasMore == true or values.has_next == true,
    raw = values,
  }
end

--- A profile-shaped table (`biz.UserInfo` and friends) as a user.
function M.user(payload)
  if not payload or next(payload) == nil then
    return nil
  end
  return {
    uid = to_str(payload.uid or payload.id),
    nickname = to_str(payload.nick or payload.nickname or payload.name),
    avatar = to_str(payload.avatar or payload.head_url),
    gender = to_int(payload.gender or payload.sex),
    level = to_int(payload.level),
    vip_level = to_int(payload.vip_level),
    signature = to_str(payload.signature or payload.sign),
    raw = payload,
  }
end

function M.users(payloads)
  local out = {}
  for _, payload in ipairs(payloads or {}) do
    local user = M.user(payload)
    if user then
      out[#out + 1] = user
    end
  end
  return out
end

return M
