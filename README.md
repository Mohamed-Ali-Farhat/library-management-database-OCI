# Library Management Database

A small library database written in Oracle SQL and PL/SQL. It stores authors, books, members and loans, and answers everyday questions such as "which books are overdue?" and "which titles are the most popular?". It is written for beginners: every script is short, commented and run in number order.

| | |
|---|---|
| **Oracle products used** | Oracle Autonomous Database (Always Free), SQL Developer Web (Database Actions) |
| **Author** | Mohamed Ali Farhat, ACE Apprentice |
| **Date** | 15 December 2026 |

## Entity-relationship diagram

```mermaid
erDiagram
    AUTHORS ||--o{ BOOKS : writes
    BOOKS   ||--o{ LOANS : "is borrowed in"
    MEMBERS ||--o{ LOANS : makes

    AUTHORS {
        NUMBER author_id PK
        VARCHAR2 first_name
        VARCHAR2 last_name
        VARCHAR2 country
    }
    BOOKS {
        NUMBER book_id PK
        VARCHAR2 title
        VARCHAR2 isbn UK
        VARCHAR2 genre
        NUMBER published_year
        NUMBER total_copies
        NUMBER author_id FK
    }
    MEMBERS {
        NUMBER member_id PK
        VARCHAR2 first_name
        VARCHAR2 last_name
        VARCHAR2 email UK
        DATE join_date
        VARCHAR2 status
    }
    LOANS {
        NUMBER loan_id PK
        NUMBER book_id FK
        NUMBER member_id FK
        DATE loan_date
        DATE due_date
        DATE return_date
    }
```

- One author can write many books. In this simple model, each book has one author.
- One book can be loaned many times, and one member can make many loans.
- An empty `return_date` means that the book is still on loan.

## Repository structure

```text
sql/
  01_create_tables.sql   Tables, constraints and indexes
  02_insert_data.sql     Sample data: 8 authors, 15 books, 12 members, 22 loans
  03_queries.sql         12 commented queries
  04_views.sql           3 views
  05_plsql.sql           1 function and 1 procedure, with tests
docs/
  docker_setup_guide.pdf Optional: run the project on a local Oracle database
  screenshots/           Screenshots of the project running
README.md
```

## How to run it

**You need:** an Oracle Cloud account with an Always Free Autonomous Database.

1. Sign in to the Oracle Cloud Console and open **Oracle Database > Autonomous Database**.
2. If you do not have a database yet, select **Create Autonomous Database**, turn on the **Always Free** option, set an `ADMIN` password and wait until the status is **Available**.
3. Open your database, then select **Database Actions > SQL**. This opens the SQL worksheet in SQL Developer Web.
4. Open `sql/01_create_tables.sql`, copy all of it into the worksheet and select **Run Script** (F5). Use **Run Script**, not **Run Statement**, so that the whole file runs.
5. Clear the worksheet and do the same with the other files, in this order:

| Order | Script | What you should see |
|---|---|---|
| 1 | `01_create_tables.sql` | 4 table names |
| 2 | `02_insert_data.sql` | Row counts: authors 8, books 15, loans 22, members 12 |
| 3 | `03_queries.sql` | Results of 12 queries |
| 4 | `04_views.sql` | 3 views created, then their contents |
| 5 | `05_plsql.sql` | 2 objects with status `VALID`, one loan created and one request refused |

To start again, run all five scripts from the beginning.

> **Please note:** `01_create_tables.sql` drops any existing tables named `LOANS`, `BOOKS`, `MEMBERS` and `AUTHORS` in your schema before it creates them.

**Optional local setup:** [docs/docker_setup_guide.pdf](docs/docker_setup_guide.pdf) shows how to run the same scripts on Oracle Database Free in Docker.

## What I built and what I learned

**What I built**

- Four related tables with identity columns and primary key, foreign key, `NOT NULL`, `UNIQUE` and `CHECK` constraints.
- Twelve queries covering joins, grouping, subqueries, dates and analytic functions.
- Three views: `overdue_loans_v`, `popular_books_v` and `book_availability_v`.
- A function, `calculate_late_fee`, that charges 0.50 for each day a loan is late.
- A procedure, `borrow_book`, that checks the member and the available copies before it adds a loan.

**What I learned**

- Constraints keep wrong data out of the tables, whichever tool is used to insert it.
- `WHERE` filters rows before grouping, and `HAVING` filters the groups afterwards.
- `RANK` gives tied rows the same number, while `ROW_NUMBER` gives every row a different one.
- `SELECT ... FOR UPDATE` locks a row, so two people cannot borrow the last copy at the same time.

## Problems and solutions

<!-- TODO (Mohamed): fill in the table with what really happened when you
     ran the scripts, then delete this comment. -->

| Problem I ran into | How I fixed it |
|---|---|
| _To be completed after my run_ | _To be completed after my run_ |

**Tips for anyone running the scripts**

| If you see | Try this |
|---|---|
| Only one statement ran | Select **Run Script** (F5) instead of **Run Statement**. |
| `ORA-00942` (table or view does not exist) | Run the scripts in order, starting with `01_create_tables.sql`. |
| `ORA-00001` (unique constraint violated) in script 2 | The data is already loaded. Run script 1 again, then script 2. |
| No messages from `05_plsql.sql` | Run the whole file with **Run Script** and look in the **Script Output** tab. |

## Credits

- The database design and the sample data were created for this project. All people, books, email addresses and ISBNs are fictional.
- No third-party code or data is included. The optional local setup uses the `gvenzl/oracle-free` container image by Gerald Venzl.
- The scripts and documentation were prepared with the help of an AI assistant (Claude).
- Oracle is a registered trademark of Oracle and/or its affiliates. This is a personal learning project.
