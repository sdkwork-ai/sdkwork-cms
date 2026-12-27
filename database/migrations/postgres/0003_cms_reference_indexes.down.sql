-- sdkwork:migration
-- id: 0003_cms_reference_indexes
-- engine: postgres
-- module: cms
-- purpose: Revert the reference/FK supporting indexes.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (DROP INDEX CONCURRENTLY does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min

SET lock_timeout = '5s';
SET statement_timeout = '60min';

DROP INDEX CONCURRENTLY IF EXISTS idx_cms_channel_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_content_type_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_content_field_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_content_field_content_type_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_taxonomy_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_taxonomy_term_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_taxonomy_term_taxonomy_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_taxonomy_term_parent_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_content_type_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_channel_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_body_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_field_value_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_field_value_field_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_version_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_media_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_media_entry_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_media_field_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_term_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_term_taxonomy_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_entry_term_term_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_page_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_page_channel_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_page_parent_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_page_block_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_page_block_page_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_page_block_parent_block_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_publish_snapshot_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_publish_snapshot_channel_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_channel_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_rule_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_rule_feed_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_rule_content_type_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_rule_taxonomy_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_rule_taxonomy_term_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_item_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_item_feed_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_item_entry_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_item_page_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_snapshot_site_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_snapshot_feed_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_cms_feed_snapshot_publish_snapshot_id;
