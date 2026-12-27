-- sdkwork:migration
-- id: 0003_cms_reference_indexes
-- engine: postgres
-- module: cms
-- purpose: Add leading supporting indexes for foreign-key/reference columns
--   (DATABASE_SPEC.md section 10.1, DB180) so parent mutations and joins do not
--   scan child tables.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (concurrent builds; does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min
--
-- Run each statement outside a transaction (CREATE INDEX CONCURRENTLY is
-- rejected inside one). An interrupted build may leave an invalid index; drop
-- that exact invalid index and rerun.

SET lock_timeout = '5s';
SET statement_timeout = '60min';

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_channel_site_id
    ON cms_channel (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_content_type_site_id
    ON cms_content_type (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_content_field_site_id
    ON cms_content_field (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_content_field_content_type_id
    ON cms_content_field (content_type_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_taxonomy_site_id
    ON cms_taxonomy (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_taxonomy_term_site_id
    ON cms_taxonomy_term (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_taxonomy_term_taxonomy_id
    ON cms_taxonomy_term (taxonomy_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_taxonomy_term_parent_id
    ON cms_taxonomy_term (parent_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_site_id
    ON cms_entry (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_content_type_id
    ON cms_entry (content_type_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_channel_id
    ON cms_entry (channel_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_body_site_id
    ON cms_entry_body (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_field_value_site_id
    ON cms_entry_field_value (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_field_value_field_id
    ON cms_entry_field_value (field_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_version_site_id
    ON cms_entry_version (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_media_site_id
    ON cms_entry_media (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_media_entry_id
    ON cms_entry_media (entry_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_media_field_id
    ON cms_entry_media (field_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_term_site_id
    ON cms_entry_term (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_term_taxonomy_id
    ON cms_entry_term (taxonomy_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_entry_term_term_id
    ON cms_entry_term (term_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_page_site_id
    ON cms_page (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_page_channel_id
    ON cms_page (channel_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_page_parent_id
    ON cms_page (parent_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_page_block_site_id
    ON cms_page_block (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_page_block_page_id
    ON cms_page_block (page_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_page_block_parent_block_id
    ON cms_page_block (parent_block_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_publish_snapshot_site_id
    ON cms_publish_snapshot (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_publish_snapshot_channel_id
    ON cms_publish_snapshot (channel_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_site_id
    ON cms_feed (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_channel_id
    ON cms_feed (channel_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_rule_site_id
    ON cms_feed_rule (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_rule_feed_id
    ON cms_feed_rule (feed_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_rule_content_type_id
    ON cms_feed_rule (content_type_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_rule_taxonomy_id
    ON cms_feed_rule (taxonomy_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_rule_taxonomy_term_id
    ON cms_feed_rule (taxonomy_term_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_item_site_id
    ON cms_feed_item (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_item_feed_id
    ON cms_feed_item (feed_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_item_entry_id
    ON cms_feed_item (entry_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_item_page_id
    ON cms_feed_item (page_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_snapshot_site_id
    ON cms_feed_snapshot (site_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_snapshot_feed_id
    ON cms_feed_snapshot (feed_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_cms_feed_snapshot_publish_snapshot_id
    ON cms_feed_snapshot (publish_snapshot_id);
