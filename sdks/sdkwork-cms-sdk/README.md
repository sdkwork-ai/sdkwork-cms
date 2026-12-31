# sdkwork-cms-sdk

Public/open SDK family for SDKWork CMS.

| Field | Value |
| --- | --- |
| SDK family | `sdkwork-cms-sdk` |
| API authority | `sdkwork-cms.open` |
| API prefix | `/cms/v3/api` |
| Audience | External integrations and public/domain clients |
| Auth mode | API key |

SDK generation notes:
- Materialize `openapi/sdkwork-cms-open-api.openapi.json` from `apis/open-api/content/cms-open-api.openapi.json`.
- Run canonical `sdkgen --standard-profile sdkwork-v3`.
- Do not hand-edit `generated/server-openapi`.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=545eae4723b834474cbed15d83a44830d33d3de965e238d11a79b35819f6929c template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork CMS Open API SDK |
| SDK family | `sdkwork-cms-sdk` |
| SDK owner | `sdkwork-cms` |
| API authority | `sdkwork-cms.open` |
| Surface | `open-api` |
| API prefix | `/cms/v3/api` |
| Protocol | `http-openapi` |
| Auth | api-key |
| Primary client | `CmsClient` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `cms.entries` | `list` | `GET /cms/v3/api/entries` | api-key | `cms.entries.list` | List published CMS entries |
| `cms.entries` | `retrieve` | `GET /cms/v3/api/entries/{entryId}` | api-key | `cms.entries.retrieve` | Retrieve a published CMS entry |
| `cms.entries` | `retrieve` | `GET /cms/v3/api/entries:resolve` | api-key | `cms.entries.retrieve` | Resolve a published CMS entry by slug |
| `cms.pages` | `retrieve` | `GET /cms/v3/api/pages:resolve` | api-key | `cms.pages.retrieve` | Resolve a published CMS page by path |
| `cms.feeds.items` | `list` | `GET /cms/v3/api/feeds/{feedCode}/items` | api-key | `cms.feeds.items.list` | List published CMS feed items |

### Language Packages

No language package is declared in `sdk-manifest.json`.

### Dependency SDKs

No dependency SDKs declared (`sdkDependencies: []`).

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [cms-sdk-integration/SKILL.md](skills/cms-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))

### Regenerate And Verify

Run from the repository root:

```bash
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
