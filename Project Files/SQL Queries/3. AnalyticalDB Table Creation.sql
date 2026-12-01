-- =====================================================
-- CREATE ANALYTICAL DATA WAREHOUSE DATABASE
-- =====================================================

-- Create the database if it doesn't exist
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'LMSAnalytical')
BEGIN
    CREATE DATABASE LMSAnalytical;
END;
GO

USE LMSAnalytical;
GO

-- =====================================================
-- DROP EXISTING TABLES (if re-running)
-- Order matters: drop facts first (children), then dimensions
-- =====================================================

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'FactReservation')
    DROP TABLE FactReservation;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'FactReview')
    DROP TABLE FactReview;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'FactBorrowing')
    DROP TABLE FactBorrowing;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'DimDate')
    DROP TABLE DimDate;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'DimCategory')
    DROP TABLE DimCategory;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'DimMember')
    DROP TABLE DimMember;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'DimBook')
    DROP TABLE DimBook;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'DimAuthor')
    DROP TABLE DimAuthor;
GO

-- =====================================================
-- DIMENSION TABLES
-- =====================================================

-- DimAuthor (matches operational Author columns + surrogate key)
CREATE TABLE DimAuthor (
    AuthorKey INT IDENTITY(1,1) PRIMARY KEY,
    AuthorID INT NOT NULL,
    Name VARCHAR(255),
    Nationality VARCHAR(100),
    BirthYear INT
);
GO

-- DimBook (matches operational Book columns + surrogate key)
CREATE TABLE DimBook (
    BookKey INT IDENTITY(1,1) PRIMARY KEY,
    BookID INT NOT NULL,
    Title VARCHAR(255),
    AuthorName VARCHAR(255),
    ISBN VARCHAR(50),
    Genre VARCHAR(100),
    PublishedYear INT
);
GO

-- DimMember (matches operational Member columns + surrogate key + derived TenureCategory)
CREATE TABLE DimMember (
    MemberKey INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    Email VARCHAR(255),
    PhoneNumber VARCHAR(50),
    MembershipDate DATE,
    TenureCategory VARCHAR(20)  -- Derived: '0-6 months', '6-12 months', '1-2 years', '2+ years'
);
GO

-- DimCategory (matches operational Category columns + surrogate key)
CREATE TABLE DimCategory (
    CategoryKey INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT NOT NULL,
    CategoryName VARCHAR(100)
);
GO

-- DimDate (calendar dimension - generated, not from operational)
CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,  -- YYYYMMDD format
    FullDate DATE NOT NULL,
    Year INT NOT NULL,
    Month INT NOT NULL,
    MonthName VARCHAR(20) NOT NULL,
    Quarter INT NOT NULL,
    DayOfMonth INT NOT NULL,
    Weekday VARCHAR(10) NOT NULL
);
GO

-- =====================================================
-- FACT TABLES
-- =====================================================

-- FactBorrowing
CREATE TABLE FactBorrowing (
    BorrowingKey INT IDENTITY(1,1) PRIMARY KEY,
    BookKey INT NOT NULL,
    AuthorKey INT NOT NULL,
    CategoryKey INT NOT NULL,
    MemberKey INT NOT NULL,
    BorrowDateKey INT NOT NULL,
    ReturnDateKey INT NULL,  -- NULL if not yet returned
    DaysBorrowed INT NULL,   -- NULL if not yet returned
    IsLate BIT NOT NULL,
    BorrowCount INT NOT NULL  -- Always 1
);
GO

-- FactReview
CREATE TABLE FactReview (
    ReviewKey INT IDENTITY(1,1) PRIMARY KEY,
    BookKey INT NOT NULL,
    CategoryKey INT NOT NULL,
    MemberKey INT NOT NULL,
    ReviewDateKey INT NOT NULL,
    Rating INT NOT NULL,  -- 1-5
    ReviewCount INT NOT NULL  -- Always 1
);
GO

-- FactReservation
CREATE TABLE FactReservation (
    ReservationKey INT IDENTITY(1,1) PRIMARY KEY,
    BookKey INT NOT NULL,
    MemberKey INT NOT NULL,
    ReservationDateKey INT NOT NULL,
    ConversionDateKey INT NULL,  -- NULL if not converted to borrowing
    WasBorrowed BIT NOT NULL,
    DaysUntilBorrowed INT NULL,  -- NULL if not converted
    ReservationCount INT NOT NULL  -- Always 1
);
GO

-- =====================================================
-- FOREIGN KEY CONSTRAINTS
-- =====================================================

-- FactBorrowing FKs
ALTER TABLE FactBorrowing ADD CONSTRAINT FK_FactBorrowing_DimBook
    FOREIGN KEY (BookKey) REFERENCES DimBook(BookKey);
ALTER TABLE FactBorrowing ADD CONSTRAINT FK_FactBorrowing_DimAuthor
    FOREIGN KEY (AuthorKey) REFERENCES DimAuthor(AuthorKey);
ALTER TABLE FactBorrowing ADD CONSTRAINT FK_FactBorrowing_DimCategory
    FOREIGN KEY (CategoryKey) REFERENCES DimCategory(CategoryKey);
ALTER TABLE FactBorrowing ADD CONSTRAINT FK_FactBorrowing_DimMember
    FOREIGN KEY (MemberKey) REFERENCES DimMember(MemberKey);
ALTER TABLE FactBorrowing ADD CONSTRAINT FK_FactBorrowing_BorrowDate
    FOREIGN KEY (BorrowDateKey) REFERENCES DimDate(DateKey);
ALTER TABLE FactBorrowing ADD CONSTRAINT FK_FactBorrowing_ReturnDate
    FOREIGN KEY (ReturnDateKey) REFERENCES DimDate(DateKey);

-- FactReview FKs
ALTER TABLE FactReview ADD CONSTRAINT FK_FactReview_DimBook
    FOREIGN KEY (BookKey) REFERENCES DimBook(BookKey);
ALTER TABLE FactReview ADD CONSTRAINT FK_FactReview_DimCategory
    FOREIGN KEY (CategoryKey) REFERENCES DimCategory(CategoryKey);
ALTER TABLE FactReview ADD CONSTRAINT FK_FactReview_DimMember
    FOREIGN KEY (MemberKey) REFERENCES DimMember(MemberKey);
ALTER TABLE FactReview ADD CONSTRAINT FK_FactReview_ReviewDate
    FOREIGN KEY (ReviewDateKey) REFERENCES DimDate(DateKey);

-- FactReservation FKs
ALTER TABLE FactReservation ADD CONSTRAINT FK_FactReservation_DimBook
    FOREIGN KEY (BookKey) REFERENCES DimBook(BookKey);
ALTER TABLE FactReservation ADD CONSTRAINT FK_FactReservation_DimMember
    FOREIGN KEY (MemberKey) REFERENCES DimMember(MemberKey);
ALTER TABLE FactReservation ADD CONSTRAINT FK_FactReservation_ReservationDate
    FOREIGN KEY (ReservationDateKey) REFERENCES DimDate(DateKey);
ALTER TABLE FactReservation ADD CONSTRAINT FK_FactReservation_ConversionDate
    FOREIGN KEY (ConversionDateKey) REFERENCES DimDate(DateKey);
GO

-- =====================================================
-- VERIFICATION
-- =====================================================

-- List all tables in the database
SELECT 
    t.name AS TableName,
    CASE 
        WHEN t.name LIKE 'Dim%' THEN 'Dimension'
        ELSE 'Fact'
    END AS TableType
FROM sys.tables t
ORDER BY TableType, TableName;
GO