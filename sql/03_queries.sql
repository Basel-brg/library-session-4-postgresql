-- Session 4 Assignment: CRUD, JOIN, GROUP BY, and Pagination Queries

-- ============================================================
-- 1. CRUD OPERATIONS
-- ============================================================

-- CREATE: Insert a new book
INSERT INTO books (title, isbn, author_id, genre_id, published_year, copies_total, copies_available, available)
VALUES (
    'The Clean Coder',
    '978-0137081073',
    (SELECT id FROM authors WHERE name = 'Robert C. Martin'),
    (SELECT id FROM genres WHERE name = 'Software Engineering'),
    2011, 3, 3, TRUE
)
RETURNING id, title, isbn, published_year, available;

-- READ: Fetch the inserted book by ISBN
SELECT id, title, isbn, copies_total, copies_available, available
FROM books
WHERE isbn = '978-0137081073';

-- UPDATE: Update copies_available and availability
UPDATE books
SET copies_available = 2
WHERE isbn = '978-0137081073'
RETURNING id, title, copies_total, copies_available, available;

-- DELETE: Remove the test book
DELETE FROM books
WHERE isbn = '978-0137081073'
RETURNING id, title, isbn;

-- ============================================================
-- 2. JOIN QUERIES
-- ============================================================

-- List all books with their author name and genre name
SELECT
    b.title,
    a.name AS author_name,
    g.name AS genre_name,
    b.published_year,
    b.copies_available,
    b.available
FROM books b
INNER JOIN authors a ON b.author_id = a.id
INNER JOIN genres g ON b.genre_id = g.id
ORDER BY b.title ASC;

-- List active/overdue borrow records with book title and author
SELECT
    br.borrower_name,
    br.borrower_email,
    b.title AS book_title,
    a.name AS author_name,
    br.status,
    br.due_at
FROM borrow_records br
INNER JOIN books b ON br.book_id = b.id
INNER JOIN authors a ON b.author_id = a.id
WHERE br.status IN ('BORROWED', 'OVERDUE')
ORDER BY br.due_at ASC;

-- ============================================================
-- 3. GROUP BY & AGGREGATION QUERIES
-- ============================================================

-- Books count and total available copies per genre
SELECT
    g.name AS genre,
    COUNT(b.id) AS total_titles,
    COALESCE(SUM(b.copies_total), 0) AS total_copies,
    COALESCE(SUM(b.copies_available), 0) AS available_copies
FROM genres g
LEFT JOIN books b ON b.genre_id = g.id
GROUP BY g.id, g.name
ORDER BY total_titles DESC, g.name ASC;

-- Borrow activity per author
SELECT
    a.name AS author,
    COUNT(br.id) AS total_borrows
FROM authors a
LEFT JOIN books b ON b.author_id = a.id
LEFT JOIN borrow_records br ON br.book_id = b.id
GROUP BY a.id, a.name
HAVING COUNT(br.id) > 0
ORDER BY total_borrows DESC;

-- ============================================================
-- 4. PAGINATION QUERIES (LIMIT / OFFSET)
-- ============================================================

-- Page 1 (3 books per page)
SELECT b.id, b.title, a.name AS author, b.published_year
FROM books b
INNER JOIN authors a ON b.author_id = a.id
ORDER BY b.published_year DESC, b.title ASC
LIMIT 3 OFFSET 0;

-- Page 2 (3 books per page)
SELECT b.id, b.title, a.name AS author, b.published_year
FROM books b
INNER JOIN authors a ON b.author_id = a.id
ORDER BY b.published_year DESC, b.title ASC
LIMIT 3 OFFSET 3;
