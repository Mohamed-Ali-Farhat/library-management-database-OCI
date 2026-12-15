-- ============================================================
-- Library Management Database
-- File    : 02_insert_data.sql
-- Purpose : Load sample data (8 authors, 15 books, 12 members, 22 loans)
-- Author  : Mohamed Ali Farhat, ACE Apprentice
-- Date    : 15 December 2026
-- ============================================================
-- Run 01_create_tables.sql first. To reload the data, run 01 again
-- and then this file.
--
-- All people, books and ISBNs below are fictional.
--
-- The ID columns are identity columns, so Oracle fills them in.
-- Foreign keys are looked up by name, title or email instead of
-- typing ID numbers by hand.
-- ============================================================

-- AUTHORS (8 rows)
INSERT INTO authors (first_name, last_name, country) VALUES ('Clara', 'Whitmore', 'United Kingdom');
INSERT INTO authors (first_name, last_name, country) VALUES ('Idris', 'Benali', 'Morocco');
INSERT INTO authors (first_name, last_name, country) VALUES ('Sofia', 'Marchetti', 'Italy');
INSERT INTO authors (first_name, last_name, country) VALUES ('Kenji', 'Morita', 'Japan');
INSERT INTO authors (first_name, last_name, country) VALUES ('Amara', 'Osei', 'Ghana');
INSERT INTO authors (first_name, last_name, country) VALUES ('Lucas', 'Ferreira', 'Brazil');
INSERT INTO authors (first_name, last_name, country) VALUES ('Helena', 'Lindqvist', 'Sweden');
INSERT INTO authors (first_name, last_name, country) VALUES ('Daniel', 'Okafor', 'Nigeria');

-- BOOKS (15 rows)
INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Lighthouse Ledger', '9780000000001', 'Mystery', 2014, 3,
        (SELECT author_id FROM authors WHERE last_name = 'Whitmore'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('Murder on Fern Street', '9780000000002', 'Mystery', 2018, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Whitmore'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Spice Courtyard', '9780000000003', 'Fiction', 2011, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Benali'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('Caravans of the South', '9780000000004', 'History', 2016, 1,
        (SELECT author_id FROM authors WHERE last_name = 'Benali'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('A Winter in Bologna', '9780000000005', 'Fiction', 2009, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Marchetti'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Clockmaker of Trieste', '9780000000006', 'Fiction', 2020, 1,
        (SELECT author_id FROM authors WHERE last_name = 'Marchetti'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('Orbit of Paper Moons', '9780000000007', 'Science Fiction', 2019, 3,
        (SELECT author_id FROM authors WHERE last_name = 'Morita'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Quiet Android', '9780000000008', 'Science Fiction', 2022, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Morita'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('Rivers of the Gold Coast', '9780000000009', 'History', 2013, 1,
        (SELECT author_id FROM authors WHERE last_name = 'Osei'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Spider Goes to School', '9780000000010', 'Children', 2017, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Osei'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('Database Design Step by Step', '9780000000011', 'Technology', 2021, 3,
        (SELECT author_id FROM authors WHERE last_name = 'Ferreira'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('SQL for Curious Minds', '9780000000012', 'Technology', 2023, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Ferreira'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Snow Fox Family', '9780000000013', 'Children', 2015, 2,
        (SELECT author_id FROM authors WHERE last_name = 'Lindqvist'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Northern Lights Mystery', '9780000000014', 'Mystery', 2012, 1,
        (SELECT author_id FROM authors WHERE last_name = 'Lindqvist'));

INSERT INTO books (title, isbn, genre, published_year, total_copies, author_id)
VALUES ('The Market of Stories', '9780000000015', 'Fiction', 2010, 1,
        (SELECT author_id FROM authors WHERE last_name = 'Okafor'));

-- MEMBERS (12 rows). Nadia and Peter have no loans; Leila is suspended.
INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Amina', 'Haddad', 'amina.haddad@example.com', DATE '2024-01-15', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Thomas', 'Keller', 'thomas.keller@example.com', DATE '2024-02-03', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Priya', 'Nair', 'priya.nair@example.com', DATE '2024-03-21', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Julien', 'Moreau', 'julien.moreau@example.com', DATE '2024-05-10', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Grace', 'Mensah', 'grace.mensah@example.com', DATE '2024-06-18', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Mateo', 'Silva', 'mateo.silva@example.com', DATE '2024-09-02', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Yuki', 'Tanaka', 'yuki.tanaka@example.com', DATE '2024-11-27', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Omar', 'Suleiman', 'omar.suleiman@example.com', DATE '2025-01-08', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Emma', 'Larsen', 'emma.larsen@example.com', DATE '2025-02-14', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Nadia', 'Rahman', 'nadia.rahman@example.com', DATE '2025-04-30', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Peter', 'Novak', 'peter.novak@example.com', DATE '2025-06-11', 'ACTIVE');

INSERT INTO members (first_name, last_name, email, join_date, status)
VALUES ('Leila', 'Karimi', 'leila.karimi@example.com', DATE '2025-07-19', 'SUSPENDED');

-- LOANS (22 rows). The standard loan period is 14 days.
-- Dates are calculated from today (SYSDATE), so the number of open
-- and overdue loans is the same whichever day you run the script.
-- A NULL return_date means the book is still on loan.
INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Lighthouse Ledger'),
        (SELECT member_id FROM members WHERE email = 'amina.haddad@example.com'),
        TRUNC(SYSDATE) - 90, TRUNC(SYSDATE) - 90 + 14, TRUNC(SYSDATE) - 80);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Lighthouse Ledger'),
        (SELECT member_id FROM members WHERE email = 'thomas.keller@example.com'),
        TRUNC(SYSDATE) - 85, TRUNC(SYSDATE) - 85 + 14, TRUNC(SYSDATE) - 70);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'SQL for Curious Minds'),
        (SELECT member_id FROM members WHERE email = 'priya.nair@example.com'),
        TRUNC(SYSDATE) - 75, TRUNC(SYSDATE) - 75 + 14, TRUNC(SYSDATE) - 65);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Orbit of Paper Moons'),
        (SELECT member_id FROM members WHERE email = 'leila.karimi@example.com'),
        TRUNC(SYSDATE) - 70, TRUNC(SYSDATE) - 70 + 14, TRUNC(SYSDATE) - 40);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Murder on Fern Street'),
        (SELECT member_id FROM members WHERE email = 'julien.moreau@example.com'),
        TRUNC(SYSDATE) - 65, TRUNC(SYSDATE) - 65 + 14, TRUNC(SYSDATE) - 45);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'SQL for Curious Minds'),
        (SELECT member_id FROM members WHERE email = 'amina.haddad@example.com'),
        TRUNC(SYSDATE) - 60, TRUNC(SYSDATE) - 60 + 14, TRUNC(SYSDATE) - 50);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Lighthouse Ledger'),
        (SELECT member_id FROM members WHERE email = 'yuki.tanaka@example.com'),
        TRUNC(SYSDATE) - 60, TRUNC(SYSDATE) - 60 + 14, TRUNC(SYSDATE) - 48);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Spider Goes to School'),
        (SELECT member_id FROM members WHERE email = 'grace.mensah@example.com'),
        TRUNC(SYSDATE) - 55, TRUNC(SYSDATE) - 55 + 14, TRUNC(SYSDATE) - 44);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Snow Fox Family'),
        (SELECT member_id FROM members WHERE email = 'grace.mensah@example.com'),
        TRUNC(SYSDATE) - 55, TRUNC(SYSDATE) - 55 + 14, TRUNC(SYSDATE) - 44);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Database Design Step by Step'),
        (SELECT member_id FROM members WHERE email = 'priya.nair@example.com'),
        TRUNC(SYSDATE) - 50, TRUNC(SYSDATE) - 50 + 14, TRUNC(SYSDATE) - 38);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Market of Stories'),
        (SELECT member_id FROM members WHERE email = 'omar.suleiman@example.com'),
        TRUNC(SYSDATE) - 48, TRUNC(SYSDATE) - 48 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'SQL for Curious Minds'),
        (SELECT member_id FROM members WHERE email = 'grace.mensah@example.com'),
        TRUNC(SYSDATE) - 45, TRUNC(SYSDATE) - 45 + 14, TRUNC(SYSDATE) - 33);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Orbit of Paper Moons'),
        (SELECT member_id FROM members WHERE email = 'thomas.keller@example.com'),
        TRUNC(SYSDATE) - 40, TRUNC(SYSDATE) - 40 + 14, TRUNC(SYSDATE) - 28);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Caravans of the South'),
        (SELECT member_id FROM members WHERE email = 'mateo.silva@example.com'),
        TRUNC(SYSDATE) - 35, TRUNC(SYSDATE) - 35 + 14, TRUNC(SYSDATE) - 22);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Database Design Step by Step'),
        (SELECT member_id FROM members WHERE email = 'amina.haddad@example.com'),
        TRUNC(SYSDATE) - 30, TRUNC(SYSDATE) - 30 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'A Winter in Bologna'),
        (SELECT member_id FROM members WHERE email = 'julien.moreau@example.com'),
        TRUNC(SYSDATE) - 25, TRUNC(SYSDATE) - 25 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Database Design Step by Step'),
        (SELECT member_id FROM members WHERE email = 'emma.larsen@example.com'),
        TRUNC(SYSDATE) - 22, TRUNC(SYSDATE) - 22 + 14, TRUNC(SYSDATE) - 9);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Lighthouse Ledger'),
        (SELECT member_id FROM members WHERE email = 'priya.nair@example.com'),
        TRUNC(SYSDATE) - 20, TRUNC(SYSDATE) - 20 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Orbit of Paper Moons'),
        (SELECT member_id FROM members WHERE email = 'mateo.silva@example.com'),
        TRUNC(SYSDATE) - 12, TRUNC(SYSDATE) - 12 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'The Quiet Android'),
        (SELECT member_id FROM members WHERE email = 'thomas.keller@example.com'),
        TRUNC(SYSDATE) - 10, TRUNC(SYSDATE) - 10 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'Rivers of the Gold Coast'),
        (SELECT member_id FROM members WHERE email = 'yuki.tanaka@example.com'),
        TRUNC(SYSDATE) - 8, TRUNC(SYSDATE) - 8 + 14, NULL);

INSERT INTO loans (book_id, member_id, loan_date, due_date, return_date)
VALUES ((SELECT book_id   FROM books   WHERE title = 'SQL for Curious Minds'),
        (SELECT member_id FROM members WHERE email = 'priya.nair@example.com'),
        TRUNC(SYSDATE) - 7, TRUNC(SYSDATE) - 7 + 14, NULL);

-- Save the data permanently
COMMIT;

-- Check the result. Expected: authors 8, books 15, loans 22, members 12.
SELECT 'authors' AS table_name, COUNT(*) AS row_count FROM authors
UNION ALL
SELECT 'books',   COUNT(*) FROM books
UNION ALL
SELECT 'loans',   COUNT(*) FROM loans
UNION ALL
SELECT 'members', COUNT(*) FROM members
ORDER  BY table_name;
