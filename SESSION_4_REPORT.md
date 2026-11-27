# Session 4 Assignment — AI-Assisted PostgreSQL Database Project

## 1. Project Idea & Schema Design (4 Related Tables)
This project designs a relational PostgreSQL database (`library_session4_db`) for the **Library Book Management System** (extending the domain of `task-4`).

### Tables, Keys & Constraints
1. **`authors`**: `id` (`UUID` PK), `name` (`NOT NULL`), `country` (`NOT NULL`), `created_at` (`TIMESTAMPTZ`)
2. **`genres`**: `id` (`UUID` PK), `name` (`NOT NULL`, `UNIQUE`), `description`
3. **`books`**: `id` (`UUID` PK), `title` (`NOT NULL`), `isbn` (`NOT NULL`, `UNIQUE`), `author_id` (FK → `authors.id`, `ON DELETE RESTRICT`), `genre_id` (FK → `genres.id`, `ON DELETE RESTRICT`), `published_year` (`CHECK BETWEEN 1450 AND 2100`), `copies_total` (`CHECK >= 0`), `copies_available` (`CHECK >= 0 AND <= copies_total`), `available` (`BOOLEAN`), `created_at`
4. **`borrow_records`**: `id` (`UUID` PK), `book_id` (FK → `books.id`, `ON DELETE CASCADE`), `borrower_name` (`NOT NULL`), `borrower_email` (`NOT NULL`), `borrowed_at`, `due_at` (`CHECK due_at > borrowed_at`), `returned_at` (`CHECK returned_at IS NULL OR returned_at >= borrowed_at`), `status` (`CHECK IN ('BORROWED', 'RETURNED', 'OVERDUE')`)

SQL scripts:
- [`./sql/01_schema.sql`](./sql/01_schema.sql)
- [`./sql/02_seed.sql`](./sql/02_seed.sql)

## 2. Verified Queries (CRUD, JOIN, GROUP BY, Pagination)
Executed in [`./sql/03_queries.sql`](./sql/03_queries.sql):
- **CRUD**: Inserted `The Clean Coder` (`978-0137081073`), read it back, updated `copies_available` from `3` to `2`, and deleted it.
- **JOIN**: Joined `books`, `authors`, and `genres` (7 rows), and joined `borrow_records`, `books`, and `authors` for active/overdue loans (5 rows).
- **GROUP BY**: Aggregated `total_titles`, `total_copies`, and `available_copies` per genre (4 genres), and `total_borrows` per author (`HAVING COUNT(br.id) > 0`).
- **Pagination**: `ORDER BY b.published_year DESC, b.title ASC LIMIT 3 OFFSET 0` (Page 1) and `OFFSET 3` (Page 2).

## 3. Transactions (`COMMIT` & `ROLLBACK`)
Executed in [`./sql/04_transactions.sql`](./sql/04_transactions.sql):
- **`COMMIT`**: Atomically decremented `Clean Code` `copies_available` from `4` to `3` and inserted a `BORROWED` record for `Yusuf Rami`. Verified persisted after `COMMIT`.
- **`ROLLBACK`**: Decremented `The Pragmatic Programmer` `copies_available` and inserted a record for `Canceled User`, then ran `ROLLBACK`. Verified `copies_available` remained `5` and `canceled@example.com` count was `0`.

## 4. Index Evaluation (`EXPLAIN ANALYZE`)
Executed in [`./sql/05_explain_index.sql`](./sql/05_explain_index.sql) after inserting 10,000 synthetic rows into `books` (`10,007` total rows) and running `ANALYZE books`:

Query:
```sql
EXPLAIN ANALYZE
SELECT id, title, isbn, published_year, copies_available
FROM books
WHERE published_year = 2020
  AND available = TRUE;
```

| Metric | Before Index (`Seq Scan`) | After Index (`idx_books_year_available`) |
| --- | --- | --- |
| Plan Node | `Seq Scan on books` | `Bitmap Index Scan` + `Bitmap Heap Scan` |
| Rows Returned | 239 (removed 9,768) | 239 |
| Planning Time | 0.200 ms | 0.110 ms |
| Execution Time | **1.138 ms** | **0.137 ms** (~8.3x faster) |
| Buffers | `shared hit=344` | `shared hit=164 read=2` |

## 5. AI Usage Documentation
- **Tool used**: Antigravity AI coding assistant.
- **How AI was used**:
  - Copied `task-4` into `library-session-4` and designed the 4-table normalized PostgreSQL schema (`authors`, `genres`, `books`, `borrow_records`) with PKs, FKs, and `CHECK`/`UNIQUE` constraints.
  - Generated seed data, CRUD/JOIN/GROUP BY/pagination queries, ACID `COMMIT`/`ROLLBACK` demonstrations, and the `EXPLAIN ANALYZE` index benchmark.
  - Executed all 5 SQL scripts against local PostgreSQL (`library_session4_db`) and verified every output.
