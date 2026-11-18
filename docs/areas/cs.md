# Area `cs`

[← index](INDEX.md)

**57** classes under `sources/net/ihago/cs` · **1** services · **19** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.cs.api.kfonline` | Kfonline | 19 |

## Routes and messages

### `net.ihago.cs.api.kfonline` — Kfonline

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AgentDutyHis | `cs.api.kfonline.agent_duty_his` | `AgentDutyHisReq.java` | `AgentDutyHisRes.java` | `?` |
| AgentDutyOpHis | `cs.api.kfonline.agent_duty_op_his` | `AgentDutyOpHisReq.java` | `AgentDutyOpHisRes.java` | `?` |
| AgentOnDuty | `cs.api.kfonline.agent_on_duty` | `AgentOnDutyReq.java` | `AgentOnDutyRes.java` | `?` |
| AgentStatistic | `cs.api.kfonline.agent_statistic` | `AgentStatisticReq.java` | `AgentStatisticRes.java` | `?` |
| ChatHis | `cs.api.kfonline.chat_his` | `ChatHisReq.java` | `ChatHisRes.java` | `?` |
| ChatInfo | `cs.api.kfonline.chat_info` | `ChatInfoReq.java` | `ChatInfoRes.java` | `?` |
| ChatMsgConfirm | `cs.api.kfonline.chat_msg_confirm` | `ChatMsgConfirmReq.java` | `ChatMsgConfirmRes.java` | `?` |
| CustomerList | `cs.api.kfonline.customer_list` | `CustomerListReq.java` | `CustomerListRes.java` | `?` |
| FinishChat | `cs.api.kfonline.finish_chat` | `FinishChatReq.java` | `FinishChatRes.java` | `?` |
| GetEntranceConfig | `cs.api.kfonline.get_entrance_config` | `GetEntranceConfigReq.java` | `GetEntranceConfigRes.java` | `?` |
| JudgeEntrance | `cs.api.kfonline.judge_entrance` | `JudgeEntranceReq.java` | `JudgeEntranceRes.java` | `?` |
| ManualService | `cs.api.kfonline.manual_service` | `ManualServiceReq.java` | `ManualServiceRes.java` | `?` |
| ManualServiceForRecharge | `cs.api.kfonline.manual_service_for_recharge` | `ManualServiceForRechargeReq.java` | `ManualServiceForRechargeRes.java` | `?` |
| OperAgent | `cs.api.kfonline.oper_agent` | `OperAgentReq.java` | `OperAgentRes.java` | `?` |
| PollAction | `cs.api.kfonline.poll_action` | `PollActionReq.java` | `PollActionRes.java` | `?` |
| RecvChatMsg | `cs.api.kfonline.recv_chat_msg` | `RecvChatMsgReq.java` | `RecvChatMsgRes.java` | `?` |
| SaveEntranceConfig | `cs.api.kfonline.save_entrance_config` | `SaveEntranceConfigReq.java` | `SaveEntranceConfigRes.java` | `?` |
| SendChatMsg | `cs.api.kfonline.send_chat_msg` | `SendChatMsgReq.java` | `SendChatMsgRes.java` | `?` |
| WorkorderNotify | `cs.api.kfonline.workorder_notify` | `WorkorderNotifyReq.java` | `WorkorderNotifyRes.java` | `?` |

- `AgentDutyHisReq` — `f178688dt` (1, string), `group_id` (2, int32)
- `AgentDutyHisRes` — `result` (1, Result), `infos` (2, AgentDutyInfo[])
- `AgentDutyOpHisReq` — `start_dt` (1, string), `end_dt` (2, string), `employee_name` (3, string)
- `AgentDutyOpHisRes` — `result` (1, Result), `infos` (2, AgentDutyOpInfo[])
- `AgentOnDutyReq` — `group_id` (1, int32)
- `AgentOnDutyRes` — `result` (1, Result), `infos` (2, AgentInfo[])
- `AgentStatisticReq` — `start_ts` (1, int64), `end_ts` (2, int64), `employee_name` (3, string), `group_id` (4, int32), `region` (5, string), `country` (6, string), `app_id` (7, int32)
- `AgentStatisticRes` — `result` (1, Result), `infos` (2, AgentStatInfo[]), `summary` (3, AgentStatInfo)
- `ChatHisRes` — `result` (1, Result), `records` (2, ChatRecord[])
- `ChatInfoReq` — `chat_id` (1, int64)
- `ChatInfoRes` — `result` (1, Result), `start_time` (2, int64), `end_time` (3, int64), `official_uid` (10, int64), `remark` (11, string), `customer_uid` (12, int64), `nick` (13, string), `avatar` (14, string), `app_id` (15, int32)
- `ChatMsgConfirmReq` — `chat_id` (1, int64)
- `ChatMsgConfirmRes` — `result` (1, Result)
- `CustomerListReq` — `app_id` (1, int32)
- `CustomerListRes` — `result` (1, Result), `custs` (2, CustomerInfo[])
- `FinishChatReq` — `chat_id` (1, int64)
- `FinishChatRes` — `result` (1, Result)
- `GetEntranceConfigReq` — `app_id` (1, int32)
- `GetEntranceConfigRes` — `result` (1, Result), `infos` (2, EntranceConfigInfo[])
- `JudgeEntranceRes` — `result` (1, Result), `judge_result` (2, int32)
- `ManualServiceReq` — `remark` (1, string)
- `ManualServiceRes` — `result` (1, Result), `code` (2, KFOnlineCode), `vip_level_min` (3, int32), `times` (4, ServiceTime[])
- `ManualServiceForRechargeReq` — `remark` (1, string), `order_no` (2, string), `entry_type` (3, ManualServiceForRechargeEntryType)
- `ManualServiceForRechargeRes` — `result` (1, Result), `code` (2, KFOnlineCode), `times` (3, ServiceTime[]), `vip_level_min` (4, int32)
- `OperAgentReq` — `status` (1, KFAgentStatus), `country` (2, string), `lang` (3, string), `app_ids` (4, string)
- `OperAgentRes` — `result` (1, Result)
- `PollActionReq` — `from_uid` (1, int64), `to_uid` (2, int64)
- `PollActionRes` — `result` (1, Result), `act` (2, KFActionType)
- `RecvChatMsgReq` — `from_uid` (1, int64), `to_uid` (2, int64), `beg_ts` (3, int64), `end_ts` (4, int64)
- `RecvChatMsgRes` — `result` (1, Result), `msgs` (2, ChatMsg[]), `next_beg_ts` (3, int64)
- `SaveEntranceConfigReq` — `f178696id` (1, int64), `app_id` (2, int32), `region_list` (3, string[]), `country_list` (4, string[]), `enable` (5, int32)
- `SaveEntranceConfigRes` — `result` (1, Result)
- `SendChatMsgReq` — `from_uid` (1, int64), `to_uid` (2, int64), `msg` (3, MsgContent), `chat_id` (4, int64)
- `SendChatMsgRes` — `result` (1, Result), `msg_id` (2, string)
- `WorkorderNotifyReq` — `chat_id` (1, int64), `update_eval` (2, int32)
- `WorkorderNotifyRes` — `result` (1, Result)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
