# Area `oss`

[← index](INDEX.md)

**10** classes under `sources/net/ihago/oss` · **1** services · **3** routes.

## Services

| Service | Module | Routes |
| --- | --- | --- |
| `net.ihago.oss.api.upload` | Upload | 3 |

## Routes and messages

### `net.ihago.oss.api.upload` — Upload

| Método | Chave | Request | Response | Status |
| --- | --- | --- | --- | --- |
| BlobInfoFromURL | `oss.api.upload.blob_info_from_url` | `BlobInfoFromURLReq.java` | `BlobInfoFromURLRsp.java` | `?` |
| UploadToken | `oss.api.upload.upload_token` | `UploadTokenReq.java` | `UploadTokenRsp.java` | `?` |
| UploadTokenForApp | `oss.api.upload.upload_token_for_app` | `UploadTokenForAppReq.java` | `UploadTokenForAppRsp.java` | `?` |

- `BlobInfoFromURLReq` — `url` (1, string)
- `BlobInfoFromURLRsp` — `result` (1, Result), `provider` (2, int32), `reg_country_code` (3, string), `cdn_access_domain` (9, string), `blob_prefix` (10, string), `local_file_path` (11, string)
- `UploadTokenReq` — `provider` (1, int32), `reg_country_code` (2, string), `local_file_path` (3, string), `content_type` (4, string), `method` (5, string)
- `UploadTokenRsp` — `result` (1, Result), `token_info` (3, TokenInfo), `backup_token_info` (4, TokenInfo)
- `UploadTokenForAppReq` — `provider` (1, int32), `reg_country_code` (2, string), `local_file_path` (3, string), `content_type` (4, string), `method` (5, string), `appid` (6, string)
- `UploadTokenForAppRsp` — `result` (1, Result), `token_info` (3, TokenInfo), `backup_token_info` (4, TokenInfo)

## Known evidence

—

## What is missing

- No real call from this area is recorded yet; every route is `?` on the coverage page.
