-- ============================================================
-- Library Management Database
-- File    : 03_queries.sql
-- Purpose : 12 example queries, from simple joins to analytic functions
-- Author  : Mohamed Ali Farhat, ACE Apprentice
-- Date    : 15 December 2026
-- ============================================================
-- Tip: in SQL Developer Web, place the cursor inside one query and
--      choose "Run Statement" to see its result as a grid.
-- ============================================================

-- Project banner: shows the author and the current date (for screenshots)
SELECT 'Mohamed Ali Farhat'                AS author,
       'Library Management Database'       AS project,
       TO_CHAR(SYSDATE, 'DD Mon YYYY HH24:MI') AS run_at
FROM   dual;

-- Query 1: List every book with its author.
-- Shows: INNER JOIN and || to join text together.
SELECT b.title,
       a.first_name || ' ' || a.last_name AS author_name,
       b.genre,
       b.published_year
FROM   books b
JOIN   authors a ON a.author_id = b.author_id
ORDER  BY b.title;

-- Query 2: Which books are on loan now, and who has them?
-- Shows: joining three tables and filtering with IS NULL.
SELECT b.title,
       m.first_name || ' ' || m.last_name   AS member_name,
       TO_CHAR(l.loan_date, 'DD Mon YYYY')  AS loaned_on,
       TO_CHAR(l.due_date,  'DD Mon YYYY')  AS due_on
FROM   loans l
JOIN   books b   ON b.book_id   = l.book_id
JOIN   members m ON m.member_id = l.member_id
WHERE  l.return_date IS NULL
ORDER  BY l.due_date;

-- Query 3: Which loans are overdue, and by how many days?
-- Shows: date arithmetic. Subtracting two dates gives a number of days.
SELECT m.first_name || ' ' || m.last_name  AS member_name,
       m.email,
       b.title,
       TO_CHAR(l.due_date, 'DD Mon YYYY')  AS due_on,
       TRUNC(SYSDATE) - l.due_date         AS days_overdue
FROM   loans l
JOIN   books b   ON b.book_id   = l.book_id
JOIN   members m ON m.member_id = l.member_id
WHERE  l.return_date IS NULL
AND    l.due_date < TRUNC(SYSDATE)
ORDER  BY days_overdue DESC;

-- Query 4: What are the most borrowed books?
-- Shows: GROUP BY with FETCH FIRST. WITH TIES keeps books that
-- have the same count as the last row.
SELECT b.title,
       COUNT(*) AS times_borrowed
FROM   loans l
JOIN   books b ON b.book_id = l.book_id
GROUP  BY b.book_id, b.title
ORDER  BY times_borrowed DESC
FETCH FIRST 3 ROWS WITH TIES;

-- Query 5: Which members have never borrowed a book?
-- Shows: LEFT JOIN. Members without a match have a NULL loan_id.
SELECT m.first_name || ' ' || m.last_name  AS member_name,
       m.email,
       TO_CHAR(m.join_date, 'DD Mon YYYY') AS joined_on
FROM   members m
LEFT   JOIN loans l ON l.member_id = m.member_id
WHERE  l.loan_id IS NULL
ORDER  BY m.last_name;

-- Query 6: Which members have borrowed three or more times?
-- Shows: GROUP BY with HAVING. WHERE filters rows; HAVING filters groups.
SELECT m.first_name || ' ' || m.last_name AS member_name,
       COUNT(*)                           AS total_loans
FROM   members m
JOIN   loans l ON l.member_id = m.member_id
GROUP  BY m.member_id, m.first_name, m.last_name
HAVING COUNT(*) >= 3
ORDER  BY total_loans DESC, member_name;

-- Query 7: How many titles and loans does each genre have?
-- Shows: COUNT(DISTINCT ...) and a LEFT JOIN that keeps books with no loans.
SELECT b.genre,
       COUNT(DISTINCT b.book_id) AS titles,
       COUNT(l.loan_id)          AS total_loans
FROM   books b
LEFT   JOIN loans l ON l.book_id = b.book_id
GROUP  BY b.genre
ORDER  BY total_loans DESC, b.genre;

-- Query 8: Which books have never been borrowed?
-- Shows: a correlated subquery with NOT EXISTS.
SELECT b.title,
       b.genre
FROM   books b
WHERE  NOT EXISTS (
         SELECT 1
         FROM   loans l
         WHERE  l.book_id = b.book_id
       )
ORDER  BY b.title;

-- Query 9: Which borrowed books have more loans than the average?
-- Shows: a WITH clause (named subquery) and a scalar subquery.
-- The average covers books that were borrowed at least once.
WITH loan_counts AS (
  SELECT book_id,
         COUNT(*) AS times_borrowed
  FROM   loans
  GROUP  BY book_id
)
SELECT b.title,
       lc.times_borrowed
FROM   loan_counts lc
JOIN   books b ON b.book_id = lc.book_id
WHERE  lc.times_borrowed > (SELECT AVG(times_borrowed) FROM loan_counts)
ORDER  BY lc.times_borrowed DESC, b.title;

-- Query 10: Rank the books by popularity inside each genre.
-- Shows: the RANK analytic function. PARTITION BY restarts the ranking
-- for each genre, and tied books share the same rank.
SELECT b.genre,
       b.title,
       COUNT(l.loan_id) AS times_borrowed,
       RANK() OVER (
         PARTITION BY b.genre
         ORDER BY COUNT(l.loan_id) DESC
       ) AS genre_rank
FROM   books b
LEFT   JOIN loans l ON l.book_id = b.book_id
GROUP  BY b.genre, b.book_id, b.title
ORDER  BY b.genre, genre_rank, b.title;

-- Query 11: What is the latest loan of each member?
-- Shows: the ROW_NUMBER analytic function. The newest loan of each
-- member gets number 1, and the outer query keeps only that row.
SELECT member_name,
       title,
       TO_CHAR(loan_date, 'DD Mon YYYY') AS loaned_on
FROM  (
        SELECT m.first_name || ' ' || m.last_name AS member_name,
               b.title,
               l.loan_date,
               ROW_NUMBER() OVER (
                 PARTITION BY l.member_id
                 ORDER BY l.loan_date DESC, l.loan_id DESC
               ) AS row_num
        FROM   loans l
        JOIN   members m ON m.member_id = l.member_id
        JOIN   books b   ON b.book_id   = l.book_id
      )
WHERE  row_num = 1
ORDER  BY member_name;

-- Query 12: How many loans came back on time, came back late, or are open?
-- Shows: CASE to turn dates into readable categories.
SELECT loan_result,
       COUNT(*) AS total_loans
FROM  (
        SELECT CASE
                 WHEN return_date IS NULL     THEN 'Still on loan'
                 WHEN return_date <= due_date THEN 'Returned on time'
                 ELSE 'Returned late'
               END AS loan_result
        FROM   loans
      )
GROUP  BY loan_result
ORDER  BY total_loans DESC;
