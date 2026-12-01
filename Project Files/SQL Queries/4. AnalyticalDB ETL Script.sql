-- =====================================================
-- LOAD DATA WAREHOUSE TABLES
-- Database: LMSAnalytical
-- Source: LMSOperational
-- =====================================================

USE LMSAnalytical;
GO

-- =====================================================
-- DELETE ALL TABLES BEFORE LOAD (idempotency)
-- Using DELETE instead of TRUNCATE to avoid FK constraints
-- Order matters: facts first, then dimensions
-- =====================================================

DELETE FROM FactReservation;
DELETE FROM FactReview;
DELETE FROM FactBorrowing;
DELETE FROM DimDate;
DELETE FROM DimCategory;
DELETE FROM DimMember;
DELETE FROM DimBook;
DELETE FROM DimAuthor;
GO

-- =====================================================
-- RESEED IDENTITY COLUMNS (start from 1 again)
-- =====================================================

DBCC CHECKIDENT ('DimAuthor', RESEED, 0);
DBCC CHECKIDENT ('DimBook', RESEED, 0);
DBCC CHECKIDENT ('DimCategory', RESEED, 0);
DBCC CHECKIDENT ('DimMember', RESEED, 0);
DBCC CHECKIDENT ('FactBorrowing', RESEED, 0);
DBCC CHECKIDENT ('FactReview', RESEED, 0);
DBCC CHECKIDENT ('FactReservation', RESEED, 0);
GO

-- =====================================================
-- 1. LOAD DIMDATE (generated calendar table)
-- Range: Jan 1, 2022 to Dec 31, 2026
-- =====================================================

DECLARE @StartDate DATE = '2022-01-01';
DECLARE @EndDate DATE = '2026-12-31';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate (
        DateKey,
        FullDate,
        Year,
        Month,
        MonthName,
        Quarter,
        DayOfMonth,
        Weekday
    )
    VALUES (
        CONVERT(INT, FORMAT(@StartDate, 'yyyyMMdd')),
        @StartDate,
        YEAR(@StartDate),
        MONTH(@StartDate),
        DATENAME(MONTH, @StartDate),
        DATEPART(QUARTER, @StartDate),
        DAY(@StartDate),
        DATENAME(WEEKDAY, @StartDate)
    );
    
    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;
GO

-- =====================================================
-- 2. LOAD DIMAUTHOR (from LMSOperational)
-- =====================================================

INSERT INTO DimAuthor (AuthorID, Name, Nationality, BirthYear)
SELECT AuthorID, Name, Nationality, BirthYear
FROM LMSOperational.dbo.Author;
GO

-- =====================================================
-- 3. LOAD DIMBOOK (from LMSOperational)
-- =====================================================

INSERT INTO DimBook (BookID, Title, AuthorName, ISBN, Genre, PublishedYear )
SELECT 
    b.BookID, 
    b.Title, 
    da.Name,
    b.ISBN, 
    b.Genre, 
    b.PublishedYear
FROM LMSOperational.dbo.Book b
INNER JOIN DimAuthor da ON da.AuthorID = b.AuthorID;
GO

-- =====================================================
-- 4. LOAD DIMCATEGORY (from LMSOperational)
-- =====================================================

INSERT INTO DimCategory (CategoryID, CategoryName)
SELECT CategoryID, CategoryName
FROM LMSOperational.dbo.Category;
GO

-- =====================================================
-- 5. LOAD DIMMEMBER (from LMSOperational)
-- TenureCategory derived based on current date (May 1, 2026)
-- =====================================================

DECLARE @CurrentDate DATE = '2026-05-01';

INSERT INTO DimMember (MemberID, FirstName, LastName, Email, PhoneNumber, MembershipDate, TenureCategory)
SELECT 
    MemberID,
    FirstName,
    LastName,
    Email,
    PhoneNumber,
    MembershipDate,
    CASE
        WHEN DATEDIFF(MONTH, MembershipDate, @CurrentDate) <= 6 THEN '0-6 months'
        WHEN DATEDIFF(MONTH, MembershipDate, @CurrentDate) <= 12 THEN '6-12 months'
        WHEN DATEDIFF(MONTH, MembershipDate, @CurrentDate) <= 24 THEN '1-2 years'
        ELSE '2+ years'
    END AS TenureCategory
FROM LMSOperational.dbo.Member;
GO

-- =====================================================
-- 6. LOAD FACTBORROWING
-- Requires: DimBook, DimAuthor, DimCategory, DimMember, DimDate
-- Derives: DaysBorrowed, IsLate
-- =====================================================

INSERT INTO FactBorrowing (
    BookKey,
    AuthorKey,
    CategoryKey,
    MemberKey,
    BorrowDateKey,
    ReturnDateKey,
    DaysBorrowed,
    IsLate,
    BorrowCount
)
SELECT
    b.BookKey,
    a.AuthorKey,
    cat.CategoryKey,
    m.MemberKey,
    bor.DateKey AS BorrowDateKey,
    ret.DateKey AS ReturnDateKey,
    CASE 
        WHEN b2.ReturnDate IS NOT NULL THEN DATEDIFF(DAY, b2.BorrowDate, b2.ReturnDate)
        ELSE NULL
    END AS DaysBorrowed,
    CASE
        -- Returned late
        WHEN b2.ReturnDate IS NOT NULL AND b2.ReturnDate > DATEADD(DAY, 14, b2.BorrowDate) THEN 1
        -- Not returned yet and overdue (DueDate < CurrentDate)
        WHEN b2.ReturnDate IS NULL AND DATEADD(DAY, 14, b2.BorrowDate) < '2026-05-01' THEN 1
        ELSE 0
    END AS IsLate,
    1 AS BorrowCount
FROM LMSOperational.dbo.Borrowing b2
INNER JOIN DimBook b ON b.BookID = b2.BookID
INNER JOIN DimAuthor a ON a.AuthorID = (
    SELECT AuthorID FROM LMSOperational.dbo.Book WHERE BookID = b2.BookID
)
INNER JOIN DimCategory cat ON cat.CategoryID = (
    SELECT TOP 1 bc.CategoryID 
    FROM LMSOperational.dbo.BookCategory bc 
    WHERE bc.BookID = b2.BookID
    ORDER BY bc.CategoryID
)
INNER JOIN DimMember m ON m.MemberID = b2.MemberID
INNER JOIN DimDate bor ON bor.FullDate = b2.BorrowDate
LEFT JOIN DimDate ret ON ret.FullDate = b2.ReturnDate;
GO

-- =====================================================
-- 7. LOAD FACTREVIEW
-- Requires: DimBook, DimCategory, DimMember, DimDate
-- =====================================================

INSERT INTO FactReview (
    BookKey,
    CategoryKey,
    MemberKey,
    ReviewDateKey,
    Rating,
    ReviewCount
)
SELECT
    b.BookKey,
    cat.CategoryKey,
    m.MemberKey,
    d.DateKey,
    r.Rating,
    1 AS ReviewCount
FROM LMSOperational.dbo.Review r
INNER JOIN DimBook b ON b.BookID = r.BookID
INNER JOIN DimCategory cat ON cat.CategoryID = (
    SELECT TOP 1 bc.CategoryID 
    FROM LMSOperational.dbo.BookCategory bc 
    WHERE bc.BookID = r.BookID
    ORDER BY bc.CategoryID
)
INNER JOIN DimMember m ON m.MemberID = r.MemberID
INNER JOIN DimDate d ON d.FullDate = r.ReviewDate;
GO

-- =====================================================
-- 8. LOAD FACTRESERVATION
-- Requires: DimBook, DimMember, DimDate
-- Derives: WasBorrowed, DaysUntilBorrowed
-- Matching rule: Borrowing within 30 days of reservation by same member+book
-- =====================================================

INSERT INTO FactReservation (
    BookKey,
    MemberKey,
    ReservationDateKey,
    ConversionDateKey,
    WasBorrowed,
    DaysUntilBorrowed,
    ReservationCount
)
SELECT
    b.BookKey,
    m.MemberKey,
    resDate.DateKey AS ReservationDateKey,
    convDate.DateKey AS ConversionDateKey,
    CASE WHEN conv.BorrowID IS NOT NULL THEN 1 ELSE 0 END AS WasBorrowed,
    CASE 
        WHEN conv.BorrowID IS NOT NULL THEN DATEDIFF(DAY, r.ReservationDate, conv.BorrowDate)
        ELSE NULL
    END AS DaysUntilBorrowed,
    1 AS ReservationCount
FROM LMSOperational.dbo.Reservation r
INNER JOIN DimBook b ON b.BookID = r.BookID
INNER JOIN DimMember m ON m.MemberID = r.MemberID
INNER JOIN DimDate resDate ON resDate.FullDate = r.ReservationDate
LEFT JOIN LMSOperational.dbo.Borrowing conv ON 
    conv.BookID = r.BookID 
    AND conv.MemberID = r.MemberID
    AND conv.BorrowDate > r.ReservationDate
    AND DATEDIFF(DAY, r.ReservationDate, conv.BorrowDate) <= 30
LEFT JOIN DimDate convDate ON convDate.FullDate = conv.BorrowDate;
GO

-- =====================================================
-- 9. VERIFICATION (row counts)
-- =====================================================

-- Dimension row counts
SELECT 'DimAuthor' AS TableName, COUNT(*) AS TotalRows FROM DimAuthor;
SELECT 'DimBook' AS TableName, COUNT(*) AS TotalRows FROM DimBook;
SELECT 'DimCategory' AS TableName, COUNT(*) AS TotalRows FROM DimCategory;
SELECT 'DimMember' AS TableName, COUNT(*) AS TotalRows FROM DimMember;
SELECT 'DimDate' AS TableName, COUNT(*) AS TotalRows FROM DimDate;

-- Fact row counts
SELECT 'FactBorrowing' AS TableName, COUNT(*) AS TotalRows FROM FactBorrowing;
SELECT 'FactReview' AS TableName, COUNT(*) AS TotalRows FROM FactReview;
SELECT 'FactReservation' AS TableName, COUNT(*) AS TotalRows FROM FactReservation;
GO

-- =====================================================
-- 10. SAMPLE DATA VERIFICATION
-- =====================================================

-- Sample from FactBorrowing
SELECT TOP 5 
    f.BorrowingKey,
    bk.Title AS BookTitle,
    a.Name AS AuthorName,
    cat.CategoryName,
    mem.FirstName + ' ' + mem.LastName AS MemberName,
    bor.FullDate AS BorrowDate,
    ret.FullDate AS ReturnDate,
    f.DaysBorrowed,
    f.IsLate
FROM FactBorrowing f
INNER JOIN DimBook bk ON bk.BookKey = f.BookKey
INNER JOIN DimAuthor a ON a.AuthorKey = f.AuthorKey
INNER JOIN DimCategory cat ON cat.CategoryKey = f.CategoryKey
INNER JOIN DimMember mem ON mem.MemberKey = f.MemberKey
INNER JOIN DimDate bor ON bor.DateKey = f.BorrowDateKey
LEFT JOIN DimDate ret ON ret.DateKey = f.ReturnDateKey
ORDER BY f.BorrowingKey;
GO

-- Sample from FactReservation
SELECT TOP 5 
    r.ReservationKey,
    bk.Title AS BookTitle,
    mem.FirstName + ' ' + mem.LastName AS MemberName,
    resDate.FullDate AS ReservationDate,
    convDate.FullDate AS ConversionDate,
    r.WasBorrowed,
    r.DaysUntilBorrowed
FROM FactReservation r
INNER JOIN DimBook bk ON bk.BookKey = r.BookKey
INNER JOIN DimMember mem ON mem.MemberKey = r.MemberKey
INNER JOIN DimDate resDate ON resDate.DateKey = r.ReservationDateKey
LEFT JOIN DimDate convDate ON convDate.DateKey = r.ConversionDateKey
ORDER BY r.ReservationKey;
GO