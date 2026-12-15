-- ============================================================
-- Library Management Database
-- File    : 05_plsql.sql
-- Purpose : Create one function and one procedure, then try them
--             calculate_late_fee - returns the late fee of a loan
--             borrow_book        - checks the rules and adds a loan
-- Author  : Mohamed Ali Farhat, ACE Apprentice
-- Date    : 15 December 2026
-- ============================================================
-- Run this whole file with "Run Script" so that the messages from
-- DBMS_OUTPUT appear in the Script Output tab.
-- ============================================================

SET SERVEROUTPUT ON

-- ------------------------------------------------------------
-- Function: calculate_late_fee
-- The fee is 0.50 for each day after the due date.
-- Returned loans count up to return_date; open loans up to today.
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION calculate_late_fee (
  p_loan_id IN loans.loan_id%TYPE
) RETURN NUMBER
IS
  c_fee_per_day CONSTANT NUMBER := 0.50;
  v_days_late   NUMBER;
BEGIN
  -- NVL uses today's date when the book is not back yet
  SELECT TRUNC(NVL(return_date, SYSDATE)) - TRUNC(due_date)
  INTO   v_days_late
  FROM   loans
  WHERE  loan_id = p_loan_id;

  -- GREATEST turns a negative number (not late) into zero
  RETURN GREATEST(v_days_late, 0) * c_fee_per_day;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20001, 'Loan ' || p_loan_id || ' does not exist.');
END calculate_late_fee;
/

-- ------------------------------------------------------------
-- Procedure: borrow_book
-- Adds a loan if the member is active and a copy is available.
-- The caller decides whether to COMMIT or ROLLBACK.
-- ------------------------------------------------------------
CREATE OR REPLACE PROCEDURE borrow_book (
  p_member_id IN members.member_id%TYPE,
  p_book_id   IN books.book_id%TYPE,
  p_loan_days IN PLS_INTEGER DEFAULT 14
)
IS
  v_status       members.status%TYPE;
  v_title        books.title%TYPE;
  v_total_copies books.total_copies%TYPE;
  v_on_loan      PLS_INTEGER;
  v_due_date     loans.due_date%TYPE;
BEGIN
  -- 1. The member must exist and be active
  BEGIN
    SELECT status
    INTO   v_status
    FROM   members
    WHERE  member_id = p_member_id;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      RAISE_APPLICATION_ERROR(-20002, 'Member does not exist.');
  END;

  IF v_status <> 'ACTIVE' THEN
    RAISE_APPLICATION_ERROR(-20003, 'Member is not active.');
  END IF;

  -- 2. The book must exist. FOR UPDATE locks its row, so two people
  --    cannot borrow the last copy at the same moment.
  BEGIN
    SELECT title, total_copies
    INTO   v_title, v_total_copies
    FROM   books
    WHERE  book_id = p_book_id
    FOR UPDATE;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      RAISE_APPLICATION_ERROR(-20004, 'Book does not exist.');
  END;

  -- 3. At least one copy must be available
  SELECT COUNT(*)
  INTO   v_on_loan
  FROM   loans
  WHERE  book_id = p_book_id
  AND    return_date IS NULL;

  IF v_on_loan >= v_total_copies THEN
    RAISE_APPLICATION_ERROR(-20005, 'No copy available: ' || v_title);
  END IF;

  -- 4. All checks passed, so add the loan
  INSERT INTO loans (book_id, member_id, loan_date, due_date)
  VALUES (p_book_id, p_member_id,
          TRUNC(SYSDATE), TRUNC(SYSDATE) + p_loan_days)
  RETURNING due_date INTO v_due_date;

  DBMS_OUTPUT.PUT_LINE('Loan created: ' || v_title || ', due '
                       || TO_CHAR(v_due_date, 'DD Mon YYYY'));
END borrow_book;
/

-- Check that both compiled. Expected: 2 rows with status VALID.
SELECT object_name, object_type, status
FROM   user_objects
WHERE  object_name IN ('BORROW_BOOK', 'CALCULATE_LATE_FEE')
ORDER  BY object_name;

-- ------------------------------------------------------------
-- Try the function: late fee for every loan that has one
-- ------------------------------------------------------------
SELECT m.first_name || ' ' || m.last_name AS member_name,
       b.title,
       NVL2(l.return_date, 'Returned', 'On loan') AS loan_state,
       calculate_late_fee(l.loan_id)      AS late_fee
FROM   loans l
JOIN   members m ON m.member_id = l.member_id
JOIN   books b   ON b.book_id   = l.book_id
WHERE  calculate_late_fee(l.loan_id) > 0
ORDER  BY late_fee DESC;

-- ------------------------------------------------------------
-- Try the procedure, test 1: a copy is available.
-- Expected: "Loan created: The Spice Courtyard, due ..."
-- ------------------------------------------------------------
DECLARE
  v_member_id members.member_id%TYPE;
  v_book_id   books.book_id%TYPE;
BEGIN
  SELECT member_id INTO v_member_id
  FROM   members WHERE email = 'nadia.rahman@example.com';

  SELECT book_id INTO v_book_id
  FROM   books WHERE title = 'The Spice Courtyard';

  borrow_book(p_member_id => v_member_id, p_book_id => v_book_id);
END;
/

-- The new loan is now in the table. Expected: 1 row.
SELECT m.first_name || ' ' || m.last_name  AS member_name,
       b.title,
       TO_CHAR(l.loan_date, 'DD Mon YYYY') AS loaned_on,
       TO_CHAR(l.due_date,  'DD Mon YYYY') AS due_on
FROM   loans l
JOIN   members m ON m.member_id = l.member_id
JOIN   books b   ON b.book_id   = l.book_id
WHERE  m.email = 'nadia.rahman@example.com';

-- ------------------------------------------------------------
-- Test 2: the only copy is already on loan.
-- Expected: "Request refused: ORA-20005: No copy available: ..."
-- ------------------------------------------------------------
DECLARE
  v_member_id members.member_id%TYPE;
  v_book_id   books.book_id%TYPE;
BEGIN
  SELECT member_id INTO v_member_id
  FROM   members WHERE email = 'nadia.rahman@example.com';

  SELECT book_id INTO v_book_id
  FROM   books WHERE title = 'Rivers of the Gold Coast';

  borrow_book(p_member_id => v_member_id, p_book_id => v_book_id);
EXCEPTION
  WHEN OTHERS THEN
    -- A demo block: show the message instead of stopping the script
    DBMS_OUTPUT.PUT_LINE('Request refused: ' || SQLERRM);
END;
/

-- Undo the test loan so the sample data stays the same and this file
-- can be run again. In real use, finish with COMMIT instead.
ROLLBACK;
