# sdkwork-cms-app-sdk

App SDK family for SDKWork CMS delivery APIs.

| Field | Value |
| --- | --- |
| SDK family | `sdkwork-cms-app-sdk` |
| API authority | `sdkwork-cms.app` |
| API prefix | `/app/v3/api/cms` |
| Audience | App, H5, mini program, desktop, and user-facing delivery clients |
| Auth mode | Anonymous for public delivery; future dual-token for preview/private delivery |

SDK generation notes:
- Materialize `openapi/sdkwork-cms-app-api.openapi.json` from `apis/app-api/content/cms-app-api.openapi.json`.
- Run canonical `sdkgen --standard-profile sdkwork-v3`.
- Keep IAM login/session APIs in appbase SDK, not this SDK family.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=d53316c626f9233c2f310087525f9b5f783ae1a466534b47830efbb6b83b7738 template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork CMS App API SDK |
| SDK family | `sdkwork-cms-app-sdk` |
| SDK owner | `sdkwork-cms` |
| API authority | `sdkwork-cms.app` |
| Surface | `app-api` |
| API prefix | `/app/v3/api/cms` |
| Protocol | `http-openapi` |
| Auth | anonymous, dual-token |
| Primary client | `CmsAppClient` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `cms.delivery.bootstrap` | `retrieve` | `GET /app/v3/api/cms/sites/{siteCode}/bootstrap` | anonymous | `cms.delivery.bootstrap.retrieve` | Retrieve CMS delivery bootstrap for a site |
| `cms.delivery.entries` | `retrieve` | `GET /app/v3/api/cms/sites/{siteCode}/entries:resolve` | anonymous | `cms.delivery.entries.retrieve` | Resolve a published CMS entry by slug for app delivery |
| `cms.delivery.entries` | `retrieve` | `GET /app/v3/api/cms/entries/{entryId}` | anonymous | `cms.delivery.entries.retrieve` | Retrieve a published CMS entry for app delivery |
| `cms.delivery.pages` | `retrieve` | `GET /app/v3/api/cms/sites/{siteCode}/pages:resolve` | anonymous | `cms.delivery.pages.retrieve` | Resolve a CMS page by path for app delivery |
| `cms.delivery.feeds.items` | `list` | `GET /app/v3/api/cms/sites/{siteCode}/feeds/{feedCode}/items` | anonymous | `cms.delivery.feeds.items.list` | List CMS feed items for app delivery |
| `cms.favorites` | `list` | `GET /app/v3/api/cms/favorites` | dual-token | `cms.favorites.list` | List the current user favorites with type filter, cursor pagination, and search |
| `cms.favorites` | `create` | `POST /app/v3/api/cms/favorites` | dual-token | `cms.favorites.create` | Create or refresh a user favorite for a content object |
| `cms.favorites` | `delete` | `DELETE /app/v3/api/cms/favorites/{favoriteId}` | dual-token | `cms.favorites.delete` | Delete a user favorite |

### Language Packages

No language package is declared in `sdk-manifest.json`.

### Dependency SDKs

| Dependency workspace | Role | API authority | API prefix | Packages |
| --- | --- | --- | --- | --- |
| `sdkwork-iam-app-sdk` | iam-login-context | `sdkwork-iam-app-api` | `/app/v3/api` | - |
| `../sdkwork-drive/sdks/sdkwork-drive-app-sdk` | media-upload | `-` | `/app/v3/api` | - |

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [cms-app-sdk-integration/SKILL.md](skills/cms-app-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))

### Regenerate And Verify

Run from the repository root:

```bash
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
