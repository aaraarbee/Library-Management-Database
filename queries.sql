-- =========================================
-- BASIC QUERIES
-- =========================================

-- 1. Display all books
SELECT * FROM books;

-- 2. Display all members
SELECT * FROM members;

-- 3. Display all issued books
SELECT * FROM book_issues;

-- 4. Display all fines
SELECT * FROM fines;

-- 5. Find fantasy books
SELECT *
FROM books
WHERE category = 'Fantasy';

-- 6. Count total books
SELECT COUNT(*) AS total_books
FROM books;

-- 7. Count total members
SELECT COUNT(*) AS total_members
FROM members;

-- 8. Books currently issued
SELECT *
FROM book_issues
WHERE return_date IS NULL;

-- 9. Books with low stock
SELECT *
FROM books
WHERE available_copies < 5;

-- 10. Books published after 2000
SELECT *
FROM books
WHERE publication_year > 2000;

-- ===========================================
-- INTERMEDIATE & ADVANCED QUERIES (11–25)
-- ===========================================

-- 11. Display issue details with member and book names
SELECT
    bi.issue_id,
    m.member_name,
    b.title,
    bi.issue_date,
    bi.due_date,
    bi.return_date
FROM book_issues bi
JOIN members m
ON bi.member_id = m.member_id
JOIN books b
ON bi.book_id = b.book_id;

-- 12. Display books currently issued (not returned)
SELECT
    m.member_name,
    b.title,
    bi.issue_date,
    bi.due_date
FROM book_issues bi
JOIN members m
ON bi.member_id = m.member_id
JOIN books b
ON bi.book_id = b.book_id
WHERE bi.return_date IS NULL;

-- 13. Display number of books borrowed by each member
SELECT
    m.member_name,
    COUNT(*) AS books_borrowed
FROM members m
JOIN book_issues bi
ON m.member_id = bi.member_id
GROUP BY m.member_name;

-- 14. Display the most borrowed books
SELECT
    b.title,
    COUNT(*) AS borrow_count
FROM book_issues bi
JOIN books b
ON bi.book_id = b.book_id
GROUP BY b.title
ORDER BY borrow_count DESC;

-- 15. Display members having unpaid fines
SELECT
    m.member_name,
    f.fine_amount
FROM fines f
JOIN book_issues bi
ON f.issue_id = bi.issue_id
JOIN members m
ON bi.member_id = m.member_id
WHERE f.paid_status = 'Unpaid';

-- 16. Display total unpaid fine amount
SELECT
    SUM(fine_amount) AS total_unpaid_fines
FROM fines
WHERE paid_status = 'Unpaid';

-- 17. Display complete fine details
SELECT
    m.member_name,
    b.title,
    f.fine_amount,
    f.paid_status
FROM fines f
JOIN book_issues bi
ON f.issue_id = bi.issue_id
JOIN members m
ON bi.member_id = m.member_id
JOIN books b
ON bi.book_id = b.book_id;

-- 18. Count paid and unpaid fines
SELECT
    paid_status,
    COUNT(*) AS total
FROM fines
GROUP BY paid_status;

-- 19. Display members who joined after March 2025
SELECT *
FROM members
WHERE join_date > '2025-03-01';

-- 20. Display availability of every book
SELECT
    title,
    total_copies,
    available_copies
FROM books;

-- 21. Display books that have never been issued
SELECT *
FROM books
WHERE book_id NOT IN (
    SELECT book_id
    FROM book_issues
);

-- 22. Display members who borrowed more than one book
SELECT
    m.member_name,
    COUNT(*) AS total_books
FROM members m
JOIN book_issues bi
ON m.member_id = bi.member_id
GROUP BY m.member_name
HAVING COUNT(*) > 1;

-- 23. Display average fine amount
SELECT
    AVG(fine_amount) AS average_fine
FROM fines;

-- 24. Display total available books in the library
SELECT
    SUM(available_copies) AS total_available_books
FROM books;

-- 25. Display all books in alphabetical order
SELECT *
FROM books
ORDER BY title ASC;