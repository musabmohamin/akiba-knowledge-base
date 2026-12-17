
-- ============================================================
-- TECH KNOWLEDGE HUB
-- TASK 6: DATABASE INDEXING
-- ============================================================

-- INDEX 1:
-- Improves lookups and joins using tag_id in document_tags.
-- The composite primary key starts with document_id,
-- so this index supports searches by tag_id.

CREATE INDEX IF NOT EXISTS idx_document_tags_tag_id
ON document_tags(tag_id);
