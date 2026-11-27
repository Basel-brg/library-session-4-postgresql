# Session 4 — AI-Assisted PostgreSQL Database Project (Library Management)

Relational PostgreSQL database design, queries, ACID transactions, and index benchmarking built on top of the Library Book Management project (`task-4`).

## Project Structure

```text
library-session-4/
├── sql/
│   ├── 01_schema.sql          # 4 related tables with PKs, FKs, UNIQUE & CHECK constraints
│   ├── 02_seed.sql            # Sample authors, genres, books, and borrow records
│   ├── 03_queries.sql         # CRUD, INNER/LEFT JOIN, GROUP BY/HAVING, and Pagination
│   ├── 04_transactions.sql    # ACID transactions with COMMIT and ROLLBACK
│   └── 05_explain_index.sql   # 10,000-row benchmark with EXPLAIN ANALYZE before/after index
├── SESSION_4_REPORT.md        # Detailed execution report & EXPLAIN ANALYZE metrics
├── backend/                   # Base Express 5 + TypeScript Books API (from task-4)
└── frontend/                  # Next.js Library UI (from task-4)
```

## 1. Database Schema (4 Related Tables)
Defined in [`./sql/01_schema.sql`](./sql/01_schema.sql):
- **`authors`**: `id` (`UUID` PK), `name` (`NOT NULL`), `country` (`NOT NULL`), `created_at`
- **`genres`**: `id` (`UUID` PK), `name` (`NOT NULL`, `UNIQUE`), `description`
- **`books`**: `id` (`UUID` PK), `title` (`NOT NULL`), `isbn` (`NOT NULL`, `UNIQUE`), `author_id` (FK → `authors.id`, `ON DELETE RESTRICT`), `genre_id` (FK → `genres.id`, `ON DELETE RESTRICT`), `published_year` (`CHECK BETWEEN 1450 AND 2100`), `copies_total` (`CHECK >= 0`), `copies_available` (`CHECK >= 0 AND <= copies_total`), `available` (`BOOLEAN`), `created_at`
- **`borrow_records`**: `id` (`UUID` PK), `book_id` (FK → `books.id`, `ON DELETE CASCADE`), `borrower_name` (`NOT NULL`), `borrower_email` (`NOT NULL`), `borrowed_at`, `due_at` (`CHECK due_at > borrowed_at`), `returned_at` (`CHECK returned_at IS NULL OR returned_at >= borrowed_at`), `status` (`CHECK IN ('BORROWED', 'RETURNED', 'OVERDUE')`)

## 2. How to Run All SQL Scripts

```bash
psql -U postgres -h localhost -c "CREATE DATABASE library_session4_db;"
psql -U postgres -h localhost -d library_session4_db -f sql/01_schema.sql
psql -U postgres -h localhost -d library_session4_db -f sql/02_seed.sql
psql -U postgres -h localhost -d library_session4_db -f sql/03_queries.sql
psql -U postgres -h localhost -d library_session4_db -f sql/04_transactions.sql
psql -U postgres -h localhost -d library_session4_db -f sql/05_explain_index.sql
```

## 3. Summary of Verified Requirements
1. **Schema & Sample Data**: 4 normalized tables seeded with 5 authors, 4 genres, 7 books, and 6 borrow records ([`./sql/02_seed.sql`](./sql/02_seed.sql)).
2. **CRUD, JOIN, GROUP BY & Pagination**: Executed and verified in [`./sql/03_queries.sql`](./sql/03_queries.sql).
3. **Transactions (`COMMIT` & `ROLLBACK`)**: Atomically borrowed *Clean Code* (`copies_available` `4 → 3`) with `COMMIT`, and verified full state restoration on `ROLLBACK` ([`./sql/04_transactions.sql`](./sql/04_transactions.sql)).
4. **Index Evaluation (`EXPLAIN ANALYZE`)**: Evaluated `idx_books_year_available` on `(published_year, available)` across 10,007 rows ([`./sql/05_explain_index.sql`](./sql/05_explain_index.sql)):
   - **Before Index (`Seq Scan`)**: `1.138 ms` (removed 9,768 rows, `shared hit=344`)
   - **After Index (`Bitmap Index Scan` + `Bitmap Heap Scan`)**: `0.137 ms` (**~8.3x faster**, `shared hit=164 read=2`)

## 4. AI Usage Documentation
- **Tool used**: Antigravity AI coding assistant.
- **How AI was used**:
  - Designed the 4-table PostgreSQL schema with Primary Keys, Foreign Keys, and `UNIQUE`/`CHECK` constraints.
  - Generated sample data, CRUD/JOIN/GROUP BY/pagination queries, `COMMIT`/`ROLLBACK` transaction scripts, and the 10,000-row `EXPLAIN ANALYZE` index benchmark.
  - Executed all SQL scripts against PostgreSQL and documented the verified metrics in [`./SESSION_4_REPORT.md`](./SESSION_4_REPORT.md).
