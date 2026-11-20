-- Big emoji: the send request/reply and the rand-emoji chat section.

local hago = require("hagolua")
local proto = require("hagolua.proto")
local protocol = hago.protocol

return {
  ["send request carries the id and a client sequence"] = function(t)
    local body = proto.encode(protocol.BIGEMOJI_SEND_REQ, {
      id = "touzi",
      extra = { { key = "1", value = "abc" } },
    })
    local back = proto.decode(protocol.BIGEMOJI_SEND_REQ, body)
    t.equal(back.id, "touzi", "id")
    t.equal(#back.extra, 1, "one extra entry")
    t.equal(back.extra[1].key, "1", "map key")
    t.equal(back.extra[1].value, "abc", "map value")
  end,

  ["send request has no field for the drawn value"] = function(t)
    local back = proto.decode(
      protocol.BIGEMOJI_SEND_REQ,
      proto.encode(protocol.BIGEMOJI_SEND_REQ, { id = "yingbi" })
    )
    for key in pairs(back) do
      t.ok(key == "id" or key == "extra", "unexpected field " .. tostring(key))
    end
  end,

  ["send response yields the draw and the room"] = function(t)
    local body = proto.encode(protocol.BIGEMOJI_SEND_RES, {
      bcinfo = {
        id = "touzi",
        from_uid = 42,
        random_vals = { { key = "result_1", rand_val = "result_4.png" } },
        cid = "C_1_V2_BR_0_BR",
      },
    })
    local back = proto.decode(protocol.BIGEMOJI_SEND_RES, body)
    t.equal(back.bcinfo.id, "touzi", "face")
    t.equal(back.bcinfo.random_vals[1].rand_val, "result_4.png", "draw")
    t.equal(back.bcinfo.cid, "C_1_V2_BR_0_BR", "room")
    t.equal(back.code or 0, 0, "no error")
  end,

  ["rand-emoji chat section keeps its type and payloads"] = function(t)
    t.equal(protocol.IM_SEC_RAND_EMOJI, 3000, "section type")
    local content = '{"faceId":"touzi","randoms":[]}'
    local extention = '{"result":[{"key":"result_1","rand_val":3}]}'
    local body = proto.encode(protocol.IMMSG_SECTION, {
      type = protocol.IM_SEC_RAND_EMOJI,
      content = content,
      extention = extention,
    })
    local back = proto.decode(protocol.IMMSG_SECTION, body)
    t.equal(back.type, protocol.IM_SEC_RAND_EMOJI, "type on the wire")
    t.equal(back.content, content, "content")
    t.equal(back.extention, extention, "extention")
  end,

  ["roulette reply yields the index and the text"] = function(t)
    local body = proto.encode(protocol.BIGEMOJI_SEND_ROULETTE_RES, {
      index = 3,
      text = "10",
      config = { template = 1, items = { { type = 1, num = 10 } } },
    })
    local back = proto.decode(protocol.BIGEMOJI_SEND_ROULETTE_RES, body)
    t.equal(back.index, 3, "index")
    t.equal(back.text, "10", "text")
    t.equal(back.config.items[1].type, 1, "item type")
  end,
}
