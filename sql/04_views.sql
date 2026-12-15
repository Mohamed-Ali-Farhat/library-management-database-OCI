-- ============================================================
-- Library Management Database
-- File    : 04_views.sql
-- Purpose : Create three views that save useful queries under a name
-- Author  : Mohamed Ali Farhat, ACE Apprentice
-- Date    : 15 December 2026
-- ============================================================
-- A view stores a query, not a copy of the data, so it always
-- shows the current contents of the tables.
-- ============================================================

-- View 1: loans that are past their due date and not yet returned
CREATE OR REPLACE VIEW overdue_loans_v AS
SELECT l.loan_id,
       m.first_name || ' ' || m.last_name AS member_name,
       m.email,
       b.title,
       l.due_date,
       TRUNC(SYSDATE) - l.due_date        AS days_overdue
FROM   loans l
JOIN   members m ON m.member_id = l.member_id
JOIN   books b   ON b.book_id   = l.book_id
WHERE  l.return_date IS NULL
AND    l.due_date < TRUNC(SYSDATE);

-- View 2: every book with its number of loans and popularity rank
CREATE OR REPLACE VIEW popular_books_v AS
SELECT b.book_id,
       b.title,
       a.first_name || ' ' || a.last_name           AS author_name,
       COUNT(l.loan_id)                             AS times_borrowed,
       RANK() OVER (ORDER BY COUNT(l.loan_id) DESC) AS popularity_rank
FROM   books b
JOIN   authors a ON a.author_id = b.author_id
LEFT   JOIN loans l ON l.book_id = b.book_id
GROUP  BY b.book_id, b.title, a.first_name, a.last_name;

-- View 3: how many copies of each book are on the shelf right now.
-- COUNT(column) ignores NULLs, so loans minus returns = copies on loan.
CREATE OR REPLACE VIEW book_availability_v AS
SELECT b.book_id,
       b.title,
       b.total_copies,
       COUNT(l.loan_id) - COUNT(l.return_date) AS copies_on_loan,
       b.total_copies
         - (COUNT(l.loan_id) - COUNT(l.return_date)) AS copies_available
FROM   books b
LEFT   JOIN loans l ON l.book_id = b.book_id
GROUP  BY b.book_id, b.title, b.total_copies;

-- Use the views like tables
SELECT member_name,
       title,
       TO_CHAR(due_date, 'DD Mon YYYY') AS due_on,
       days_overdue
FROM   overdue_loans_v
ORDER  BY days_overdue DESC;

SELECT popularity_rank,
       title,
       author_name,
       times_borrowed
FROM   popular_books_v
WHERE  popularity_rank <= 3
ORDER  BY popularity_rank, title;

SELECT title,
       total_copies,
       copies_on_loan,
       copies_available
FROM   book_availability_v
ORDER  BY copies_available, title;
