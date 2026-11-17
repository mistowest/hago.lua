-- Protobuf wire codec for the y-micro messages.
--
-- Hago speaks protobuf but ships no .proto this client can use, so messages are
-- described as field tables and encoded here. Only the wire types the app uses
-- are implemented (varint, 64-bit, length-delimited, 32-bit).
--
-- Values are plain Lua: integers are Lua numbers, `string`/`bytes` are Lua
-- strings (byte strings), `bool` is boolean, messages are tables keyed by field
-- name or number.
--
-- LuaJIT numbers are doubles, so integers stay exact up to 2^53. That covers
-- every value the protocol actually carries (timestamps in ms are ~1.7e12).

local ffi = require("ffi")
local bit = require("bit")

local M = {}

M.WIRE_VARINT = 0
M.WIRE_FIXED64 = 1
M.WIRE_LEN = 2
M.WIRE_FIXED32 = 5

local floor = math.floor

-- -- varint ----------------------------------------------------------------

local function varint(value)
  value = floor(value)
  if value < 0 then
    -- two's complement in 64 bits: (2^64 + value), built as two 32-bit halves
    local low = bit.band(value, 0xFFFFFFFF)
    local high = bit.band(bit.rshift(value, 32), 0xFFFFFFFF)
    local out = {}
    for _ = 1, 4 do
      out[#out + 1] = bit.bor(bit.band(low, 0x7F), 0x80)
      low = bit.rshift(low, 7)
    end
    for _ = 1, 6 do
      local byte = bit.band(high, 0x7F)
      high = bit.rshift(high, 7)
      out[#out + 1] = bit.bor(byte, 0x80)
    end
    -- 4x7 + 6x7 = 70 bits; trim to the minimal 10-byte encoding
    while #out > 10 do
      out[#out] = nil
    end
    out[#out] = bit.band(out[#out], 0x7F)
    return table.concat(out, "", 1, 10)
  end
  local out = {}
  repeat
    local byte = value % 0x80
    value = floor(value / 0x80)
    if value > 0 then
      out[#out + 1] = string.char(byte + 0x80)
    else
      out[#out + 1] = string.char(byte)
    end
  until value <= 0
  return table.concat(out)
end

local function read_varint(buf, pos)
  local result, shift = 0, 1
  while true do
    local byte = buf:byte(pos)
    if not byte then
      error("truncated varint", 0)
    end
    result = result + (byte % 0x80) * shift
    pos = pos + 1
    if byte < 0x80 then
      return result, pos
    end
    shift = shift * 0x80
    if shift > 2 ^ 70 then
      error("varint overflow", 0)
    end
  end
end

-- -- fixed-width helpers ---------------------------------------------------

local double_buf = ffi.new("double[1]")
local uint64_buf = ffi.new("uint64_t[1]")

local function pack_double(value)
  double_buf[0] = value
  return ffi.string(ffi.cast("const char *", double_buf), 8)
end

local function unpack_double(raw)
  ffi.copy(double_buf, raw, 8)
  return double_buf[0]
end

-- -- spec ------------------------------------------------------------------

local Spec = {}
Spec.__index = Spec

--- Declare one field. `kind` is int|sint|bool|string|bytes|double|fixed64|message.
function Spec:add(number, name, kind, opts)
  opts = opts or {}
  local field = {
    number = number,
    name = name,
    kind = kind or "string",
    repeated = opts.repeated or false,
    packed = opts.packed or false,
    message = opts.message,
  }
  self.fields[number] = field
  self.byname[name] = field
  return self
end

function Spec:number_of(name)
  local field = self.byname[name]
  if not field then
    error(string.format("%s has no field %q", self.name, tostring(name)), 0)
  end
  return field.number
end

function M.define(name, body)
  local spec = setmetatable({ name = name, fields = {}, byname = {} }, Spec)
  if body then
    body(spec)
  end
  return spec
end

local function field_of(spec, number)
  local field = spec.fields[number]
  if not field then
    error(string.format("field %d not declared on %s", number, spec.name or "message"), 0)
  end
  return field
end

local function wire_for(kind)
  if kind == "int" or kind == "sint" or kind == "bool" then
    return M.WIRE_VARINT
  elseif kind == "double" or kind == "fixed64" then
    return M.WIRE_FIXED64
  elseif kind == "string" or kind == "bytes" or kind == "message" then
    return M.WIRE_LEN
  end
  error("unknown field kind " .. tostring(kind), 0)
end

local function zigzag(value)
  return value >= 0 and value * 2 or (-value * 2) - 1
end

local function unzigzag(value)
  return value % 2 == 0 and value / 2 or -(value + 1) / 2
end

local encode_value

local function encode_scalar(field, value)
  local kind = field.kind
  if kind == "int" then
    return varint(value)
  elseif kind == "bool" then
    return varint(value and 1 or 0)
  elseif kind == "sint" then
    return varint(zigzag(value))
  elseif kind == "string" then
    return varint(#value) .. value
  elseif kind == "bytes" then
    return varint(#value) .. value
  elseif kind == "double" then
    return pack_double(value)
  elseif kind == "fixed64" then
    uint64_buf[0] = value
    return ffi.string(ffi.cast("const char *", uint64_buf), 8)
  elseif kind == "message" then
    if type(value) == "table" then
      local body = encode_value(field.message, value)
      return varint(#body) .. body
    end
    return varint(#value) .. value
  end
  error("unknown field kind " .. tostring(kind), 0)
end

encode_value = function(spec, values)
  local out = {}
  local numbers = {}
  for key in pairs(values) do
    numbers[#numbers + 1] = type(key) == "number" and key or spec:number_of(key)
  end
  table.sort(numbers)
  for _, number in ipairs(numbers) do
    local field = field_of(spec, number)
    local value = values[number] or values[field.name]
    if value ~= nil then
      if field.repeated and type(value) == "table" then
        if field.packed and (field.kind == "int" or field.kind == "sint" or field.kind == "bool") then
          local chunks = {}
          for _, item in ipairs(value) do
            chunks[#chunks + 1] = encode_scalar(field, item)
          end
          local body = table.concat(chunks)
          out[#out + 1] = varint(bit.bor(bit.lshift(number, 3), M.WIRE_LEN)) .. varint(#body) .. body
        else
          for _, item in ipairs(value) do
            out[#out + 1] = varint(bit.bor(bit.lshift(number, 3), wire_for(field.kind)))
            out[#out + 1] = encode_scalar(field, item)
          end
        end
      else
        out[#out + 1] = varint(bit.bor(bit.lshift(number, 3), wire_for(field.kind)))
        out[#out + 1] = encode_scalar(field, value)
      end
    end
  end
  return table.concat(out)
end

--- Encode a table of values against a spec. Keys may be names or numbers.
function M.encode(spec, values)
  return encode_value(spec, values or {})
end

local decode_buf, decode_value

local function read_scalar(field, wire, buf, pos)
  if wire == M.WIRE_VARINT then
    local raw
    raw, pos = read_varint(buf, pos)
    if field.kind == "sint" then
      return unzigzag(raw), pos
    elseif field.kind == "bool" then
      return raw ~= 0, pos
    end
    return raw, pos
  elseif wire == M.WIRE_FIXED64 then
    local raw = buf:sub(pos, pos + 7)
    pos = pos + 8
    if field.kind == "double" then
      return unpack_double(raw), pos
    end
    ffi.copy(uint64_buf, raw, 8)
    return tonumber(uint64_buf[0]), pos
  elseif wire == M.WIRE_FIXED32 then
    local raw = buf:sub(pos, pos + 3)
    pos = pos + 4
    return raw:byte(1) + raw:byte(2) * 256 + raw:byte(3) * 65536 + raw:byte(4) * 16777216, pos
  elseif wire == M.WIRE_LEN then
    local length
    length, pos = read_varint(buf, pos)
    local chunk = buf:sub(pos, pos + length - 1)
    pos = pos + length
    if field.kind == "message" and field.message then
      return decode_value(field.message, chunk), pos
    end
    return chunk, pos
  end
  error("unsupported wire type " .. tostring(wire), 0)
end

local function skip(buf, pos, wire)
  if wire == M.WIRE_VARINT then
    return read_varint(buf, pos)
  elseif wire == M.WIRE_FIXED64 then
    return buf:sub(pos, pos + 7), pos + 8
  elseif wire == M.WIRE_FIXED32 then
    return buf:sub(pos, pos + 3), pos + 4
  elseif wire == M.WIRE_LEN then
    local length
    length, pos = read_varint(buf, pos)
    return buf:sub(pos, pos + length - 1), pos + length
  end
  error("cannot skip wire type " .. tostring(wire), 0)
end

decode_buf = function(spec, buf)
  local values, unknown = {}, nil
  local pos = 1
  while pos <= #buf do
    local key
    key, pos = read_varint(buf, pos)
    local number = floor(key / 8)
    local wire = key % 8
    local field = spec.fields[number]
    if not field then
      local value
      value, pos = skip(buf, pos, wire)
      unknown = unknown or {}
      unknown[#unknown + 1] = { number = number, wire = wire, value = value }
    elseif wire == M.WIRE_LEN and (field.kind == "int" or field.kind == "sint" or field.kind == "bool")
        and field.repeated and field.packed then
      local length
      length, pos = read_varint(buf, pos)
      local chunk = buf:sub(pos, pos + length - 1)
      pos = pos + length
      local acc = values[number] or {}
      values[number] = acc
      local cp = 1
      while cp <= #chunk do
        local raw
        raw, cp = read_varint(chunk, cp)
        acc[#acc + 1] = field.kind == "sint" and unzigzag(raw) or raw
      end
    else
      local value
      value, pos = read_scalar(field, wire, buf, pos)
      if field.repeated then
        local acc = values[number] or {}
        values[number] = acc
        acc[#acc + 1] = value
      else
        values[number] = value
      end
    end
  end
  if unknown then
    values[-1] = unknown
  end
  return values
end

--- Decode into a table keyed by field name (plus `_unknown`).
decode_value = function(spec, buf)
  local raw = decode_buf(spec, buf)
  local out = {}
  for number, value in pairs(raw) do
    if number == -1 then
      out._unknown = value
    else
      local field = spec.fields[number]
      out[field and field.name or number] = value
    end
  end
  return out
end

--- Decode a buffer against a spec.
function M.decode(spec, buf)
  return decode_value(spec, buf)
end

return M
