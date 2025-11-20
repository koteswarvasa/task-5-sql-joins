USE LibraryDB;

------------------------------------------------
-- 1. INNER JOIN: Books with their Categories
------------------------------------------------
SELECT b.title, c.category_name
FROM Books b
INNER JOIN Categories c ON b.category_id = c.category_id;


------------------------------------------------
-- 2. INNER JOIN: Books with Authors
------------------------------------------------
SELECT b.title, a.author_name
FROM Books b
INNER JOIN BookAuthors ba ON b.book_id = ba.book_id
INNER JOIN Authors a ON ba.author_id = a.author_id;

------------------------------------------------
-- 3. LEFT JOIN: Show all Books even if no Loans
------------------------------------------------
SELECT b.title, l.issue_date
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id;

------------------------------------------------
-- 4. LEFT JOIN: Members and their Borrowed Books
------------------------------------------------
SELECT m.full_name, b.title
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
LEFT JOIN Books b ON l.book_id = b.book_id;

------------------------------------------------
-- 5. RIGHT JOIN: (Note: MySQL supports RIGHT JOIN)
------------------------------------------------
SELECT b.title, l.issue_date
FROM Books b
RIGHT JOIN Loans l ON b.book_id = l.book_id;

------------------------------------------------
-- 6. FULL JOIN (works only in SQLite or using UNION)
-- MySQL does NOT support FULL JOIN directly
------------------------------------------------

-- FULL OUTER JOIN simulation using UNION
SELECT b.title, m.full_name
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
LEFT JOIN Members m ON l.member_id = m.member_id

UNION

SELECT b.title, m.full_name
FROM Books b
RIGHT JOIN Loans l ON b.book_id = l.book_id
RIGHT JOIN Members m ON l.member_id = m.member_id;

------------------------------------------------
-- 7. CROSS JOIN (Extra - asked in interview questions)
------------------------------------------------
SELECT b.title, m.full_name
FROM Books b
CROSS JOIN Members m;

------------------------------------------------
-- 8. SELF JOIN (Extra - asked in interview questions)
-- Example: Members with same phone number
------------------------------------------------
SELECT m1.full_name AS Member1, m2.full_name AS Member2
FROM Members m1
JOIN Members m2 ON m1.phone = m2.phone AND m1.member_id <> m2.member_id;
