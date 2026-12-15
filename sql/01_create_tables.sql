-- ============================================================
-- Library Management Database
-- File    : 01_create_tables.sql
-- Purpose : Create the four tables: authors, books, members, loans
-- Author  : Mohamed Ali Farhat, ACE Apprentice
-- Date    : 15 December 2026
-- ============================================================
-- NOTE: This script first drops any existing tables named LOANS,
--       BOOKS, MEMBERS and AUTHORS in your schema, so that it can
--       be run again for a clean start. Use a schema where those
--       names are not already in use for something else.
-- ============================================================

-- Step 1: Remove old copies of the tables, if there are any.
BEGIN
  FOR t IN (
    SELECT table_name
    FROM   user_tables
    WHERE  table_name IN ('LOANS', 'BOOKS', 'MEMBERS', 'AUTHORS')
  ) LOOP
    EXECUTE IMMEDIATE
      'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS PURGE';
  END LOOP;
END;
/

-- Step 2: Create the parent tables first, then the child tables.

-- AUTHORS: one row per author
CREATE TABLE authors (
  author_id   NUMBER GENERATED ALWAYS AS IDENTITY,
  first_name  VARCHAR2(50)  NOT NULL,
  last_name   VARCHAR2(50)  NOT NULL,
  country     VARCHAR2(50),
  CONSTRAINT authors_pk      PRIMARY KEY (author_id),
  CONSTRAINT authors_name_uk UNIQUE (first_name, last_name)
);

-- BOOKS: one row per title. total_copies is how many the library owns.
CREATE TABLE books (
  book_id         NUMBER GENERATED ALWAYS AS IDENTITY,
  title           VARCHAR2(200) NOT NULL,
  isbn            VARCHAR2(13)  NOT NULL,
  genre           VARCHAR2(30)  NOT NULL,
  published_year  NUMBER(4)     NOT NULL,
  total_copies    NUMBER(3)     DEFAULT 1 NOT NULL,
  author_id       NUMBER        NOT NULL,
  CONSTRAINT books_pk         PRIMARY KEY (book_id),
  CONSTRAINT books_isbn_uk    UNIQUE (isbn),
  CONSTRAINT books_author_fk  FOREIGN KEY (author_id)
                              REFERENCES authors (author_id),
  CONSTRAINT books_isbn_ck    CHECK (REGEXP_LIKE(isbn, '^[0-9]{13}$')),
  CONSTRAINT books_genre_ck   CHECK (genre IN ('Fiction', 'Mystery',
                                               'Science Fiction', 'History',
                                               'Technology', 'Children')),
  CONSTRAINT books_year_ck    CHECK (published_year BETWEEN 1450 AND 2100),
  CONSTRAINT books_copies_ck  CHECK (total_copies >= 1)
);

-- MEMBERS: one row per library member
CREATE TABLE members (
  member_id   NUMBER GENERATED ALWAYS AS IDENTITY,
  first_name  VARCHAR2(50)  NOT NULL,
  last_name   VARCHAR2(50)  NOT NULL,
  email       VARCHAR2(100) NOT NULL,
  join_date   DATE          DEFAULT TRUNC(SYSDATE) NOT NULL,
  status      VARCHAR2(10)  DEFAULT 'ACTIVE' NOT NULL,
  CONSTRAINT members_pk         PRIMARY KEY (member_id),
  CONSTRAINT members_email_uk   UNIQUE (email),
  CONSTRAINT members_status_ck  CHECK (status IN ('ACTIVE', 'SUSPENDED'))
);

-- LOANS: one row each time a member borrows a book.
-- return_date stays NULL until the book comes back.
CREATE TABLE loans (
  loan_id      NUMBER GENERATED ALWAYS AS IDENTITY,
  book_id      NUMBER NOT NULL,
  member_id    NUMBER NOT NULL,
  loan_date    DATE   DEFAULT TRUNC(SYSDATE) NOT NULL,
  due_date     DATE   NOT NULL,
  return_date  DATE,
  CONSTRAINT loans_pk         PRIMARY KEY (loan_id),
  CONSTRAINT loans_book_fk    FOREIGN KEY (book_id)
                              REFERENCES books (book_id),
  CONSTRAINT loans_member_fk  FOREIGN KEY (member_id)
                              REFERENCES members (member_id),
  CONSTRAINT loans_due_ck     CHECK (due_date > loan_date),
  CONSTRAINT loans_return_ck  CHECK (return_date >= loan_date)
);

-- Step 3: Index the foreign key columns. Oracle indexes primary and
-- unique keys automatically, but not foreign keys.
CREATE INDEX books_author_ix ON books (author_id);
CREATE INDEX loans_book_ix   ON loans (book_id);
CREATE INDEX loans_member_ix ON loans (member_id);

-- Step 4: Check the result. Expected: 4 rows.
SELECT table_name
FROM   user_tables
WHERE  table_name IN ('AUTHORS', 'BOOKS', 'MEMBERS', 'LOANS')
ORDER  BY table_name;
