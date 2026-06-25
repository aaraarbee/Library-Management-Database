--sample data for books table
INSERT INTO books
(title, author, category, publication_year, total_copies, available_copies)
VALUES
('Harry Potter and the Sorcerers Stone', 'J.K. Rowling', 'Fantasy', 1997, 10, 8),
('The Alchemist', 'Paulo Coelho', 'Fiction', 1988, 5, 3),
('Atomic Habits', 'James Clear', 'Self Help', 2018, 7, 7),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937, 6, 5),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 1997, 8, 6);

--sample data for members table
INSERT INTO members
(member_name, email, phone, join_date)
VALUES
('Raghav Raj Banga', 'raghav@example.com', '9876543210', '2025-01-10'),
('Aryan Sharma', 'aryan@example.com', '9876543211', '2025-02-15'),
('Priya Verma', 'priya@example.com', '9876543212', '2025-03-01'),
('Aman Gupta', 'aman@example.com', '9876543213', '2025-03-20'),
('Sneha Kapoor', 'sneha@example.com', '9876543214', '2025-04-05');

--sample data for books issue table
INSERT INTO book_issues
(book_id, member_id, issue_date, due_date, return_date)
VALUES
(1, 1, '2025-06-01', '2025-06-15', '2025-06-12'),
(2, 2, '2025-06-05', '2025-06-19', NULL),
(3, 3, '2025-06-07', '2025-06-21', NULL),
(4, 4, '2025-06-10', '2025-06-24', '2025-06-20');

--sample data  fr fines table
INSERT INTO fines
(issue_id, fine_amount, paid_status)
VALUES
(2, 50.00, 'Unpaid'),
(3, 100.00, 'Unpaid'),
(4, 25.00, 'Paid');