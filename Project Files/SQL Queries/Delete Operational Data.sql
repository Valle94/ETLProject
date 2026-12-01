-- =====================================================
-- DELETE ALL DATA FROM LMSOperational
-- Order matters: delete child tables before parent tables
-- =====================================================

USE LMSOperational;
GO

-- Disable foreign key checks temporarily (cleaner deletion)
-- This avoids having to delete in exact order
EXEC sp_MSforeachtable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL';
GO

-- Delete all data from all tables
DELETE FROM Review;
DELETE FROM Reservation;
DELETE FROM Borrowing;
DELETE FROM BookCategory;
DELETE FROM Book;
DELETE FROM Member;
DELETE FROM Category;
DELETE FROM Author;
GO

-- Re-enable foreign key checks
EXEC sp_MSforeachtable 'ALTER TABLE ? CHECK CONSTRAINT ALL';
GO

-- =====================================================
-- VERIFICATION
-- =====================================================
SELECT 'All data deleted from LMSOperational.' AS Status;
SELECT 
    (SELECT COUNT(*) FROM Author) AS AuthorCount,
    (SELECT COUNT(*) FROM Book) AS BookCount,
    (SELECT COUNT(*) FROM Member) AS MemberCount,
    (SELECT COUNT(*) FROM Category) AS CategoryCount,
    (SELECT COUNT(*) FROM Borrowing) AS BorrowingCount,
    (SELECT COUNT(*) FROM Reservation) AS ReservationCount,
    (SELECT COUNT(*) FROM Review) AS ReviewCount;
GO