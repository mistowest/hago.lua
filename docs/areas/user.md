# Area `user`

[← index](INDEX.md)

**33** classes under `sources/net/ihago/user` · **2** services · **5** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.user.api.pet` | Pet | 4 |
| `net.ihago.user.api.recall` | Recall | 1 |

## Routes and messages

### `net.ihago.user.api.pet` — Pet

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AdoptPet | `user.api.pet.adopt_pet` | `AdoptPetReq.java` | `AdoptPetRes.java` | `?` |
| GetConfig | `user.api.pet.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetEntry | `user.api.pet.get_entry` | `GetEntryReq.java` | `GetEntryRes.java` | `?` |
| GetHome | `user.api.pet.get_home` | `GetHomeReq.java` | `GetHomeRes.java` | `?` |

- `AdoptPetReq` — `pet_id` (1, string)
- `AdoptPetRes` — `result` (1, Result), `user_pet` (11, UserPet), `new_rewards` (20, Product[])
- `GetConfigRes` — `result` (1, Result), `pet_conf` (11, PetConfig), `decay_conf` (12, DecayConfig), `act_conf` (13, ActConf)
- `GetEntryReq` — `owner_uid` (1, int64)
- `GetEntryRes` — `result` (1, Result), `entry` (11, Entry)
- `GetHomeReq` — `owner_uid` (1, int64)
- `GetHomeRes` — `result` (1, Result), `user_pet` (11, UserPet)

### `net.ihago.user.api.recall` — Recall

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| GetRedPointData | `user.api.recall.get_red_point_data` | `GetRedPointDataReq.java` | `GetRedPointDataRes.java` | `?` |

- `GetRedPointDataRes` — `result` (1, Result), `show` (10, bool), `wait_recall_num` (11, int64), `gift_num` (12, int64), `link` (13, string)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
