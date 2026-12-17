
-- ============================================================
-- TASK 5: ANALYTICAL SQL QUERIES
-- Database: akiba_knowledge_base
-- ============================================================


-- QUERY 1: Retrieve all documents with their authors and categories.
-- Purpose: Display a complete document directory.

SELECT
    d.id,
    d.title,
    u.name AS author,
    c.name AS category,
    d.created_at
FROM documents AS d
INNER JOIN users AS u
    ON d.user_id = u.id
INNER JOIN categories AS c
    ON d.category_id = c.id
ORDER BY d.id;


-- QUERY 2: Count the documents in each category.
-- Purpose: Identify which technical areas contain the most content.
-- LEFT JOIN also includes categories that have zero documents.

SELECT
    c.name AS category,
    COUNT(d.id) AS total_documents
FROM categories AS c
LEFT JOIN documents AS d
    ON c.id = d.category_id
GROUP BY c.id, c.name
ORDER BY total_documents DESC, c.name;


-- QUERY 3: Find the most frequently used tags.
-- Purpose: Identify popular technical topics across the platform.

SELECT
    t.name AS tag,
    COUNT(dt.document_id) AS total_documents
FROM tags AS t
INNER JOIN document_tags AS dt
    ON t.id = dt.tag_id
GROUP BY t.id, t.name
ORDER BY total_documents DESC, t.name
LIMIT 10;


-- QUERY 4: Find the number of documents published by each contributor.
-- Purpose: Understand contributor activity.
-- LEFT JOIN includes users who have not published any documents.

SELECT
    u.name AS contributor,
    u.email,
    COUNT(d.id) AS total_documents
FROM users AS u
LEFT JOIN documents AS d
    ON u.id = d.user_id
GROUP BY u.id, u.name, u.email
ORDER BY total_documents DESC, u.name;


-- QUERY 5: Find categories containing at least two documents.
-- Purpose: Identify technical categories with a meaningful content collection.
-- HAVING filters groups after aggregation.

SELECT
    c.name AS category,
    COUNT(d.id) AS total_documents
FROM categories AS c
INNER JOIN documents AS d
    ON c.id = d.category_id
GROUP BY c.id, c.name
HAVING COUNT(d.id) >= 2
ORDER BY total_documents DESC, c.name;
