-- Session 4 Assignment: Index Evaluation using EXPLAIN ANALYZE

-- Insert 10,000 synthetic books so the query planner evaluates real table scan vs index scan
INSERT INTO books (title, isbn, author_id, genre_id, published_year, copies_total, copies_available, available)
SELECT
    'Synthetic Book #' || gs,
    '999-' || LPAD(gs::TEXT, 10, '0'),
    (SELECT id FROM authors ORDER BY name LIMIT 1),
    (SELECT id FROM genres ORDER BY name LIMIT 1 OFFSET (gs % 4)),
    1990 + (gs % 35),
    5,
    (gs % 6),
    (gs % 6) > 0
FROM generate_series(1, 10000) AS gs;

ANALYZE books;

-- ============================================================
-- BEFORE INDEX: Query books by published_year and available
-- ============================================================
DROP INDEX IF EXISTS idx_books_year_available;

EXPLAIN ANALYZE
SELECT id, title, isbn, published_year, copies_available
FROM books
WHERE published_year = 2020
  AND available = TRUE;

-- ============================================================
-- CREATE COMPOSITE INDEX
-- ============================================================
CREATE INDEX idx_books_year_available
ON books (published_year, available);

ANALYZE books;

-- ============================================================
-- AFTER INDEX: Re-run the exact same query
-- ============================================================
EXPLAIN ANALYZE
SELECT id, title, isbn, published_year, copies_available
FROM books
WHERE published_year = 2020
  AND available = TRUE;
