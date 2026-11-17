# Level rewards

The level centre (`user_level_entrance`) is not a native screen: it opens the
web page `https://www.ihago.net/a/user-level/index.html` (`UriProvider.s1()`).
The page has two parts:

- **tasks** with a *Receive* button — enter a room, stay a while, send a
  message, follow someone, create your first room;
- **level rewards** and **badge** — display only. They are granted when the
  level goes up and have no claim call.

`hagolua.level_rewards` handles the tasks. The draw tab (*spin*) spends tickets
and is out of scope on purpose.

## Transport

The page uses the JSON gateway, not the app's protobuf dispatch. On Android its
`simpleMicro` middleware (`config-DO-l555m.js`) rewrites the call to
`/ymicro/sapi`, turns the `X-*` headers into query parameters and sends the body
as `Content-Type: text/plain`; the cookies stay in the header.

| Item | Value |
| --- | --- |
| URL | `POST https://api.ihago.net/ymicro/sapi?method=…&sname=…&X-DeviceId=…` |
| Body | JSON, `Content-Type: text/plain` |
| Service | query `sname=net.ihago.money.api.userlevel` |
| Method | query `method=CTaskAPP.GetStatus` or `method=CTaskAPP.Receive` |
| Auth | cookies `uaasCookie=<token>` and `hagouid=<uid>` |
| Token | percent-encoded once, like the app's header |

The cookies are injected by `WebServiceWrapperController` before it loads the
page: `uaasCookie=<AccountInfo.token>; HttpOnly`, `hagouid=<uid>` and
`username=<nick>`. The client sends the first two; `username` is display only.
The gateway does not accept `X-Auth-Token`; without `uaasCookie` it answers
`401 Unauthorized`.

## Calls

`GetStatus` takes only the uid (int64):

```json
{"uid": 123456789}
```

The reply carries the activity and the task groups:

```json
{
  "result": {"magic": 1214343023},
  "act": {"id": "A…", "begin_t": 1642734000, "end_t": 1909105140},
  "list": [{
    "status": 1,
    "tasks": [{
      "id": "TD…",
      "tid": "in_chat_or_live_room_duration",
      "status": 2,
      "current": 25,
      "target": 20,
      "show_field": [{"key": "taskText", "value": "Stay in the room for 20 minutes"}],
      "reward": [{"reward_type": 1000, "reward_id": 2105111114, "amount": 10}],
      "ext": "{\"pid\":\"chat\"}"
    }]
  }]
}
```

`status` follows the bundle's enum: `0` none, `1` normal (in progress), `2`
finish (ready to collect), `3` receive (already collected). `ext` is JSON
inside a string.

`Receive` takes the activity id and **one** task:

```json
{"act_id": "A…", "task_id": ["TD…"]}
```

The reply lists what was granted:

```json
{
  "result": {"magic": 1214343023},
  "suc_list": [{
    "task_id": "TD…",
    "reward": [{"reward_type": 1000, "reward_id": 2105111114, "amount": 10}]
  }]
}
```

A task missing from `suc_list` is **not** proof that it was granted. The server
returned a bare `{"result": …}` for a task that was still `status = 2`, and the
same task was collected afterwards by the page inside the app. The client
therefore reads `GetStatus` again: `3` means *already collected*; `2` means the
claim did not land, so it retries with a growing pause and finally reports a
failure instead of inventing a *skip*.

## Usage

```lua
local tasks = hago.level_rewards.new(session)
local status = tasks:status()

for _, task in ipairs(hago.level_rewards.ready(status)) do
  print(task.title, hago.level_rewards.rewards_label(task.rewards))
end

local results = tasks:claim_ready(status, { delay = 0.4 })
```

```sh
luajit tools/level_rewards.lua               # read-only
luajit tools/level_rewards.lua --claim       # collect everything
luajit tools/level_rewards.lua --claim --limit 3 --json
```

Claims run one at a time with a pause; a failed task is recorded and the loop
continues. `--json` prints the same information as one object.

## Live evidence

Against Hago 5.56.2 with a test account:

- `GetStatus` returned 12 tasks, 9 with `status = 2`;
- `Receive` on one returned `suc_list` with the task and its rewards, and a
  fresh `GetStatus` showed `status = 3`;
- collecting the next 8 returned `suc_list` every time; the ninth
  (`create_room_sum`) got a `{"result": …}` without `suc_list` and stayed at
  `status = 2`;
- claiming that task from the page inside the app moved it to `status = 3`, so
  the server did accept it — the empty reply was not "already collected";
- titles follow `X-Lang`; rewards are the `reward_type:reward_id` pairs with
  `amount`.

The offline cases (`tests/cases/level_rewards.lua`) cover parsing, the `sapi`
envelope, the `Receive` body, verifying an empty reply and continuing after an
error. The live check is the CLI itself.
