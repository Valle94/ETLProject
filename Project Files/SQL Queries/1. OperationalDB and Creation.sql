-- =====================================================
-- CREATE OPERATIONAL DATABASE
-- =====================================================

-- Create the database if it doesn't exist
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'LMSOperational')
BEGIN
    CREATE DATABASE LMSOperational;
END;
GO

USE LMSOperational;
GO

-- =====================================================
-- DROP EXISTING TABLES (if re-running)
-- Order matters: drop tables with foreign keys first
-- =====================================================

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Review')
    DROP TABLE Review;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'BookCategory')
    DROP TABLE BookCategory;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Reservation')
    DROP TABLE Reservation;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Borrowing')
    DROP TABLE Borrowing;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Member')
    DROP TABLE Member;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Book')
    DROP TABLE Book;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Category')
    DROP TABLE Category;
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Author')
    DROP TABLE Author;
GO

-- =====================================================
-- AUTHOR TABLE
-- =====================================================
CREATE TABLE Author (
    AuthorID INT PRIMARY KEY,
    Name VARCHAR(255),
    Nationality VARCHAR(100),
    BirthYear INT
);
GO

-- =====================================================
-- BOOK TABLE
-- =====================================================
CREATE TABLE Book (
    BookID INT PRIMARY KEY,
    Title VARCHAR(255),
    AuthorID INT,
    Genre VARCHAR(100),
    PublishedYear INT,
    ISBN VARCHAR(50),
    FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID)
);
GO

-- =====================================================
-- MEMBER TABLE
-- =====================================================
CREATE TABLE Member (
    MemberID INT PRIMARY KEY,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    Email VARCHAR(255),
    PhoneNumber VARCHAR(50),
    MembershipDate DATE
);
GO

-- =====================================================
-- BORROWING TABLE (with DueDate)
-- =====================================================
CREATE TABLE Borrowing (
    BorrowID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    BorrowDate DATE,
    DueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Book(BookID),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);
GO

-- =====================================================
-- RESERVATION TABLE
-- =====================================================
CREATE TABLE Reservation (
    ReservationID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    ReservationDate DATE,
    FOREIGN KEY (BookID) REFERENCES Book(BookID),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);
GO

-- =====================================================
-- CATEGORY TABLE
-- =====================================================
CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);
GO

-- =====================================================
-- BOOKCATEGORY TABLE (many-to-many bridge)
-- =====================================================
CREATE TABLE BookCategory (
    BookID INT,
    CategoryID INT,
    PRIMARY KEY (BookID, CategoryID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);
GO

-- =====================================================
-- REVIEW TABLE
-- =====================================================
CREATE TABLE Review (
    ReviewID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    Rating INT,
    Comment TEXT,
    ReviewDate DATE,
    FOREIGN KEY (BookID) REFERENCES Book(BookID),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);
GO

-- =====================================================
-- VERIFICATION
-- =====================================================
SELECT 'Operational database created successfully.' AS Status;
SELECT COUNT(*) AS AuthorCount FROM Author;
SELECT COUNT(*) AS BookCount FROM Book;
SELECT COUNT(*) AS MemberCount FROM Member;
SELECT COUNT(*) AS CategoryCount FROM Category;
GO