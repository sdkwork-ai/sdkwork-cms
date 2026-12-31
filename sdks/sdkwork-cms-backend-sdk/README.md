# sdkwork-cms-backend-sdk

Backend SDK family for SDKWork CMS management APIs.

| Field | Value |
| --- | --- |
| SDK family | `sdkwork-cms-backend-sdk` |
| API authority | `sdkwork-cms.backend` |
| API prefix | `/backend/v3/api/cms` |
| Audience | Backend-admin UI, operators, automation, and trusted backend clients |
| Auth mode | Dual-token |

SDK generation notes:
- Materialize `openapi/sdkwork-cms-backend-api.openapi.json` from `apis/backend-api/content/cms-backend-api.openapi.json`.
- Run canonical `sdkgen --standard-profile sdkwork-v3`.
- Keep backend IAM management in appbase backend SDK, not copied into CMS.

<!-- sdkwork:sdk-docs:start -->
<!-- sdkwork-docs:hash=c9ac17eceb27fee626e9ff1ab6b15e000584d059ffb390adc124b83d99fa2687 template=1 -->
## SDK Capability Reference (Generated)

> Generated from `sdk-manifest.json`, `specs/component.spec.json`, and the family OpenAPI contract by `sdkwork-specs/tools/sync-sdk-docs.mjs`. Do not edit this block by hand; run the sync command after regenerating the SDK.

### Contract

| Fact | Value |
| --- | --- |
| Title | SDKWork CMS Backend API SDK |
| SDK family | `sdkwork-cms-backend-sdk` |
| SDK owner | `sdkwork-cms` |
| API authority | `sdkwork-cms.backend` |
| Surface | `backend-api` |
| API prefix | `/backend/v3/api/cms` |
| Protocol | `http-openapi` |
| Auth | dual-token |
| Primary client | `CmsBackendClient` |
| License | `AGPL-3.0-or-later` |

### Resource Operations

| Resource | Action | HTTP | Auth | Call path | Summary |
| --- | --- | --- | --- | --- | --- |
| `cms.sites` | `list` | `GET /backend/v3/api/cms/sites` | dual-token | `cms.sites.list` | List CMS sites |
| `cms.sites` | `create` | `POST /backend/v3/api/cms/sites` | dual-token | `cms.sites.create` | Create CMS site |
| `cms.sites` | `retrieve` | `GET /backend/v3/api/cms/sites/{siteId}` | dual-token | `cms.sites.retrieve` | Retrieve CMS site |
| `cms.sites` | `update` | `PATCH /backend/v3/api/cms/sites/{siteId}` | dual-token | `cms.sites.update` | Update CMS site |
| `cms.sites` | `delete` | `DELETE /backend/v3/api/cms/sites/{siteId}` | dual-token | `cms.sites.delete` | Delete CMS site |
| `cms.channels` | `list` | `GET /backend/v3/api/cms/sites/{siteId}/channels` | dual-token | `cms.channels.list` | List CMS channels |
| `cms.channels` | `create` | `POST /backend/v3/api/cms/sites/{siteId}/channels` | dual-token | `cms.channels.create` | Create CMS channel |
| `cms.channels` | `update` | `PATCH /backend/v3/api/cms/channels/{channelId}` | dual-token | `cms.channels.update` | Update CMS channel |
| `cms.channels` | `delete` | `DELETE /backend/v3/api/cms/channels/{channelId}` | dual-token | `cms.channels.delete` | Delete CMS channel |
| `cms.contentTypes` | `list` | `GET /backend/v3/api/cms/sites/{siteId}/content_types` | dual-token | `cms.contentTypes.list` | List CMS content types |
| `cms.contentTypes` | `create` | `POST /backend/v3/api/cms/sites/{siteId}/content_types` | dual-token | `cms.contentTypes.create` | Create CMS content type |
| `cms.contentTypes` | `retrieve` | `GET /backend/v3/api/cms/content_types/{contentTypeId}` | dual-token | `cms.contentTypes.retrieve` | Retrieve CMS content type |
| `cms.contentTypes` | `update` | `PATCH /backend/v3/api/cms/content_types/{contentTypeId}` | dual-token | `cms.contentTypes.update` | Update CMS content type |
| `cms.contentTypes` | `delete` | `DELETE /backend/v3/api/cms/content_types/{contentTypeId}` | dual-token | `cms.contentTypes.delete` | Delete CMS content type |
| `cms.contentFields` | `list` | `GET /backend/v3/api/cms/content_types/{contentTypeId}/fields` | dual-token | `cms.contentFields.list` | List CMS content fields |
| `cms.contentFields` | `create` | `POST /backend/v3/api/cms/content_types/{contentTypeId}/fields` | dual-token | `cms.contentFields.create` | Create CMS content field |
| `cms.contentFields` | `update` | `PATCH /backend/v3/api/cms/content_fields/{fieldId}` | dual-token | `cms.contentFields.update` | Update CMS content field |
| `cms.contentFields` | `delete` | `DELETE /backend/v3/api/cms/content_fields/{fieldId}` | dual-token | `cms.contentFields.delete` | Delete CMS content field |
| `cms.taxonomies` | `list` | `GET /backend/v3/api/cms/sites/{siteId}/taxonomies` | dual-token | `cms.taxonomies.list` | List CMS taxonomies |
| `cms.taxonomies` | `create` | `POST /backend/v3/api/cms/sites/{siteId}/taxonomies` | dual-token | `cms.taxonomies.create` | Create CMS taxonomy |
| `cms.taxonomies` | `update` | `PATCH /backend/v3/api/cms/taxonomies/{taxonomyId}` | dual-token | `cms.taxonomies.update` | Update CMS taxonomy |
| `cms.taxonomies` | `delete` | `DELETE /backend/v3/api/cms/taxonomies/{taxonomyId}` | dual-token | `cms.taxonomies.delete` | Delete CMS taxonomy |
| `cms.taxonomyTerms` | `list` | `GET /backend/v3/api/cms/taxonomies/{taxonomyId}/terms` | dual-token | `cms.taxonomyTerms.list` | List CMS taxonomy terms |
| `cms.taxonomyTerms` | `create` | `POST /backend/v3/api/cms/taxonomies/{taxonomyId}/terms` | dual-token | `cms.taxonomyTerms.create` | Create CMS taxonomy term |
| `cms.taxonomyTerms` | `update` | `PATCH /backend/v3/api/cms/taxonomy_terms/{termId}` | dual-token | `cms.taxonomyTerms.update` | Update CMS taxonomy term |
| `cms.taxonomyTerms` | `delete` | `DELETE /backend/v3/api/cms/taxonomy_terms/{termId}` | dual-token | `cms.taxonomyTerms.delete` | Delete CMS taxonomy term |
| `cms.entries.management` | `list` | `GET /backend/v3/api/cms/entries` | dual-token | `cms.entries.management.list` | List CMS entries for management |
| `cms.entries` | `create` | `POST /backend/v3/api/cms/entries` | dual-token | `cms.entries.create` | Create CMS entry |
| `cms.entries.management` | `retrieve` | `GET /backend/v3/api/cms/entries/{entryId}` | dual-token | `cms.entries.management.retrieve` | Retrieve CMS entry for management |
| `cms.entries` | `update` | `PATCH /backend/v3/api/cms/entries/{entryId}` | dual-token | `cms.entries.update` | Update CMS entry |
| `cms.entries` | `delete` | `DELETE /backend/v3/api/cms/entries/{entryId}` | dual-token | `cms.entries.delete` | Delete CMS entry |
| `cms.entries.body` | `update` | `PUT /backend/v3/api/cms/entries/{entryId}/body` | dual-token | `cms.entries.body.update` | Update CMS entry body |
| `cms.entries.fields` | `update` | `PUT /backend/v3/api/cms/entries/{entryId}/fields` | dual-token | `cms.entries.fields.update` | Replace CMS entry field values |
| `cms.entries.media` | `list` | `GET /backend/v3/api/cms/entries/{entryId}/media` | dual-token | `cms.entries.media.list` | List CMS entry media |
| `cms.entries.media` | `create` | `POST /backend/v3/api/cms/entries/{entryId}/media` | dual-token | `cms.entries.media.create` | Attach Drive-backed media to CMS entry |
| `cms.entries.media` | `delete` | `DELETE /backend/v3/api/cms/entries/{entryId}/media/{mediaId}` | dual-token | `cms.entries.media.delete` | Detach CMS entry media |
| `cms.entries.terms` | `update` | `PUT /backend/v3/api/cms/entries/{entryId}/terms` | dual-token | `cms.entries.terms.update` | Replace CMS entry taxonomy terms |
| `cms.entries.versions` | `list` | `GET /backend/v3/api/cms/entries/{entryId}/versions` | dual-token | `cms.entries.versions.list` | List CMS entry versions |
| `cms.entries` | `publish` | `POST /backend/v3/api/cms/entries/{entryId}:publish` | dual-token | `cms.entries.publish` | Publish CMS entry |
| `cms.entries` | `unpublish` | `POST /backend/v3/api/cms/entries/{entryId}:unpublish` | dual-token | `cms.entries.unpublish` | Unpublish CMS entry |
| `cms.entries` | `rollback` | `POST /backend/v3/api/cms/entries/{entryId}:rollback` | dual-token | `cms.entries.rollback` | Rollback CMS entry |
| `cms.entries` | `schedule` | `POST /backend/v3/api/cms/entries/{entryId}:schedule` | dual-token | `cms.entries.schedule` | Schedule CMS entry publication |
| `cms.pages.management` | `list` | `GET /backend/v3/api/cms/pages` | dual-token | `cms.pages.management.list` | List CMS pages for management |
| `cms.pages` | `create` | `POST /backend/v3/api/cms/pages` | dual-token | `cms.pages.create` | Create CMS page |
| `cms.pages.management` | `retrieve` | `GET /backend/v3/api/cms/pages/{pageId}` | dual-token | `cms.pages.management.retrieve` | Retrieve CMS page for management |
| `cms.pages` | `update` | `PATCH /backend/v3/api/cms/pages/{pageId}` | dual-token | `cms.pages.update` | Update CMS page |
| `cms.pages` | `delete` | `DELETE /backend/v3/api/cms/pages/{pageId}` | dual-token | `cms.pages.delete` | Delete CMS page |
| `cms.pages.blocks` | `update` | `PUT /backend/v3/api/cms/pages/{pageId}/blocks` | dual-token | `cms.pages.blocks.update` | Replace CMS page blocks |
| `cms.pages` | `publish` | `POST /backend/v3/api/cms/pages/{pageId}:publish` | dual-token | `cms.pages.publish` | Publish CMS page |
| `cms.feeds.management` | `list` | `GET /backend/v3/api/cms/feeds` | dual-token | `cms.feeds.management.list` | List CMS feeds for management |
| `cms.feeds` | `create` | `POST /backend/v3/api/cms/feeds` | dual-token | `cms.feeds.create` | Create CMS feed |
| `cms.feeds.management` | `retrieve` | `GET /backend/v3/api/cms/feeds/{feedId}` | dual-token | `cms.feeds.management.retrieve` | Retrieve CMS feed for management |
| `cms.feeds` | `update` | `PATCH /backend/v3/api/cms/feeds/{feedId}` | dual-token | `cms.feeds.update` | Update CMS feed |
| `cms.feeds` | `delete` | `DELETE /backend/v3/api/cms/feeds/{feedId}` | dual-token | `cms.feeds.delete` | Delete CMS feed |
| `cms.feedRules` | `list` | `GET /backend/v3/api/cms/feeds/{feedId}/rules` | dual-token | `cms.feedRules.list` | List CMS feed rules |
| `cms.feedRules` | `create` | `POST /backend/v3/api/cms/feeds/{feedId}/rules` | dual-token | `cms.feedRules.create` | Create CMS feed rule |
| `cms.feedRules` | `update` | `PATCH /backend/v3/api/cms/feed_rules/{ruleId}` | dual-token | `cms.feedRules.update` | Update CMS feed rule |
| `cms.feedRules` | `delete` | `DELETE /backend/v3/api/cms/feed_rules/{ruleId}` | dual-token | `cms.feedRules.delete` | Delete CMS feed rule |
| `cms.feedItems` | `list` | `GET /backend/v3/api/cms/feeds/{feedId}/items` | dual-token | `cms.feedItems.list` | List CMS feed items |
| `cms.feedItems` | `update` | `PUT /backend/v3/api/cms/feeds/{feedId}/items` | dual-token | `cms.feedItems.update` | Upsert CMS feed items |
| `cms.feedItems` | `delete` | `DELETE /backend/v3/api/cms/feed_items/{itemId}` | dual-token | `cms.feedItems.delete` | Delete CMS feed item |
| `cms.feeds` | `publish` | `POST /backend/v3/api/cms/feeds/{feedId}:publish` | dual-token | `cms.feeds.publish` | Publish CMS feed |
| `cms.feeds.snapshots` | `retrieve` | `GET /backend/v3/api/cms/feeds/{feedId}/snapshots/{snapshotId}` | dual-token | `cms.feeds.snapshots.retrieve` | Retrieve CMS feed snapshot |
| `cms.auditLogs` | `list` | `GET /backend/v3/api/cms/audit_logs` | dual-token | `cms.auditLogs.list` | List CMS audit logs |
| `cms.outboxEvents` | `list` | `GET /backend/v3/api/cms/outbox_events` | dual-token | `cms.outboxEvents.list` | List CMS outbox events |
| `cms.outboxEvents` | `retry` | `POST /backend/v3/api/cms/outbox_events/{eventId}:retry` | dual-token | `cms.outboxEvents.retry` | Retry CMS outbox event |

### Language Packages

No language package is declared in `sdk-manifest.json`.

### Dependency SDKs

| Dependency workspace | Role | API authority | API prefix | Packages |
| --- | --- | --- | --- | --- |
| `sdkwork-iam-backend-sdk` | iam-admin-context | `sdkwork-iam-backend-api` | `/backend/v3/api` | - |
| `../sdkwork-drive/sdks/sdkwork-drive-backend-sdk` | media-governance | `-` | `/backend/v3/api` | - |
| `../sdkwork-search/sdks/sdkwork-search-backend-sdk` | search-rebuild-and-ranking | `-` | `/backend/v3/api` | - |

### Agent And Machine Entrypoints

- [AGENTS.md](AGENTS.md) — agent integration guide
- [sdk-capabilities.json](sdk-capabilities.json) — machine-readable capability index
- [cms-backend-sdk-integration/SKILL.md](skills/cms-backend-sdk-integration/SKILL.md) — integration skill (declared in [skills/README.md](skills/README.md))

### Regenerate And Verify

Run from the repository root:

```bash
node ../sdkwork-specs/tools/sync-sdk-docs.mjs --repo .
node ../sdkwork-specs/tools/check-sdk-docs-standard.mjs --repo .
```

### License

`AGPL-3.0-or-later` — see repository [LICENSE](../../LICENSE).
<!-- sdkwork:sdk-docs:end -->
