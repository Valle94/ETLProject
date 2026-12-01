-- =====================================================
-- INSERT INITIAL OPERATIONAL DATA
-- Database: LMSOperational
-- =====================================================

USE LMSOperational;
GO

-- =====================================================
-- AUTHOR INSERTS
-- =====================================================
INSERT INTO Author VALUES (1, 'J.K. Rowling', 'British', 1965);
INSERT INTO Author VALUES (2, 'George Orwell', 'British', 1903);
INSERT INTO Author VALUES (3, 'Jane Austen', 'British', 1775);
INSERT INTO Author VALUES (4, 'Stephen King', 'American', 1947);
INSERT INTO Author VALUES (5, 'Agatha Christie', 'British', 1890);
INSERT INTO Author VALUES (6, 'Mark Twain', 'American', 1835);
INSERT INTO Author VALUES (7, 'Suzanne Collins', 'American', 1962);
INSERT INTO Author VALUES (8, 'J.R.R. Tolkien', 'British', 1892);
INSERT INTO Author VALUES (9, 'Mary Shelley', 'British', 1797);
INSERT INTO Author VALUES (10, 'Rick Riordan', 'American', 1964);
GO

-- =====================================================
-- BOOK INSERTS
-- =====================================================
INSERT INTO Book VALUES (1, 'Harry Potter and the Philosopher''s Stone', 1, 'Fantasy', 1997, '9780747532699');
INSERT INTO Book VALUES (2, '1984', 2, 'Dystopian', 1949, '9780451524935');
INSERT INTO Book VALUES (3, 'Pride and Prejudice', 3, 'Romance', 1813, '9780141439518');
INSERT INTO Book VALUES (4, 'The Shining', 4, 'Horror', 1977, '9780307743657');
INSERT INTO Book VALUES (5, 'Murder on the Orient Express', 5, 'Mystery', 1934, '9780062693662');
INSERT INTO Book VALUES (6, 'The Adventures of Tom Sawyer', 6, 'Adventure', 1876, '9780486400778');
INSERT INTO Book VALUES (7, 'The Hunger Games', 7, 'Dystopian', 2008, '9780439023528');
INSERT INTO Book VALUES (8, 'The Hobbit', 8, 'Fantasy', 1937, '9780547928227');
INSERT INTO Book VALUES (9, 'Frankenstein', 9, 'Horror', 1818, '9780486282114');
INSERT INTO Book VALUES (10, 'Percy Jackson and the Lightning Thief', 10, 'Fantasy', 2005, '9780786838653');
INSERT INTO Book VALUES (11, 'Animal Farm', 2, 'Dystopian', 1945, '9780451526342');
INSERT INTO Book VALUES (12, 'Emma', 3, 'Romance', 1815, '9780141439587');
GO

-- =====================================================
-- MEMBER INSERTS
-- =====================================================
INSERT INTO Member VALUES (1, 'Alice', 'Smith', 'alice@example.com', '1234567890', '2023-05-01');
INSERT INTO Member VALUES (2, 'Bob', 'Johnson', 'bob@example.com', '0987654321', '2022-10-15');
INSERT INTO Member VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', '3155551001', '2024-01-20');
INSERT INTO Member VALUES (4, 'Diana', 'Prince', 'diana@example.com', '3155551002', '2025-03-10');
INSERT INTO Member VALUES (5, 'Ethan', 'Miller', 'ethan@example.com', '3155551003', '2023-08-14');
INSERT INTO Member VALUES (6, 'Fiona', 'Davis', 'fiona@example.com', '3155551004', '2026-02-02');
INSERT INTO Member VALUES (7, 'George', 'Wilson', 'george@example.com', '3155551005', '2022-05-30');
INSERT INTO Member VALUES (8, 'Hannah', 'Moore', 'hannah@example.com', '3155551006', '2024-11-11');
GO

-- =====================================================
-- BORROWING INSERTS
-- DueDate = BorrowDate + 14 days
-- =====================================================

-- Borrowings from 2025 (historical)
INSERT INTO Borrowing VALUES (1, 1, 1, '2025-04-10', '2025-04-24', '2025-04-22');
INSERT INTO Borrowing VALUES (2, 2, 2, '2025-05-15', '2025-05-29', '2025-05-28');
INSERT INTO Borrowing VALUES (3, 3, 3, '2025-06-05', '2025-06-19', '2025-06-18');
INSERT INTO Borrowing VALUES (4, 4, 4, '2025-07-20', '2025-08-03', '2025-08-02');
INSERT INTO Borrowing VALUES (5, 5, 5, '2025-08-12', '2025-08-26', '2025-08-25');
INSERT INTO Borrowing VALUES (6, 6, 6, '2025-09-01', '2025-09-15', '2025-09-14');

-- Borrowings from early 2026 (before May 1)
INSERT INTO Borrowing VALUES (7, 7, 7, '2026-01-10', '2026-01-24', '2026-01-23');
INSERT INTO Borrowing VALUES (8, 8, 8, '2026-01-25', '2026-02-08', '2026-02-07');
INSERT INTO Borrowing VALUES (9, 9, 1, '2026-02-14', '2026-02-28', '2026-02-27');
INSERT INTO Borrowing VALUES (10, 10, 2, '2026-03-02', '2026-03-16', '2026-03-15');
INSERT INTO Borrowing VALUES (11, 11, 3, '2026-03-18', '2026-04-01', '2026-03-30');
INSERT INTO Borrowing VALUES (12, 12, 4, '2026-04-05', '2026-04-19', '2026-04-18');

-- Borrowings with ReturnDate ON or AFTER May 1, 2026
INSERT INTO Borrowing VALUES (13, 1, 5, '2026-04-21', '2026-05-05', '2026-05-04');
INSERT INTO Borrowing VALUES (14, 2, 6, '2026-04-24', '2026-05-08', '2026-05-12');
INSERT INTO Borrowing VALUES (15, 8, 7, '2026-04-26', '2026-05-10', '2026-05-20');
INSERT INTO Borrowing VALUES (16, 10, 8, '2026-04-28', '2026-05-12', NULL);
INSERT INTO Borrowing VALUES (17, 4, 1, '2026-05-01', '2026-05-15', NULL);
INSERT INTO Borrowing VALUES (18, 5, 2, '2026-05-01', '2026-05-15', NULL);
INSERT INTO Borrowing VALUES (19, 7, 3, '2026-04-15', '2026-04-29', NULL);
INSERT INTO Borrowing VALUES (20, 9, 4, '2026-04-18', '2026-05-02', NULL);
GO

-- =====================================================
-- RESERVATION INSERTS
-- =====================================================
INSERT INTO Reservation VALUES (1, 3, 1, '2025-11-15');
INSERT INTO Reservation VALUES (2, 8, 2, '2026-01-10');
INSERT INTO Reservation VALUES (3, 10, 3, '2026-02-20');
INSERT INTO Reservation VALUES (4, 4, 5, '2026-03-05');
INSERT INTO Reservation VALUES (5, 7, 6, '2026-03-25');
INSERT INTO Reservation VALUES (6, 5, 7, '2026-04-10');
INSERT INTO Reservation VALUES (7, 12, 8, '2026-04-22');
INSERT INTO Reservation VALUES (8, 1, 2, '2026-04-28');
INSERT INTO Reservation VALUES (9, 2, 4, '2026-05-01');
INSERT INTO Reservation VALUES (10, 11, 6, '2026-05-01');
GO

-- =====================================================
-- CATEGORY INSERTS
-- =====================================================
INSERT INTO Category VALUES (1, 'Fiction');
INSERT INTO Category VALUES (2, 'Classic');
INSERT INTO Category VALUES (3, 'Fantasy');
INSERT INTO Category VALUES (4, 'Horror');
INSERT INTO Category VALUES (5, 'Mystery');
INSERT INTO Category VALUES (6, 'Adventure');
INSERT INTO Category VALUES (7, 'Young Adult');
INSERT INTO Category VALUES (8, 'Romance');
GO

-- =====================================================
-- BOOKCATEGORY INSERTS (many-to-many mappings)
-- =====================================================
INSERT INTO BookCategory VALUES (1, 1);
INSERT INTO BookCategory VALUES (1, 3);
INSERT INTO BookCategory VALUES (2, 2);
INSERT INTO BookCategory VALUES (3, 2);
INSERT INTO BookCategory VALUES (3, 8);
INSERT INTO BookCategory VALUES (4, 4);
INSERT INTO BookCategory VALUES (5, 5);
INSERT INTO BookCategory VALUES (6, 6);
INSERT INTO BookCategory VALUES (7, 2);
INSERT INTO BookCategory VALUES (7, 7);
INSERT INTO BookCategory VALUES (8, 3);
INSERT INTO BookCategory VALUES (8, 6);
INSERT INTO BookCategory VALUES (9, 4);
INSERT INTO BookCategory VALUES (9, 2);
INSERT INTO BookCategory VALUES (10, 3);
INSERT INTO BookCategory VALUES (10, 7);
INSERT INTO BookCategory VALUES (11, 2);
INSERT INTO BookCategory VALUES (12, 2);
INSERT INTO BookCategory VALUES (12, 8);
GO

-- =====================================================
-- REVIEW INSERTS
-- =====================================================
INSERT INTO Review VALUES (1, 1, 1, 5, 'Great book!', '2025-04-25');
INSERT INTO Review VALUES (2, 2, 2, 4, 'Thought-provoking.', '2025-05-30');
INSERT INTO Review VALUES (3, 3, 3, 5, 'Really enjoyed the story and characters.', '2025-06-20');
INSERT INTO Review VALUES (4, 4, 4, 4, 'Very suspenseful but a little long.', '2025-08-05');
INSERT INTO Review VALUES (5, 5, 5, 5, 'Great mystery with a strong ending.', '2025-08-28');
INSERT INTO Review VALUES (6, 6, 6, 3, 'Good adventure but not my favorite.', '2025-09-18');
INSERT INTO Review VALUES (7, 7, 7, 5, 'Fast paced and easy to read.', '2026-01-25');
INSERT INTO Review VALUES (8, 8, 8, 5, 'One of the best fantasy books I have read.', '2026-02-10');
INSERT INTO Review VALUES (9, 9, 1, 4, 'Interesting classic horror story.', '2026-03-01');
INSERT INTO Review VALUES (10, 10, 2, 5, 'Fun book with a lot of action.', '2026-03-20');
INSERT INTO Review VALUES (11, 11, 3, 4, 'Short but makes you think.', '2026-04-05');
INSERT INTO Review VALUES (12, 12, 4, 3, 'Decent book, but slower than expected.', '2026-04-20');
INSERT INTO Review VALUES (13, 1, 5, 5, 'Still a great fantasy book.', '2026-04-28');
INSERT INTO Review VALUES (14, 2, 6, 4, 'Dark but very memorable.', '2026-05-01');
GO

-- =====================================================
-- VERIFICATION
-- =====================================================
SELECT 'Initial data loaded successfully.' AS Status;
SELECT COUNT(*) AS AuthorCount FROM Author;
SELECT COUNT(*) AS BookCount FROM Book;
SELECT COUNT(*) AS MemberCount FROM Member;
SELECT COUNT(*) AS BorrowingCount FROM Borrowing;
SELECT COUNT(*) AS ReservationCount FROM Reservation;
SELECT COUNT(*) AS CategoryCount FROM Category;
SELECT COUNT(*) AS BookCategoryCount FROM BookCategory;
SELECT COUNT(*) AS ReviewCount FROM Review;
GO