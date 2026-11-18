# Area `uinfo`

[← index](INDEX.md)

**59** classes under `sources/net/ihago/uinfo` · **1** services · **25** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.uinfo.api.uinfo` | Uinfo | 25 |

## Routes and messages

### `net.ihago.uinfo.api.uinfo` — Uinfo

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| AsyncUpdateDynamicAvatar | `uinfo.api.uinfo.async_update_dynamic_avatar` | — | — | `?` |
| AsyncUpdateUinfo | `uinfo.api.uinfo.async_update_uinfo` | `AsyncUpdateUinfoReq.java` | `AsyncUpdateUinfoRes.java` | `?` |
| BatchBindVipAccount | `uinfo.api.uinfo.batch_bind_vip_account` | `BatchBindVipAccountReq.java` | `BatchBindVipAccountRes.java` | `?` |
| BindVipAccount | `uinfo.api.uinfo.bind_vip_account` | `BindVipAccountReq.java` | `BindVipAccountRes.java` | `?` |
| CheckUinfoFieldValid | `uinfo.api.uinfo.check_uinfo_field_valid` | `CheckUinfoFieldValidReq.java` | `CheckUinfoFieldValidRes.java` | `?` |
| CreateUinfo | `uinfo.api.uinfo.create_uinfo` | `CreateUinfoReq.java` | `CreateUinfoRes.java` | `?` |
| FreeAvatarLimit | `uinfo.api.uinfo.free_avatar_limit` | `FreeAvatarLimitReq.java` | `FreeAvatarLimitRes.java` | `?` |
| FreeWordLimit | `uinfo.api.uinfo.free_word_limit` | `FreeWordLimitReq.java` | `FreeWordLimitRes.java` | `?` |
| GetAnonymousUinfoByVer | `uinfo.api.uinfo.get_anonymous_uinfo_by_ver` | `GetAnonymousUinfoByVerReq.java` | `GetAnonymousUinfoByVerRes.java` | `?` |
| GetChangeCountry | `uinfo.api.uinfo.get_change_country` | `GetChangeCountryReq.java` | `GetChangeCountryRes.java` | `?` |
| GetCountry | `uinfo.api.uinfo.get_country` | `GetCountryReq.java` | `GetCountryRes.java` | `?` |
| GetShareUinfoByUIDVer | `uinfo.api.uinfo.get_share_uinfo_by_uid_ver` | `GetShareUinfoByUIDVerReq.java` | `GetShareUinfoByUIDVerRes.java` | `?` |
| GetShareUinfoByVIDVer | `uinfo.api.uinfo.get_share_uinfo_by_vid_ver` | `GetShareUinfoByVIDVerReq.java` | `GetShareUinfoByVIDVerRes.java` | `?` |
| GetUinfoByVer | `uinfo.api.uinfo.get_uinfo_by_ver` | `GetUinfoByVerReq.java` | `GetUinfoByVerRes.java` | `?` |
| GetUinfoByVidVer | `uinfo.api.uinfo.get_uinfo_by_vid_ver` | `GetUinfoByVidVerReq.java` | `GetUinfoByVidVerRes.java` | `?` |
| MQReportAvatar | `uinfo.api.uinfo.mq_report_avatar` | `MQReportAvatarReq.java` | `MQReportAvatarRes.java` | `?` |
| SetAvatarLimit | `uinfo.api.uinfo.set_avatar_limit` | `SetAvatarLimitReq.java` | `SetAvatarLimitRes.java` | `?` |
| SetCertification | `uinfo.api.uinfo.set_certification` | `SetCertificationReq.java` | `SetCertificationRes.java` | `?` |
| SetCountry | `uinfo.api.uinfo.set_country` | `SetCountryReq.java` | `SetCountryRes.java` | `?` |
| SetDefaultUinfo | `uinfo.api.uinfo.set_default_uinfo` | `SetDefaultUinfoReq.java` | `SetDefaultUinfoRes.java` | `?` |
| SetLabel | `uinfo.api.uinfo.set_label` | `SetLabelReq.java` | `SetLabelRes.java` | `?` |
| SetUInfo | `uinfo.api.uinfo.set_u_info` | `SetUInfoReq.java` | `SetUInfoRes.java` | `?` |
| SetWordLimit | `uinfo.api.uinfo.set_word_limit` | `SetWordLimitReq.java` | `SetWordLimitRes.java` | `?` |
| UpdateAvatar | `uinfo.api.uinfo.update_avatar` | `UpdateAvatarReq.java` | `UpdateAvatarRes.java` | `?` |
| UpdateUinfo | `uinfo.api.uinfo.update_uinfo` | `UpdateUinfoReq.java` | `UpdateUinfoRes.java` | `?` |

- `AsyncUpdateUinfoReq` — `info` (1, UserInfo), `selector` (2, UserInfo)
- `AsyncUpdateUinfoRes` — `result` (1, Result), `info` (2, UserInfo), `reason` (3, ReasonInfo)
- `BatchBindVipAccountReq` — `accountes` (1, VipAccountInfo[])
- `BatchBindVipAccountRes` — `result` (1, Result), `fail_accountes` (2, VipAccountInfo[]), `success_accountes` (3, VipAccountInfo[])
- `BindVipAccountReq` — `uid` (1, int64), `vid` (2, int64), `vlv` (3, int64)
- `BindVipAccountRes` — `result` (1, Result), `recycle_vid` (2, int64), `recycle_vlv` (3, int64)
- `CheckUinfoFieldValidReq` — `info` (1, UserInfo), `selector` (2, UserInfo)
- `CheckUinfoFieldValidRes` — `result` (1, Result)
- `CreateUinfoReq` — `uid` (1, int64), `create_time` (2, int64), `device` (3, string), `os_type` (4, string), `app_ver` (5, string), `app_name` (6, string), `country` (7, string), `type` (8, int64), `dev_type` (9, string), `reg_source` (10, int64), `lang` (11, string), `country_selected_by_user` (12, int32), `location_country` (13, string)
- `CreateUinfoRes` — `result` (1, Result), `info` (2, UserInfo)
- `FreeAvatarLimitReq` — `uids` (1, int64[])
- `FreeAvatarLimitRes` — `result` (1, Result)
- `FreeWordLimitReq` — `uids` (1, int64[])
- `FreeWordLimitRes` — `result` (1, Result)
- `GetAnonymousUinfoByVerReq` — `uids` (1, UIDVer[]), `selector` (2, UserInfo), `consistency` (3, int32)
- `GetAnonymousUinfoByVerRes` — `result` (1, Result), `infos` (2, UserInfo[])
- `GetChangeCountryRes` — `result` (1, Result), `user_countrys` (2, UserCountry[])
- `GetCountryReq` — `uids` (1, int64[])
- `GetCountryRes` — `result` (1, Result), `user_countrys` (2, UserCountry[])
- `GetShareUinfoByUIDVerReq` — `uids` (1, UIDVer[])
- `GetShareUinfoByUIDVerRes` — `result` (1, Result), `infos` (2, UserInfo[])
- `GetShareUinfoByVIDVerReq` — `vids` (1, VIDVer[]), `appname` (2, string)
- `GetShareUinfoByVIDVerRes` — `result` (1, Result), `infos` (2, UserInfo[])
- `GetUinfoByVerReq` — `uids` (1, UIDVer[]), `fields` (2, string[]), `extra_fields` (3, string[]), `selector` (4, UserInfo), `consistency` (5, int32)
- `GetUinfoByVerRes` — `result` (1, Result), `infos` (2, UserInfo[])
- `GetUinfoByVidVerReq` — `vids` (1, VIDVer[]), `selector` (2, UserInfo), `appname` (3, string), `appid` (4, int64)
- `GetUinfoByVidVerRes` — `result` (1, Result), `infos` (2, UserInfo[])
- `MQReportAvatarReq` — `uid` (1, int64), `url` (2, string), `reason` (3, string), `status` (4, string)
- `MQReportAvatarRes` — `result` (1, Result)
- `SetAvatarLimitReq` — `uids` (1, int64[]), `ttl` (2, int64)
- `SetAvatarLimitRes` — `result` (1, Result)
- `SetCertificationReq` — `uid` (1, int64), `ids` (2, int64[])
- `SetCertificationRes` — `result` (1, Result)
- `SetCountryReq` — `uids` (1, int64[]), `country` (2, string)
- `SetCountryRes` — `result` (1, Result)
- `SetDefaultUinfoReq` — `uid` (1, int64), `is_nick` (2, bool), `is_sign` (3, bool), `is_hometown` (4, bool), `is_avatar` (5, bool), `is_dynamic_avatar` (6, bool)
- `SetDefaultUinfoRes` — `result` (1, Result)
- `SetLabelReq` — `label_ids` (2, int32[])
- `SetLabelRes` — `result` (1, Result)
- `SetUInfoReq` — `info` (1, UserInfo), `selector` (2, UserInfo)
- `SetUInfoRes` — `result` (1, Result), `info` (2, UserInfo), `reason` (3, ReasonInfo)
- `SetWordLimitReq` — `uids` (1, int64[]), `ttl` (2, int64)
- `SetWordLimitRes` — `result` (1, Result)
- `UpdateAvatarReq` — `url` (1, string)
- `UpdateAvatarRes` — `result` (1, Result), `url` (2, string)
- `UpdateUinfoReq` — `info` (1, UserInfo), `selector` (2, UserInfo)
- `UpdateUinfoRes` — `result` (1, Result), `info` (2, UserInfo), `reason` (3, ReasonInfo)

## Known evidence

profiles by uid (`Uinfo.GetUinfoByVer`) used by the card; **proven**.

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
