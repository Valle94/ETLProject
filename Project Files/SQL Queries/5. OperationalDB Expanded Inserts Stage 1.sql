-- =====================================================
-- STAGE 1: EXPAND OPERATIONAL DATA
-- Database: LMSOperational
-- Goal: ~500 rows per fact table (Borrowing, Review, Reservation)
-- Time Period: 2022-01-01 to 2026-05-01
-- =====================================================

USE LMSOperational;
GO

-- =====================================================
-- 1. EXPAND AUTHORS (Add 15 more → total 25)
-- =====================================================

INSERT INTO Author VALUES (11, 'Ernest Hemingway', 'American', 1899);
INSERT INTO Author VALUES (12, 'Virginia Woolf', 'British', 1882);
INSERT INTO Author VALUES (13, 'F. Scott Fitzgerald', 'American', 1896);
INSERT INTO Author VALUES (14, 'Leo Tolstoy', 'Russian', 1828);
INSERT INTO Author VALUES (15, 'Charles Dickens', 'British', 1812);
INSERT INTO Author VALUES (16, 'Harper Lee', 'American', 1926);
INSERT INTO Author VALUES (17, 'Gabriel Garcia Marquez', 'Colombian', 1927);
INSERT INTO Author VALUES (18, 'Toni Morrison', 'American', 1931);
INSERT INTO Author VALUES (19, 'Ray Bradbury', 'American', 1920);
INSERT INTO Author VALUES (20, 'Kurt Vonnegut', 'American', 1922);
INSERT INTO Author VALUES (21, 'Neil Gaiman', 'British', 1960);
INSERT INTO Author VALUES (22, 'Ursula K. Le Guin', 'American', 1929);
INSERT INTO Author VALUES (23, 'Terry Pratchett', 'British', 1948);
INSERT INTO Author VALUES (24, 'Philip K. Dick', 'American', 1928);
INSERT INTO Author VALUES (25, 'Margaret Atwood', 'Canadian', 1939);
GO

-- =====================================================
-- 2. EXPAND BOOKS (Add 20 more → total 32)
-- =====================================================

INSERT INTO Book VALUES (13, 'The Old Man and the Sea', 11, 'Literary Fiction', 1952, '9780684801223');
INSERT INTO Book VALUES (14, 'Mrs Dalloway', 12, 'Literary Fiction', 1925, '9780156628709');
INSERT INTO Book VALUES (15, 'The Great Gatsby', 13, 'Literary Fiction', 1925, '9780743273565');
INSERT INTO Book VALUES (16, 'Anna Karenina', 14, 'Classic', 1878, '9780143035008');
INSERT INTO Book VALUES (17, 'A Tale of Two Cities', 15, 'Classic', 1859, '9780141439600');
INSERT INTO Book VALUES (18, 'To Kill a Mockingbird', 16, 'Literary Fiction', 1960, '9780061120084');
INSERT INTO Book VALUES (19, 'One Hundred Years of Solitude', 17, 'Magical Realism', 1967, '9780060883287');
INSERT INTO Book VALUES (20, 'Beloved', 18, 'Literary Fiction', 1987, '9781400033416');
INSERT INTO Book VALUES (21, 'Fahrenheit 451', 19, 'Dystopian', 1953, '9781451673319');
INSERT INTO Book VALUES (22, 'Slaughterhouse-Five', 20, 'Science Fiction', 1969, '9780385333849');
INSERT INTO Book VALUES (23, 'American Gods', 21, 'Fantasy', 2001, '9780062572233');
INSERT INTO Book VALUES (24, 'The Left Hand of Darkness', 22, 'Science Fiction', 1969, '9780441478125');
INSERT INTO Book VALUES (25, 'Good Omens', 23, 'Fantasy', 1990, '9780060853983');
INSERT INTO Book VALUES (26, 'Do Androids Dream of Electric Sheep?', 24, 'Science Fiction', 1968, '9780345404473');
INSERT INTO Book VALUES (27, 'The Handmaid''s Tale', 25, 'Dystopian', 1985, '9780385490818');
INSERT INTO Book VALUES (28, 'The Name of the Wind', 21, 'Fantasy', 2007, '9780756404741');
INSERT INTO Book VALUES (29, 'The Martian', 7, 'Science Fiction', 2011, '9780553418026');
INSERT INTO Book VALUES (30, 'Project Hail Mary', 7, 'Science Fiction', 2021, '9780593135204');
INSERT INTO Book VALUES (31, 'Dune', 6, 'Science Fiction', 1965, '9780441013593');
INSERT INTO Book VALUES (32, 'The Road', 4, 'Dystopian', 2006, '9780307387899');
GO

-- =====================================================
-- 3. EXPAND MEMBERS (Add 20 more → total 28)
-- =====================================================

INSERT INTO Member VALUES (9, 'Ian', 'Curtis', 'ianc@example.com', '3155551007', '2021-01-15');
INSERT INTO Member VALUES (10, 'Debbie', 'Harry', 'debbieh@example.com', '3155551008', '2021-06-20');
INSERT INTO Member VALUES (11, 'David', 'Byrne', 'davidb@example.com', '3155551009', '2022-02-10');
INSERT INTO Member VALUES (12, 'Stevie', 'Nicks', 'stevien@example.com', '3155551010', '2022-08-05');
INSERT INTO Member VALUES (13, 'Tom', 'Waits', 'tomw@example.com', '3155551011', '2023-01-30');
INSERT INTO Member VALUES (14, 'Patti', 'Smith', 'pattis@example.com', '3155551012', '2023-07-18');
INSERT INTO Member VALUES (15, 'Bruce', 'Springsteen', 'bruces@example.com', '3155551013', '2024-03-12');
INSERT INTO Member VALUES (16, 'Joni', 'Mitchell', 'jonim@example.com', '3155551014', '2024-09-25');
INSERT INTO Member VALUES (17, 'Prince', 'Rogers', 'princer@example.com', '3155551015', '2025-01-05');
INSERT INTO Member VALUES (18, 'Bjork', 'Gudmundsdottir', 'bjorkg@example.com', '3155551016', '2025-04-20');
INSERT INTO Member VALUES (19, 'Thom', 'Yorke', 'thomy@example.com', '3155551017', '2025-08-14');
INSERT INTO Member VALUES (20, 'Florence', 'Welch', 'florencew@example.com', '3155551018', '2025-11-01');
INSERT INTO Member VALUES (21, 'Kendrick', 'Lamar', 'kendrickl@example.com', '3155551019', '2026-01-10');
INSERT INTO Member VALUES (22, 'Taylor', 'Swift', 'taylors@example.com', '3155551020', '2026-02-14');
INSERT INTO Member VALUES (23, 'Billie', 'Eilish', 'billiee@example.com', '3155551021', '2026-03-01');
INSERT INTO Member VALUES (24, 'Robert', 'Smith', 'roberts@example.com', '3155551022', '2021-11-30');
INSERT INTO Member VALUES (25, 'Siouxsie', 'Sioux', 'siouxsies@example.com', '3155551023', '2022-12-12');
INSERT INTO Member VALUES (26, 'Nick', 'Cave', 'nickc@example.com', '3155551024', '2023-09-09');
INSERT INTO Member VALUES (27, 'Lana', 'Del Rey', 'lanad@example.com', '3155551025', '2024-06-01');
INSERT INTO Member VALUES (28, 'Hozier', 'Byrne', 'hozierb@example.com', '3155551026', '2025-10-10');
GO

-- =====================================================
-- 4. UPDATE BOOKCATEGORY for new books (NO DUPLICATES)
-- Using IF NOT EXISTS to avoid primary key violations
-- =====================================================

-- Books 1-12 already have categories from initial insert
-- Adding categories for new books (13-32)

INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, CategoryID FROM (VALUES
    (13, 1), (14, 1), (15, 1), (16, 2), (17, 2), (18, 1),
    (19, 1), (20, 1), (21, 2), (22, 3), (23, 3), (24, 3),
    (25, 3), (26, 3), (27, 2), (28, 3), (29, 3), (30, 3),
    (31, 3), (32, 2)
) AS NewCategories(BookID, CategoryID)
WHERE NOT EXISTS (
    SELECT 1 FROM BookCategory bc 
    WHERE bc.BookID = NewCategories.BookID AND bc.CategoryID = NewCategories.CategoryID
);
GO

-- =====================================================
-- 5. GENERATE ~500 BORROWINGS (2022-01-01 to 2026-05-01)
-- =====================================================

DECLARE @BorrowID INT = (SELECT ISNULL(MAX(BorrowID), 0) FROM Borrowing) + 1;
DECLARE @TargetCount INT = 500;
DECLARE @CurrentCount INT = 0;
DECLARE @BorrowBookID INT;
DECLARE @BorrowMemberID INT;
DECLARE @BorrowDate DATE;
DECLARE @BorrowDueDate DATE;
DECLARE @BorrowReturnDate DATE;
DECLARE @BorrowMonthNum INT;
DECLARE @BorrowLateProb DECIMAL(5,2);

WHILE @CurrentCount < @TargetCount
BEGIN
    -- Weighted random: 60% chance for popular books
    IF RAND() < 0.6
    BEGIN
        SELECT TOP 1 @BorrowBookID = BookID FROM (
            VALUES (1),(7),(8),(10),(23),(24),(25),(28),(29),(30),(31)
        ) AS Popular(BookID)
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @BorrowBookID = BookID FROM Book
        WHERE BookID NOT IN (1,7,8,10,23,24,25,28,29,30,31)
        ORDER BY NEWID();
    END

    -- Member selection: active members more likely
    IF RAND() < 0.7
    BEGIN
        SELECT TOP 1 @BorrowMemberID = MemberID FROM Member
        WHERE MembershipDate < DATEADD(MONTH, -6, '2026-05-01')
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @BorrowMemberID = MemberID FROM Member
        ORDER BY NEWID();
    END

    -- Random date within range (biased toward recent months)
    IF RAND() < 0.4
        SET @BorrowDate = DATEADD(DAY, RAND() * 365, '2024-01-01')
    ELSE IF RAND() < 0.7
        SET @BorrowDate = DATEADD(DAY, RAND() * 365, '2023-01-01')
    ELSE
        SET @BorrowDate = DATEADD(DAY, RAND() * 730, '2022-01-01');

    SET @BorrowDueDate = DATEADD(DAY, 14, @BorrowDate);
    SET @BorrowMonthNum = MONTH(@BorrowDate);
    
    -- Return probability: 85% overall
    IF RAND() < 0.85
    BEGIN
        -- Late probability higher in Dec/Jan
        IF @BorrowMonthNum IN (12, 1)
            SET @BorrowLateProb = 0.35;
        ELSE
            SET @BorrowLateProb = 0.20;
        
        IF RAND() < @BorrowLateProb
            SET @BorrowReturnDate = DATEADD(DAY, 15 + (RAND() * 14), @BorrowDueDate);
        ELSE
            SET @BorrowReturnDate = DATEADD(DAY, RAND() * 13, @BorrowDueDate);
    END
    ELSE
        SET @BorrowReturnDate = NULL;

    INSERT INTO Borrowing VALUES (
        @BorrowID, @BorrowBookID, @BorrowMemberID, @BorrowDate, @BorrowDueDate, @BorrowReturnDate
    );

    SET @BorrowID = @BorrowID + 1;
    SET @CurrentCount = @CurrentCount + 1;
END
GO

-- =====================================================
-- 6. GENERATE ~500 REVIEWS
-- =====================================================

DECLARE @ReviewID INT = (SELECT ISNULL(MAX(ReviewID), 0) FROM Review) + 1;
DECLARE @TargetReviews INT = 500;
DECLARE @CurrentReviews INT = 0;
DECLARE @ReviewBookID INT;
DECLARE @ReviewMemberID INT;
DECLARE @ReviewDate DATE;
DECLARE @ReviewRating INT;
DECLARE @ReviewGenre VARCHAR(100);
DECLARE @ReviewComment VARCHAR(255);

WHILE @CurrentReviews < @TargetReviews
BEGIN
    -- Weighted random book for reviews
    IF RAND() < 0.6
    BEGIN
        SELECT TOP 1 @ReviewBookID = BookID FROM (
            VALUES (1),(7),(8),(10),(23),(24),(25),(28),(29),(30),(31)
        ) AS Popular(BookID)
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @ReviewBookID = BookID FROM Book
        WHERE BookID NOT IN (1,7,8,10,23,24,25,28,29,30,31)
        ORDER BY NEWID();
    END

    SELECT TOP 1 @ReviewMemberID = MemberID FROM Member ORDER BY NEWID();
    SET @ReviewDate = DATEADD(DAY, RAND() * 1200, '2022-01-01');
    
    SELECT @ReviewGenre = Genre FROM Book WHERE BookID = @ReviewBookID;
    
    -- Rating based on genre
    IF @ReviewGenre IN ('Fantasy', 'Science Fiction')
        SET @ReviewRating = 4 + CAST(RAND() * 2 AS INT);
    ELSE IF @ReviewGenre = 'Horror'
        SET @ReviewRating = 3 + CAST(RAND() * 2 AS INT);
    ELSE
        SET @ReviewRating = 3 + CAST(RAND() * 3 AS INT);

    -- Comments
    IF RAND() < 0.5
    BEGIN
        SET @ReviewComment = CASE @ReviewRating
            WHEN 5 THEN 'Absolutely loved this book! Highly recommend.'
            WHEN 4 THEN 'Really enjoyed it. Great read.'
            WHEN 3 THEN 'It was okay. Not my favorite but fine.'
            WHEN 2 THEN 'Disappointing. Expected more.'
            ELSE 'Did not enjoy this at all.'
        END;
    END
    ELSE
    BEGIN
        SET @ReviewComment = CASE CAST(RAND() * 4 AS INT)
            WHEN 0 THEN 'Interesting story and characters.'
            WHEN 1 THEN 'Well written but slow in parts.'
            WHEN 2 THEN 'Could not put it down!'
            WHEN 3 THEN 'A classic for a reason.'
            ELSE 'Would recommend to friends.'
        END;
    END

    INSERT INTO Review VALUES (
        @ReviewID, @ReviewBookID, @ReviewMemberID, @ReviewRating, @ReviewComment, @ReviewDate
    );

    SET @ReviewID = @ReviewID + 1;
    SET @CurrentReviews = @CurrentReviews + 1;
END
GO

-- =====================================================
-- 7. GENERATE ~500 RESERVATIONS WITH 75% CONVERSION RATE
-- This replaces the original Section 7 entirely
-- =====================================================

DECLARE @ReservationID INT = (SELECT ISNULL(MAX(ReservationID), 0) FROM Reservation) + 1;
DECLARE @TargetReservations INT = 500;
DECLARE @CurrentReservations INT = 0;
DECLARE @ResBookID INT;
DECLARE @ResMemberID INT;
DECLARE @ResDate DATE;

-- Create a temp table to store generated reservations
CREATE TABLE #NewReservations (
    ReservationID INT,
    BookID INT,
    MemberID INT,
    ReservationDate DATE
);

PRINT 'Generating ' + CAST(@TargetReservations AS VARCHAR) + ' reservations...';

WHILE @CurrentReservations < @TargetReservations
BEGIN
    -- Popular books get more reservations
    IF RAND() < 0.65
    BEGIN
        SELECT TOP 1 @ResBookID = BookID FROM (
            VALUES (1),(7),(8),(10),(23),(24),(25),(28),(29),(30),(31)
        ) AS Popular(BookID)
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @ResBookID = BookID FROM Book
        WHERE BookID NOT IN (1,7,8,10,23,24,25,28,29,30,31)
        ORDER BY NEWID();
    END

    SELECT TOP 1 @ResMemberID = MemberID FROM Member ORDER BY NEWID();
    SET @ResDate = DATEADD(DAY, RAND() * 1570, '2022-01-01');

    INSERT INTO #NewReservations VALUES (@ReservationID, @ResBookID, @ResMemberID, @ResDate);
    
    SET @ReservationID = @ReservationID + 1;
    SET @CurrentReservations = @CurrentReservations + 1;
END

-- Insert all reservations into the Reservation table
INSERT INTO Reservation (ReservationID, BookID, MemberID, ReservationDate)
SELECT ReservationID, BookID, MemberID, ReservationDate FROM #NewReservations;

PRINT 'Inserted ' + CAST(@@ROWCOUNT AS VARCHAR) + ' reservations.';

-- =====================================================
-- Generate borrowings for 75% of the new reservations
-- =====================================================

DECLARE @BorrowID INT = (SELECT ISNULL(MAX(BorrowID), 0) FROM Borrowing) + 1;
DECLARE @ToConvertCount INT = @TargetReservations * 0.75;

PRINT 'Generating borrowings for ' + CAST(@ToConvertCount AS VARCHAR) + ' reservations (75% conversion target)...';

WITH ToConvert AS (
    SELECT TOP (@ToConvertCount)
        ReservationID,
        BookID,
        MemberID,
        ReservationDate,
        DATEADD(DAY, 2 + (ABS(CHECKSUM(NEWID())) % 13), ReservationDate) AS BorrowDate  -- 2-14 days after reservation
    FROM #NewReservations
    ORDER BY NEWID()
)
INSERT INTO Borrowing (BorrowID, BookID, MemberID, BorrowDate, DueDate, ReturnDate)
SELECT 
    @BorrowID + ROW_NUMBER() OVER (ORDER BY ReservationDate),
    BookID,
    MemberID,
    BorrowDate,
    DATEADD(DAY, 14, BorrowDate) AS DueDate,
    CASE 
        WHEN ABS(CHECKSUM(NEWID())) % 100 < 80 
            THEN DATEADD(DAY, 10 + (ABS(CHECKSUM(NEWID())) % 5), BorrowDate)  -- Returned on time
        ELSE 
            DATEADD(DAY, 16 + (ABS(CHECKSUM(NEWID())) % 10), BorrowDate)      -- Returned late
    END AS ReturnDate
FROM ToConvert;

PRINT 'Added ' + CAST(@@ROWCOUNT AS VARCHAR) + ' new borrowings from reservations.';

-- Clean up
DROP TABLE #NewReservations;
GO

-- =====================================================
-- VERIFICATION
-- =====================================================
SELECT 'Stage 1 expansion complete.' AS Status;
SELECT 
    (SELECT COUNT(*) FROM Author) AS AuthorCount,
    (SELECT COUNT(*) FROM Book) AS BookCount,
    (SELECT COUNT(*) FROM Member) AS MemberCount,
    (SELECT COUNT(*) FROM Borrowing) AS BorrowingCount,
    (SELECT COUNT(*) FROM Review) AS ReviewCount,
    (SELECT COUNT(*) FROM Reservation) AS ReservationCount;
GO

-- View borrowing trend by year
SELECT 
    YEAR(BorrowDate) AS BorrowYear,
    COUNT(*) AS BorrowCount,
    AVG(CASE WHEN ReturnDate > DueDate THEN 1.0 ELSE 0 END) AS LateRate
FROM Borrowing
GROUP BY YEAR(BorrowDate)
ORDER BY BorrowYear;
GO