# Area `personalize`

[← index](INDEX.md)

**25** classes under `sources/net/ihago/personalize` · **1** services · **7** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.personalize.api.gift` | CustomizedGiftApi | 7 |

## Routes and messages

### `net.ihago.personalize.api.gift` — CustomizedGiftApi

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| CReportPunish | `personalize.api.gift.c_report_punish` | `CReportPunishReq.java` | `CReportPunishRes.java` | `?` |
| CreateCustomizedGift | `personalize.api.gift.create_customized_gift` | `CreateCustomizedGiftReq.java` | `CreateCustomizedGiftRes.java` | `?` |
| GetConfig | `personalize.api.gift.get_config` | `GetConfigReq.java` | `GetConfigRes.java` | `?` |
| GetCustomizedGift | `personalize.api.gift.get_customized_gift` | `GetCustomizedGiftReq.java` | `GetCustomizedGiftRes.java` | `?` |
| GetCustomizedResourceOnShelf | `personalize.api.gift.get_customized_resource_on_shelf` | `GetCustomizedResourceOnShelfReq.java` | `GetCustomizedResourceOnShelfRes.java` | `?` |
| UpdateConfig | `personalize.api.gift.update_config` | `UpdateConfigReq.java` | `UpdateConfigRes.java` | `?` |
| UpdateCustomizedGift | `personalize.api.gift.update_customized_gift` | `UpdateCustomizedGiftReq.java` | `UpdateCustomizedGiftRes.java` | `?` |

- `CReportPunishReq` — `f179036id` (1, string), `illegal_images` (2, string[])
- `CReportPunishRes` — `result` (1, Result)
- `CreateCustomizedGiftReq` — `template_id` (1, int64), `customizable_template_level` (2, int32), `resource` (3, CustomizedResource), `auto_shelf` (4, int32)
- `CreateCustomizedGiftRes` — `result` (1, Result), `data` (2, CustomizedGiftData)
- `GetConfigReq` — `template_id` (1, int64)
- `GetConfigRes` — `result` (1, Result), `rule_page_info` (2, RulePageInfo), `settings_page_info` (3, SettingsPageInfo), `rule_page_url` (5, string), `picture_disclaimer_agreement_url` (6, string), `user_benefit` (10, int32), `benefit_display_text` (11, string), `visible_to_all_info` (12, VisibleToAllInfo)
- `GetCustomizedGiftReq` — `template_id` (1, int64)
- `GetCustomizedGiftRes` — `result` (1, Result), `templates` (2, CustomizedGiftTemplate[]), `data` (3, CustomizedGiftData), `auto_self_shelf` (4, int32)
- `GetCustomizedResourceOnShelfReq` — `prop_id` (1, int64)
- `GetCustomizedResourceOnShelfRes` — `result` (1, Result), `images` (2, string[])
- `UpdateConfigReq` — `template_id` (1, int64), `settings_page_info` (2, SettingsPageInfo)
- `UpdateConfigRes` — `result` (1, Result), `settings_page_info` (2, SettingsPageInfo)
- `UpdateCustomizedGiftReq` — `template_id` (1, int64), `customizable_template_level` (2, int32), `resource` (3, CustomizedResource), `auto_shelf` (4, int32)
- `UpdateCustomizedGiftRes` — `result` (1, Result), `data` (2, CustomizedGiftData)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
