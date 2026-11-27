-- Session 4 Assignment: Transactions (COMMIT and ROLLBACK)

-- ============================================================
-- 1. SUCCESSFUL TRANSACTION (COMMIT)
-- Borrow "Clean Code" (978-0132350884): decrement copies & insert borrow record
-- ============================================================
SELECT title, copies_available, available
FROM books
WHERE isbn = '978-0132350884';

BEGIN;

UPDATE books
SET copies_available = copies_available - 1,
    available = (copies_available - 1) > 0
WHERE isbn = '978-0132350884'
  AND copies_available > 0;

INSERT INTO borrow_records (book_id, borrower_name, borrower_email, due_at, status)
VALUES (
    (SELECT id FROM books WHERE isbn = '978-0132350884'),
    'Yusuf Rami',
    'yusuf@example.com',
    NOW() + INTERVAL '14 days',
    'BORROWED'
);

COMMIT;

-- Verify persisted changes after COMMIT
SELECT title, copies_available, available
FROM books
WHERE isbn = '978-0132350884';

SELECT borrower_name, status
FROM borrow_records
WHERE borrower_email = 'yusuf@example.com';

-- ============================================================
-- 2. ROLLED-BACK TRANSACTION (ROLLBACK)
-- Simulate a failed/canceled borrow on "The Pragmatic Programmer" (978-0135957059)
-- ============================================================
SELECT title, copies_available, available
FROM books
WHERE isbn = '978-0135957059';

BEGIN;

UPDATE books
SET copies_available = copies_available - 1
WHERE isbn = '978-0135957059';

INSERT INTO borrow_records (book_id, borrower_name, borrower_email, due_at, status)
VALUES (
    (SELECT id FROM books WHERE isbn = '978-0135957059'),
    'Canceled User',
    'canceled@example.com',
    NOW() + INTERVAL '14 days',
    'BORROWED'
);

-- Abort the transaction
ROLLBACK;

-- Verify state is completely unchanged after ROLLBACK
SELECT title, copies_available, available
FROM books
WHERE isbn = '978-0135957059';

SELECT COUNT(*) AS canceled_records_count
FROM borrow_records
WHERE borrower_email = 'canceled@example.com';
