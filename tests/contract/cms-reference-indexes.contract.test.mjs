#!/usr/bin/env node
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../..');
const baseline = readFileSync(path.join(ROOT, 'database/ddl/baseline/postgres/0001_cms_baseline.sql'), 'utf8');
const up = readFileSync(path.join(ROOT, 'database/migrations/postgres/0003_cms_reference_indexes.up.sql'), 'utf8');
const down = readFileSync(path.join(ROOT, 'database/migrations/postgres/0003_cms_reference_indexes.down.sql'), 'utf8');
const expected = ["idx_cms_channel_site_id","idx_cms_content_type_site_id","idx_cms_content_field_site_id","idx_cms_content_field_content_type_id","idx_cms_taxonomy_site_id","idx_cms_taxonomy_term_site_id","idx_cms_taxonomy_term_taxonomy_id","idx_cms_taxonomy_term_parent_id","idx_cms_entry_site_id","idx_cms_entry_content_type_id","idx_cms_entry_channel_id","idx_cms_entry_body_site_id","idx_cms_entry_field_value_site_id","idx_cms_entry_field_value_field_id","idx_cms_entry_version_site_id","idx_cms_entry_media_site_id","idx_cms_entry_media_entry_id","idx_cms_entry_media_field_id","idx_cms_entry_term_site_id","idx_cms_entry_term_taxonomy_id","idx_cms_entry_term_term_id","idx_cms_page_site_id","idx_cms_page_channel_id","idx_cms_page_parent_id","idx_cms_page_block_site_id","idx_cms_page_block_page_id","idx_cms_page_block_parent_block_id","idx_cms_publish_snapshot_site_id","idx_cms_publish_snapshot_channel_id","idx_cms_feed_site_id","idx_cms_feed_channel_id","idx_cms_feed_rule_site_id","idx_cms_feed_rule_feed_id","idx_cms_feed_rule_content_type_id","idx_cms_feed_rule_taxonomy_id","idx_cms_feed_rule_taxonomy_term_id","idx_cms_feed_item_site_id","idx_cms_feed_item_feed_id","idx_cms_feed_item_entry_id","idx_cms_feed_item_page_id","idx_cms_feed_snapshot_site_id","idx_cms_feed_snapshot_feed_id","idx_cms_feed_snapshot_publish_snapshot_id"];
for (const name of expected) {
  assert.ok(name.length <= 63, `index name too long: ${name}`);
  assert.ok(baseline.includes(`CREATE INDEX IF NOT EXISTS ${name}`), `baseline missing ${name}`);
  assert.ok(up.includes(`CREATE INDEX CONCURRENTLY IF NOT EXISTS ${name}`), `up missing ${name}`);
  assert.ok(down.includes(`DROP INDEX CONCURRENTLY IF EXISTS ${name}`), `down missing ${name}`);
}
process.stdout.write('cms-reference-indexes.contract.test.mjs passed (' + expected.length + ' indexes)\n');
