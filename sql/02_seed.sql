-- Session 4 Assignment: Sample Seed Data for Library Database

INSERT INTO authors (name, country) VALUES
    ('Robert C. Martin', 'USA'),
    ('Martin Kleppmann', 'UK'),
    ('Andrew Hunt & David Thomas', 'USA'),
    ('Eric Evans', 'USA'),
    ('Kyle Simpson', 'USA');

INSERT INTO genres (name, description) VALUES
    ('Software Engineering', 'Best practices, clean code, and software craftsmanship'),
    ('Distributed Systems', 'Scalable architectures, consensus, and data-intensive applications'),
    ('Software Architecture', 'Domain-driven design and system modeling'),
    ('JavaScript', 'Deep dives into JavaScript and web runtime behavior');

WITH author_ids AS (
    SELECT id, name FROM authors
),
genre_ids AS (
    SELECT id, name FROM genres
)
INSERT INTO books (title, isbn, author_id, genre_id, published_year, copies_total, copies_available, available) VALUES
    (
        'Clean Code',
        '978-0132350884',
        (SELECT id FROM author_ids WHERE name = 'Robert C. Martin'),
        (SELECT id FROM genre_ids WHERE name = 'Software Engineering'),
        2008, 5, 4, TRUE
    ),
    (
        'Clean Architecture',
        '978-0134494166',
        (SELECT id FROM author_ids WHERE name = 'Robert C. Martin'),
        (SELECT id FROM genre_ids WHERE name = 'Software Architecture'),
        2017, 3, 2, TRUE
    ),
    (
        'Designing Data-Intensive Applications',
        '978-1449373320',
        (SELECT id FROM author_ids WHERE name = 'Martin Kleppmann'),
        (SELECT id FROM genre_ids WHERE name = 'Distributed Systems'),
        2017, 4, 2, TRUE
    ),
    (
        'The Pragmatic Programmer',
        '978-0135957059',
        (SELECT id FROM author_ids WHERE name = 'Andrew Hunt & David Thomas'),
        (SELECT id FROM genre_ids WHERE name = 'Software Engineering'),
        2019, 6, 5, TRUE
    ),
    (
        'Domain-Driven Design',
        '978-0321125217',
        (SELECT id FROM author_ids WHERE name = 'Eric Evans'),
        (SELECT id FROM genre_ids WHERE name = 'Software Architecture'),
        2003, 2, 0, FALSE
    ),
    (
        'You Don''t Know JS Yet: Get Started',
        '979-8602477429',
        (SELECT id FROM author_ids WHERE name = 'Kyle Simpson'),
        (SELECT id FROM genre_ids WHERE name = 'JavaScript'),
        2020, 4, 4, TRUE
    ),
    (
        'You Don''t Know JS Yet: Scope & Closures',
        '979-8621413293',
        (SELECT id FROM author_ids WHERE name = 'Kyle Simpson'),
        (SELECT id FROM genre_ids WHERE name = 'JavaScript'),
        2020, 3, 1, TRUE
    );

INSERT INTO borrow_records (book_id, borrower_name, borrower_email, borrowed_at, due_at, returned_at, status) VALUES
    (
        (SELECT id FROM books WHERE isbn = '978-0132350884'),
        'Ahmad Ali', 'ahmad@example.com',
        NOW() - INTERVAL '5 days', NOW() + INTERVAL '9 days', NULL, 'BORROWED'
    ),
    (
        (SELECT id FROM books WHERE isbn = '978-1449373320'),
        'Sara Hassan', 'sara@example.com',
        NOW() - INTERVAL '12 days', NOW() - INTERVAL '2 days', NULL, 'OVERDUE'
    ),
    (
        (SELECT id FROM books WHERE isbn = '978-1449373320'),
        'Omar Khalil', 'omar@example.com',
        NOW() - INTERVAL '3 days', NOW() + INTERVAL '11 days', NULL, 'BORROWED'
    ),
    (
        (SELECT id FROM books WHERE isbn = '978-0321125217'),
        'Lina Zaid', 'lina@example.com',
        NOW() - INTERVAL '4 days', NOW() + INTERVAL '10 days', NULL, 'BORROWED'
    ),
    (
        (SELECT id FROM books WHERE isbn = '978-0321125217'),
        'Tariq Nasser', 'tariq@example.com',
        NOW() - INTERVAL '6 days', NOW() + INTERVAL '8 days', NULL, 'BORROWED'
    ),
    (
        (SELECT id FROM books WHERE isbn = '978-0135957059'),
        'Noor Salem', 'noor@example.com',
        NOW() - INTERVAL '20 days', NOW() - INTERVAL '6 days', NOW() - INTERVAL '7 days', 'RETURNED'
    );
