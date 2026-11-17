-- Wire codec: the parts the client relies on.

local proto = require("hagolua.proto")

local flat = proto.define("test.Flat", function(m)
  m:add(1, "id", "int")
  m:add(2, "name", "string")
  m:add(3, "flag", "bool")
  m:add(4, "signed", "sint")
  m:add(5, "big", "int")
  m:add(6, "tags", "int", { repeated = true, packed = true })
  m:add(7, "names", "string", { repeated = true })
end)

local inner = proto.define("test.Inner", function(m)
  m:add(1, "value", "int")
  m:add(2, "text", "string")
end)

local outer = proto.define("test.Outer", function(m)
  m:add(1, "inner", "message", { message = inner })
  m:add(2, "inner_list", "message", { message = inner, repeated = true })
end)

return {
  ["varint small values"] = function(t)
    for _, value in ipairs({ 0, 1, 127, 128, 300, 16383, 2097151 }) do
      local decoded = proto.decode(flat, proto.encode(flat, { id = value })).id
      t.equal(decoded, value, "roundtrip " .. value)
    end
  end,

  ["varint large values stay exact"] = function(t)
    -- timestamps in ms and uids are the largest things on the wire
    for _, value in ipairs({ 1758000000000, 4294967296, 2 ^ 40 }) do
      local decoded = proto.decode(flat, proto.encode(flat, { big = value })).big
      t.equal(decoded, value, "roundtrip " .. value)
    end
  end,

  ["zigzag handles negatives"] = function(t)
    for _, value in ipairs({ -1, -2, -64, -1000 }) do
      local decoded = proto.decode(flat, proto.encode(flat, { signed = value })).signed
      t.equal(decoded, value, "roundtrip " .. value)
    end
  end,

  ["bool and string"] = function(t)
    local encoded = proto.encode(flat, { flag = true, name = "oi" })
    local decoded = proto.decode(flat, encoded)
    t.equal(decoded.flag, true)
    t.equal(decoded.name, "oi")
  end,

  ["fields encode in number order"] = function(t)
    local encoded = proto.encode(flat, { name = "b", id = 1 })
    -- field 1 (varint key 0x08) must come before field 2 (key 0x12)
    t.equal(encoded:sub(1, 1), "\8")
    t.equal(encoded:sub(3, 3), "\18")
  end,

  ["absent fields are omitted"] = function(t)
    t.equal(proto.encode(flat, {}), "")
    t.equal(proto.encode(flat, { id = nil }), "")
  end,

  ["packed repeated ints"] = function(t)
    local decoded = proto.decode(flat, proto.encode(flat, { tags = { 1, 2, 300 } }))
    t.same(decoded.tags, { 1, 2, 300 })
  end,

  ["unpacked repeated strings"] = function(t)
    local decoded = proto.decode(flat, proto.encode(flat, { names = { "a", "bc" } }))
    t.same(decoded.names, { "a", "bc" })
  end,

  ["nested message roundtrip"] = function(t)
    local values = { inner = { value = 42, text = "x" } }
    t.same(proto.decode(outer, proto.encode(outer, values)), values)
  end,

  ["repeated nested messages"] = function(t)
    local values = { inner_list = { { value = 1 }, { value = 2, text = "z" } } }
    t.same(proto.decode(outer, proto.encode(outer, values)), values)
  end,

  ["unknown fields are preserved"] = function(t)
    local empty = proto.define("test.Empty")
    local encoded = proto.encode(flat, { id = 7, name = "x" })
    local decoded = proto.decode(empty, encoded) -- nothing declared here
    t.equal(#decoded._unknown, 2)
    t.equal(decoded._unknown[1].number, 1)
    t.equal(decoded._unknown[2].value, "x")
  end,

  ["numeric keys are accepted"] = function(t)
    t.same(proto.decode(flat, proto.encode(flat, { [1] = 9 })), { id = 9 })
  end,

  ["undeclared field names fail loudly"] = function(t)
    t.fail(function()
      proto.encode(flat, { nope = 1 })
    end, "has no field")
  end,

  ["truncated input fails"] = function(t)
    t.fail(function()
      proto.decode(flat, "\8")
    end, "truncated varint")
  end,
}
