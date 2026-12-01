-- =====================================================
-- STAGE 2: EXPAND OPERATIONAL DATA TO THOUSANDS OF ROWS
-- Database: LMSOperational
-- Goal: ~5,000 borrowings, ~3,000 reviews, ~3,000 reservations
-- Time Period: 2022-01-01 to 2026-05-01
-- This script ADDS to existing data (no replacement)
-- =====================================================

USE LMSOperational;
GO

-- =====================================================
-- 1. EXPAND AUTHORS (Add real authors from various periods)
-- Target: ~100 total authors (add ~75 more)
-- =====================================================

-- Contemporary authors (born 1960-2000)
INSERT INTO Author VALUES (26, 'Chimamanda Ngozi Adichie', 'Nigerian', 1977);
INSERT INTO Author VALUES (27, 'Colson Whitehead', 'American', 1969);
INSERT INTO Author VALUES (28, 'Zadie Smith', 'British', 1975);
INSERT INTO Author VALUES (29, 'George Saunders', 'American', 1958);
INSERT INTO Author VALUES (30, 'Marilynne Robinson', 'American', 1943);
INSERT INTO Author VALUES (31, 'Cormac McCarthy', 'American', 1933);
INSERT INTO Author VALUES (32, 'Don DeLillo', 'American', 1936);
INSERT INTO Author VALUES (33, 'Thomas Pynchon', 'American', 1937);
INSERT INTO Author VALUES (34, 'Alice Munro', 'Canadian', 1931);
INSERT INTO Author VALUES (35, 'Salman Rushdie', 'British-Indian', 1948);
INSERT INTO Author VALUES (36, 'Haruki Murakami', 'Japanese', 1949);
INSERT INTO Author VALUES (37, 'Isabel Allende', 'Chilean', 1942);
INSERT INTO Author VALUES (38, 'Elena Ferrante', 'Italian', 1943);
INSERT INTO Author VALUES (39, 'Karl Ove Knausgaard', 'Norwegian', 1968);
INSERT INTO Author VALUES (40, 'Jonathan Franzen', 'American', 1959);
INSERT INTO Author VALUES (41, 'Jennifer Egan', 'American', 1962);
INSERT INTO Author VALUES (42, 'Michael Chabon', 'American', 1963);
INSERT INTO Author VALUES (43, 'Dave Eggers', 'American', 1970);
INSERT INTO Author VALUES (44, 'Junot Diaz', 'Dominican-American', 1968);
INSERT INTO Author VALUES (45, 'Louise Erdrich', 'American', 1954);

-- Classic and 20th century authors
INSERT INTO Author VALUES (46, 'James Joyce', 'Irish', 1882);
INSERT INTO Author VALUES (47, 'William Faulkner', 'American', 1897);
INSERT INTO Author VALUES (48, 'Herman Melville', 'American', 1819);
INSERT INTO Author VALUES (49, 'Emily Dickinson', 'American', 1830);
INSERT INTO Author VALUES (50, 'Walt Whitman', 'American', 1819);
INSERT INTO Author VALUES (51, 'Fyodor Dostoevsky', 'Russian', 1821);
INSERT INTO Author VALUES (52, 'Franz Kafka', 'Czech', 1883);
INSERT INTO Author VALUES (53, 'Marcel Proust', 'French', 1871);
INSERT INTO Author VALUES (54, 'Albert Camus', 'French', 1913);
INSERT INTO Author VALUES (55, 'Jean-Paul Sartre', 'French', 1905);
INSERT INTO Author VALUES (56, 'Simone de Beauvoir', 'French', 1908);
INSERT INTO Author VALUES (57, 'Vladimir Nabokov', 'Russian-American', 1899);
INSERT INTO Author VALUES (58, 'Jorge Luis Borges', 'Argentine', 1899);
INSERT INTO Author VALUES (59, 'Julio Cortazar', 'Argentine', 1914);
INSERT INTO Author VALUES (60, 'Gabriela Mistral', 'Chilean', 1889);
INSERT INTO Author VALUES (61, 'Pablo Neruda', 'Chilean', 1904);
INSERT INTO Author VALUES (62, 'Octavio Paz', 'Mexican', 1914);
INSERT INTO Author VALUES (63, 'Mario Vargas Llosa', 'Peruvian', 1936);
INSERT INTO Author VALUES (64, 'Carlos Fuentes', 'Mexican', 1928);
INSERT INTO Author VALUES (65, 'Cesar Aira', 'Argentine', 1949);

-- Science fiction and fantasy greats
INSERT INTO Author VALUES (66, 'Isaac Asimov', 'American', 1920);
INSERT INTO Author VALUES (67, 'Arthur C. Clarke', 'British', 1917);
INSERT INTO Author VALUES (68, 'Robert A. Heinlein', 'American', 1907);
INSERT INTO Author VALUES (69, 'Frank Herbert', 'American', 1920);
INSERT INTO Author VALUES (70, 'William Gibson', 'American', 1948);
INSERT INTO Author VALUES (71, 'Bruce Sterling', 'American', 1954);
INSERT INTO Author VALUES (72, 'Neal Stephenson', 'American', 1959);
INSERT INTO Author VALUES (73, 'Kim Stanley Robinson', 'American', 1952);
INSERT INTO Author VALUES (74, 'Octavia Butler', 'American', 1947);
INSERT INTO Author VALUES (75, 'Samuel R. Delany', 'American', 1942);
INSERT INTO Author VALUES (76, 'N.K. Jemisin', 'American', 1972);
INSERT INTO Author VALUES (77, 'Brandon Sanderson', 'American', 1975);
INSERT INTO Author VALUES (78, 'Patrick Rothfuss', 'American', 1973);
INSERT INTO Author VALUES (79, 'Scott Lynch', 'American', 1978);
INSERT INTO Author VALUES (80, 'Joe Abercrombie', 'British', 1974);

-- Mystery, thriller, and horror
INSERT INTO Author VALUES (81, 'Edgar Allan Poe', 'American', 1809);
INSERT INTO Author VALUES (82, 'H.P. Lovecraft', 'American', 1890);
INSERT INTO Author VALUES (83, 'Shirley Jackson', 'American', 1916);
INSERT INTO Author VALUES (84, 'Raymond Chandler', 'American', 1888);
INSERT INTO Author VALUES (85, 'Dashiell Hammett', 'American', 1894);
INSERT INTO Author VALUES (86, 'Patricia Highsmith', 'American', 1921);
INSERT INTO Author VALUES (87, 'John le Carre', 'British', 1931);
INSERT INTO Author VALUES (88, 'Ian Fleming', 'British', 1908);
INSERT INTO Author VALUES (89, 'Gillian Flynn', 'American', 1971);
INSERT INTO Author VALUES (90, 'Tana French', 'Irish-American', 1973);

-- Children's and young adult
INSERT INTO Author VALUES (91, 'Roald Dahl', 'British', 1916);
INSERT INTO Author VALUES (92, 'Maurice Sendak', 'American', 1928);
INSERT INTO Author VALUES (93, 'Dr. Seuss', 'American', 1904);
INSERT INTO Author VALUES (94, 'Judy Blume', 'American', 1938);
INSERT INTO Author VALUES (95, 'Lois Lowry', 'American', 1937);
INSERT INTO Author VALUES (96, 'Philip Pullman', 'British', 1946);
INSERT INTO Author VALUES (97, 'Cornelia Funke', 'German', 1958);
INSERT INTO Author VALUES (98, 'Angie Thomas', 'American', 1988);
INSERT INTO Author VALUES (99, 'Jason Reynolds', 'American', 1983);
INSERT INTO Author VALUES (100, 'Raina Telgemeier', 'American', 1977);
GO

-- =====================================================
-- 2. EXPAND BOOKS (Add ~120 books → total ~150)
-- Organized by genre for realistic distribution
-- =====================================================

-- Literary Fiction (Books 33-52)
INSERT INTO Book VALUES (33, 'Americanah', 26, 'Literary Fiction', 2013, '9780307455925');
INSERT INTO Book VALUES (34, 'The Underground Railroad', 27, 'Literary Fiction', 2016, '9780385542364');
INSERT INTO Book VALUES (35, 'White Teeth', 28, 'Literary Fiction', 2000, '9780375703867');
INSERT INTO Book VALUES (36, 'Lincoln in the Bardo', 29, 'Literary Fiction', 2017, '9780812995343');
INSERT INTO Book VALUES (37, 'Gilead', 30, 'Literary Fiction', 2004, '9780312424404');
INSERT INTO Book VALUES (38, 'The Road', 31, 'Literary Fiction', 2006, '9780307387899');
INSERT INTO Book VALUES (39, 'Blood Meridian', 31, 'Literary Fiction', 1985, '9780679728757');
INSERT INTO Book VALUES (40, 'White Noise', 32, 'Literary Fiction', 1985, '9780140077025');
INSERT INTO Book VALUES (41, 'The Crying of Lot 49', 33, 'Literary Fiction', 1965, '9780060913076');
INSERT INTO Book VALUES (42, 'Dear Life', 34, 'Short Stories', 2012, '9780307743725');
INSERT INTO Book VALUES (43, 'Midnight''s Children', 35, 'Magical Realism', 1981, '9780812976533');
INSERT INTO Book VALUES (44, 'Kafka on the Shore', 36, 'Magical Realism', 2002, '9781400079278');
INSERT INTO Book VALUES (45, 'The House of the Spirits', 37, 'Magical Realism', 1982, '9781501117015');
INSERT INTO Book VALUES (46, 'My Brilliant Friend', 38, 'Literary Fiction', 2011, '9781609450786');
INSERT INTO Book VALUES (47, 'My Struggle: Book One', 39, 'Autobiographical', 2009, '9780374534141');
INSERT INTO Book VALUES (48, 'The Corrections', 40, 'Literary Fiction', 2001, '9780374129989');
INSERT INTO Book VALUES (49, 'A Visit from the Goon Squad', 41, 'Literary Fiction', 2010, '9780307477477');
INSERT INTO Book VALUES (50, 'The Amazing Adventures of Kavalier & Clay', 42, 'Literary Fiction', 2000, '9780312282998');
INSERT INTO Book VALUES (51, 'A Heartbreaking Work of Staggering Genius', 43, 'Memoir', 2000, '9780375725784');
INSERT INTO Book VALUES (52, 'The Brief Wondrous Life of Oscar Wao', 44, 'Literary Fiction', 2007, '9781594483295');

-- Classics (Books 53-67)
INSERT INTO Book VALUES (53, 'Ulysses', 46, 'Classic', 1922, '9780679722762');
INSERT INTO Book VALUES (54, 'The Sound and the Fury', 47, 'Classic', 1929, '9780679732242');
INSERT INTO Book VALUES (55, 'Moby-Dick', 48, 'Classic', 1851, '9780142437247');
INSERT INTO Book VALUES (56, 'The Complete Poems of Emily Dickinson', 49, 'Poetry', 1890, '9780316184133');
INSERT INTO Book VALUES (57, 'Leaves of Grass', 50, 'Poetry', 1855, '9780451528070');
INSERT INTO Book VALUES (58, 'Crime and Punishment', 51, 'Classic', 1866, '9780143058144');
INSERT INTO Book VALUES (59, 'The Metamorphosis', 52, 'Classic', 1915, '9780143105244');
INSERT INTO Book VALUES (60, 'In Search of Lost Time', 53, 'Classic', 1913, '9780142437964');
INSERT INTO Book VALUES (61, 'The Stranger', 54, 'Classic', 1942, '9780679720201');
INSERT INTO Book VALUES (62, 'Nausea', 55, 'Classic', 1938, '9780811220305');
INSERT INTO Book VALUES (63, 'The Second Sex', 56, 'Nonfiction', 1949, '9780307277787');
INSERT INTO Book VALUES (64, 'Lolita', 57, 'Classic', 1955, '9780679723165');
INSERT INTO Book VALUES (65, 'Ficciones', 58, 'Short Stories', 1944, '9780679422990');
INSERT INTO Book VALUES (66, 'Hopscotch', 59, 'Classic', 1963, '9780394729716');
INSERT INTO Book VALUES (67, 'Desert of Love', 60, 'Poetry', 1922, '9780689821260');

-- Science Fiction (Books 68-85)
INSERT INTO Book VALUES (68, 'Foundation', 66, 'Science Fiction', 1951, '9780553293357');
INSERT INTO Book VALUES (69, '2001: A Space Odyssey', 67, 'Science Fiction', 1968, '9780451457998');
INSERT INTO Book VALUES (70, 'Starship Troopers', 68, 'Science Fiction', 1959, '9780441783588');
INSERT INTO Book VALUES (71, 'Dune Messiah', 69, 'Science Fiction', 1969, '9780441172696');
INSERT INTO Book VALUES (72, 'Neuromancer', 70, 'Science Fiction', 1984, '9780441569595');
INSERT INTO Book VALUES (73, 'Schismatrix', 71, 'Science Fiction', 1985, '9781880963126');
INSERT INTO Book VALUES (74, 'Snow Crash', 72, 'Science Fiction', 1992, '9780553380958');
INSERT INTO Book VALUES (75, 'Red Mars', 73, 'Science Fiction', 1992, '9780553560732');
INSERT INTO Book VALUES (76, 'Kindred', 74, 'Science Fiction', 1979, '9780807083697');
INSERT INTO Book VALUES (77, 'Dhalgren', 75, 'Science Fiction', 1975, '9780375706684');
INSERT INTO Book VALUES (78, 'The Fifth Season', 76, 'Science Fiction', 2015, '9780316229296');
INSERT INTO Book VALUES (79, 'The Way of Kings', 77, 'Fantasy', 2010, '9780765365279');
INSERT INTO Book VALUES (80, 'The Wise Man''s Fear', 78, 'Fantasy', 2011, '9780756407919');
INSERT INTO Book VALUES (81, 'The Lies of Locke Lamora', 79, 'Fantasy', 2006, '9780553588941');
INSERT INTO Book VALUES (82, 'The Blade Itself', 80, 'Fantasy', 2006, '9780316387338');
INSERT INTO Book VALUES (83, 'Hyperion', 69, 'Science Fiction', 1989, '9780553283686');
INSERT INTO Book VALUES (84, 'Use of Weapons', 68, 'Science Fiction', 1990, '9780316005388');
INSERT INTO Book VALUES (85, 'Ancillary Justice', 73, 'Science Fiction', 2013, '9780316246620');

-- Horror, Mystery, Thriller (Books 86-105)
INSERT INTO Book VALUES (86, 'The Fall of the House of Usher', 81, 'Horror', 1839, '9780143106012');
INSERT INTO Book VALUES (87, 'The Shadow over Innsmouth', 82, 'Horror', 1936, '9781543159293');
INSERT INTO Book VALUES (88, 'The Haunting of Hill House', 83, 'Horror', 1959, '9780143122357');
INSERT INTO Book VALUES (89, 'The Big Sleep', 84, 'Mystery', 1939, '9780679722649');
INSERT INTO Book VALUES (90, 'The Maltese Falcon', 85, 'Mystery', 1930, '9780679722649');
INSERT INTO Book VALUES (91, 'The Talented Mr. Ripley', 86, 'Thriller', 1955, '9780393332148');
INSERT INTO Book VALUES (92, 'The Spy Who Came In from the Cold', 87, 'Thriller', 1963, '9780143039150');
INSERT INTO Book VALUES (93, 'Casino Royale', 88, 'Thriller', 1953, '9780142002025');
INSERT INTO Book VALUES (94, 'Gone Girl', 89, 'Thriller', 2012, '9780307588364');
INSERT INTO Book VALUES (95, 'In the Woods', 90, 'Mystery', 2007, '9780143113492');
INSERT INTO Book VALUES (96, 'It', 4, 'Horror', 1986, '9781501142979');
INSERT INTO Book VALUES (97, 'Misery', 4, 'Horror', 1987, '9781501156747');
INSERT INTO Book VALUES (98, 'The Silence of the Lambs', 5, 'Thriller', 1988, '9780312022822');
INSERT INTO Book VALUES (99, 'Rebecca', 3, 'Mystery', 1938, '9780380778553');
INSERT INTO Book VALUES (100, 'And Then There Were None', 5, 'Mystery', 1939, '9780062073488');

-- Children's and Young Adult (Books 106-120)
INSERT INTO Book VALUES (106, 'Matilda', 91, 'Children', 1988, '9780142425381');
INSERT INTO Book VALUES (107, 'Where the Wild Things Are', 92, 'Children', 1963, '9780064431781');
INSERT INTO Book VALUES (108, 'The Cat in the Hat', 93, 'Children', 1957, '9780394800011');
INSERT INTO Book VALUES (109, 'Are You There God? It''s Me, Margaret', 94, 'Young Adult', 1970, '9781481409948');
INSERT INTO Book VALUES (110, 'The Giver', 95, 'Young Adult', 1993, '9780544336261');
INSERT INTO Book VALUES (111, 'The Golden Compass', 96, 'Young Adult', 1995, '9780440418320');
INSERT INTO Book VALUES (112, 'Inkheart', 97, 'Young Adult', 2003, '9780439709101');
INSERT INTO Book VALUES (113, 'The Hate U Give', 98, 'Young Adult', 2017, '9780062498533');
INSERT INTO Book VALUES (114, 'Long Way Down', 99, 'Young Adult', 2017, '9781481438269');
INSERT INTO Book VALUES (115, 'Ghosts', 100, 'Children', 2016, '9780545540629');

-- Additional popular contemporary (Books 116-150)
INSERT INTO Book VALUES (116, 'The Song of Achilles', 26, 'Historical Fiction', 2011, '9780062060624');
INSERT INTO Book VALUES (117, 'Circe', 26, 'Fantasy', 2018, '9780316556323');
INSERT INTO Book VALUES (118, 'The Nickel Boys', 27, 'Historical Fiction', 2019, '9780385544115');
INSERT INTO Book VALUES (119, 'Swing Time', 28, 'Literary Fiction', 2016, '9781594203985');
INSERT INTO Book VALUES (120, 'Tenth of December', 29, 'Short Stories', 2013, '9780812984255');
INSERT INTO Book VALUES (121, 'Jack', 30, 'Literary Fiction', 2020, '9780374279301');
INSERT INTO Book VALUES (122, 'The Passenger', 31, 'Literary Fiction', 2022, '9780307268990');
INSERT INTO Book VALUES (123, 'The Silence', 32, 'Literary Fiction', 2020, '9781982164553');
INSERT INTO Book VALUES (124, 'Bleeding Edge', 33, 'Literary Fiction', 2013, '9781594204234');
INSERT INTO Book VALUES (125, 'Runaway', 34, 'Short Stories', 2004, '9781400034314');
INSERT INTO Book VALUES (126, 'Quichotte', 35, 'Literary Fiction', 2019, '9780593132982');
INSERT INTO Book VALUES (127, 'First Person Singular', 36, 'Short Stories', 2020, '9780593318072');
INSERT INTO Book VALUES (128, 'The Japanese Lover', 37, 'Romance', 2015, '9781501116971');
INSERT INTO Book VALUES (129, 'The Story of the Lost Child', 38, 'Literary Fiction', 2014, '9781609452865');
INSERT INTO Book VALUES (130, 'The Morning Star', 39, 'Literary Fiction', 2020, '9780393541335');
INSERT INTO Book VALUES (131, 'Crossroads', 40, 'Literary Fiction', 2021, '9780374181178');
INSERT INTO Book VALUES (132, 'The Candy House', 41, 'Science Fiction', 2022, '9781439157033');
INSERT INTO Book VALUES (133, 'Moonglow', 42, 'Literary Fiction', 2016, '9780062225559');
INSERT INTO Book VALUES (134, 'The Every', 43, 'Satire', 2021, '9780451494043');
INSERT INTO Book VALUES (135, 'The New York Trilogy', 44, 'Mystery', 1985, '9780143132127');
GO

-- =====================================================
-- 3. BOOKCATEGORY MAPPINGS FOR NEW BOOKS (Books 33-135)
-- =====================================================

-- Literary Fiction (CategoryID 1)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 1 FROM Book WHERE BookID BETWEEN 33 AND 52
UNION ALL
SELECT BookID, 1 FROM Book WHERE BookID IN (116, 117, 119, 121, 123, 124, 126, 129, 131, 133);

-- Classics (CategoryID 2)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 2 FROM Book WHERE BookID BETWEEN 53 AND 67;

-- Science Fiction / Fantasy (CategoryID 3)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 3 FROM Book WHERE BookID BETWEEN 68 AND 85
UNION ALL
SELECT BookID, 3 FROM Book WHERE BookID IN (117, 132);

-- Horror (CategoryID 4)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 4 FROM Book WHERE BookID BETWEEN 86 AND 90
UNION ALL
SELECT BookID, 4 FROM Book WHERE BookID IN (96, 97);

-- Mystery (CategoryID 5)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 5 FROM Book WHERE BookID BETWEEN 91 AND 95
UNION ALL
SELECT BookID, 5 FROM Book WHERE BookID IN (98, 99, 100);

-- Adventure / Children (CategoryID 6)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 6 FROM Book WHERE BookID BETWEEN 106 AND 110
UNION ALL
SELECT BookID, 6 FROM Book WHERE BookID IN (115);

-- Young Adult (CategoryID 7)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 7 FROM Book WHERE BookID BETWEEN 111 AND 114;

-- Romance (CategoryID 8)
INSERT INTO BookCategory (BookID, CategoryID)
SELECT BookID, 8 FROM Book WHERE BookID = 128;

-- =====================================================
-- 4. EXPAND MEMBERS (Add ~172 members → total ~200)
-- Realistic names with varied membership dates
-- =====================================================

DECLARE @MemberID INT = 29;
DECLARE @FirstNames TABLE (Name VARCHAR(50));
DECLARE @LastNames TABLE (Name VARCHAR(50));

INSERT INTO @FirstNames VALUES ('James'),('Mary'),('John'),('Patricia'),('Robert'),('Jennifer'),('Michael'),('Linda'),('William'),('Elizabeth'),('David'),('Susan'),('Richard'),('Jessica'),('Joseph'),('Sarah'),('Thomas'),('Karen'),('Charles'),('Nancy'),('Christopher'),('Lisa'),('Daniel'),('Betty'),('Matthew'),('Margaret'),('Anthony'),('Sandra'),('Donald'),('Ashley'),('Mark'),('Kimberly'),('Paul'),('Emily'),('Steven'),('Donna'),('Andrew'),('Michelle'),('Kenneth'),('Dorothy'),('Joshua'),('Carol'),('Kevin'),('Amanda'),('Brian'),('Melissa'),('George'),('Deborah'),('Edward'),('Stephanie');
INSERT INTO @LastNames VALUES ('Smith'),('Johnson'),('Williams'),('Brown'),('Jones'),('Garcia'),('Miller'),('Davis'),('Rodriguez'),('Martinez'),('Hernandez'),('Lopez'),('Gonzalez'),('Wilson'),('Anderson'),('Thomas'),('Taylor'),('Moore'),('Jackson'),('Martin'),('Lee'),('Perez'),('Thompson'),('White'),('Harris'),('Sanchez'),('Clark'),('Ramirez'),('Lewis'),('Robinson'),('Walker'),('Young'),('Allen'),('King'),('Wright'),('Scott'),('Torres'),('Nguyen'),('Hill'),('Flores'),('Green'),('Adams'),('Nelson'),('Baker'),('Hall'),('Rivera'),('Campbell'),('Mitchell'),('Carter'),('Roberts');

WHILE @MemberID <= 200
BEGIN
    DECLARE @FName VARCHAR(50) = (SELECT TOP 1 Name FROM @FirstNames ORDER BY NEWID());
    DECLARE @LName VARCHAR(50) = (SELECT TOP 1 Name FROM @LastNames ORDER BY NEWID());
    DECLARE @JoinDate DATE = DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 1800, '2026-05-01');  -- Random join date within last 5 years
    
    INSERT INTO Member (MemberID, FirstName, LastName, Email, PhoneNumber, MembershipDate)
    VALUES (
        @MemberID,
        @FName,
        @LName,
        LOWER(@FName) + '.' + LOWER(@LName) + CAST(@MemberID AS VARCHAR) + '@example.com',
        '315555' + RIGHT('0000' + CAST(@MemberID AS VARCHAR), 4),
        @JoinDate
    );
    
    SET @MemberID = @MemberID + 1;
END
GO

-- =====================================================
-- 5. GENERATE ~4,000 ADDITIONAL BORROWINGS
-- (Total borrowings will be ~875 existing + 4,000 new = ~4,875)
-- =====================================================

DECLARE @BorrowID INT = (SELECT ISNULL(MAX(BorrowID), 0) FROM Borrowing) + 1;
DECLARE @TargetCount INT = 4000;
DECLARE @CurrentCount INT = 0;
DECLARE @BorrowBookID INT;
DECLARE @BorrowMemberID INT;
DECLARE @BorrowDate DATE;
DECLARE @BorrowDueDate DATE;
DECLARE @BorrowReturnDate DATE;
DECLARE @BorrowMonthNum INT;
DECLARE @BorrowLateProb DECIMAL(5,2);
DECLARE @TotalBooks INT = (SELECT COUNT(*) FROM Book);
DECLARE @TotalMembers INT = (SELECT COUNT(*) FROM Member);

PRINT 'Generating ' + CAST(@TargetCount AS VARCHAR) + ' additional borrowings...';

WHILE @CurrentCount < @TargetCount
BEGIN
    -- Weighted random: 60% chance for popular books
    IF RAND() < 0.6
    BEGIN
        SELECT TOP 1 @BorrowBookID = BookID FROM (
            VALUES (1),(7),(8),(10),(23),(24),(25),(28),(29),(30),(31),(44),(68),(70),(72),(78),(79),(80)
        ) AS Popular(BookID)
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @BorrowBookID = BookID FROM Book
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
    
    IF @CurrentCount % 500 = 0
        PRINT 'Generated ' + CAST(@CurrentCount AS VARCHAR) + ' borrowings...';
END
GO

-- =====================================================
-- 6. GENERATE ~2,500 ADDITIONAL REVIEWS
-- (Total reviews: ~514 existing + 2,500 new = ~3,014)
-- =====================================================

DECLARE @ReviewID INT = (SELECT ISNULL(MAX(ReviewID), 0) FROM Review) + 1;
DECLARE @TargetReviews INT = 2500;
DECLARE @CurrentReviews INT = 0;
DECLARE @ReviewBookID INT;
DECLARE @ReviewMemberID INT;
DECLARE @ReviewDate DATE;
DECLARE @ReviewRating INT;
DECLARE @ReviewGenre VARCHAR(100);
DECLARE @ReviewComment VARCHAR(500);

PRINT 'Generating ' + CAST(@TargetReviews AS VARCHAR) + ' additional reviews...';

WHILE @CurrentReviews < @TargetReviews
BEGIN
    -- Weighted random: popular books get more reviews
    IF RAND() < 0.6
    BEGIN
        SELECT TOP 1 @ReviewBookID = BookID FROM (
            VALUES (1),(7),(8),(10),(23),(24),(25),(28),(29),(30),(31),(44),(68),(70),(72),(78),(79),(80)
        ) AS Popular(BookID)
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @ReviewBookID = BookID FROM Book
        ORDER BY NEWID();
    END

    SELECT TOP 1 @ReviewMemberID = MemberID FROM Member ORDER BY NEWID();
    SET @ReviewDate = DATEADD(DAY, RAND() * 1570, '2022-01-01');
    
    SELECT @ReviewGenre = Genre FROM Book WHERE BookID = @ReviewBookID;
    
    -- Rating based on genre
    IF @ReviewGenre IN ('Fantasy', 'Science Fiction')
        SET @ReviewRating = 4 + CAST(RAND() * 2 AS INT);
    ELSE IF @ReviewGenre IN ('Horror', 'Thriller')
        SET @ReviewRating = 3 + CAST(RAND() * 2 AS INT);
    ELSE
        SET @ReviewRating = 3 + CAST(RAND() * 3 AS INT);

    -- Realistic comments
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
        SET @ReviewComment = CASE CAST(RAND() * 5 AS INT)
            WHEN 0 THEN 'Interesting story and well-developed characters.'
            WHEN 1 THEN 'Well written but slow in parts. Could be shorter.'
            WHEN 2 THEN 'Could not put it down! Read it in two days.'
            WHEN 3 THEN 'A classic for a reason. Timeless themes.'
            WHEN 4 THEN 'The plot was predictable but the writing was beautiful.'
            ELSE 'Would recommend to friends who like this genre.'
        END;
    END

    INSERT INTO Review VALUES (
        @ReviewID, @ReviewBookID, @ReviewMemberID, @ReviewRating, @ReviewComment, @ReviewDate
    );

    SET @ReviewID = @ReviewID + 1;
    SET @CurrentReviews = @CurrentReviews + 1;
    
    IF @CurrentReviews % 500 = 0
        PRINT 'Generated ' + CAST(@CurrentReviews AS VARCHAR) + ' reviews...';
END
GO

-- =====================================================
-- 7. GENERATE ~2,500 ADDITIONAL RESERVATIONS WITH 75% CONVERSION
-- (Total reservations: ~510 existing + 2,500 new = ~3,010)
-- =====================================================

DECLARE @ReservationID INT = (SELECT ISNULL(MAX(ReservationID), 0) FROM Reservation) + 1;
DECLARE @TargetReservations INT = 2500;
DECLARE @CurrentReservations INT = 0;
DECLARE @ResBookID INT;
DECLARE @ResMemberID INT;
DECLARE @ResDate DATE;

CREATE TABLE #NewReservationsStage2 (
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
            VALUES (1),(7),(8),(10),(23),(24),(25),(28),(29),(30),(31),(44),(68),(70),(72),(78),(79),(80)
        ) AS Popular(BookID)
        ORDER BY NEWID();
    END
    ELSE
    BEGIN
        SELECT TOP 1 @ResBookID = BookID FROM Book
        ORDER BY NEWID();
    END

    SELECT TOP 1 @ResMemberID = MemberID FROM Member ORDER BY NEWID();
    SET @ResDate = DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 1570, '2022-01-01');

    INSERT INTO #NewReservationsStage2 VALUES (@ReservationID, @ResBookID, @ResMemberID, @ResDate);
    
    SET @ReservationID = @ReservationID + 1;
    SET @CurrentReservations = @CurrentReservations + 1;
END

-- Insert all reservations
INSERT INTO Reservation (ReservationID, BookID, MemberID, ReservationDate)
SELECT ReservationID, BookID, MemberID, ReservationDate FROM #NewReservationsStage2;

PRINT 'Inserted ' + CAST(@@ROWCOUNT AS VARCHAR) + ' reservations.';

-- Generate borrowings for 75% of new reservations
DECLARE @BorrowID2 INT = (SELECT ISNULL(MAX(BorrowID), 0) FROM Borrowing) + 1;
DECLARE @ToConvertCount2 INT = @TargetReservations * 0.75;

PRINT 'Generating borrowings for ' + CAST(@ToConvertCount2 AS VARCHAR) + ' reservations (75% conversion target)...';

WITH ToConvert AS (
    SELECT TOP (@ToConvertCount2)
        ReservationID,
        BookID,
        MemberID,
        ReservationDate,
        DATEADD(DAY, 2 + (ABS(CHECKSUM(NEWID())) % 13), ReservationDate) AS BorrowDate
    FROM #NewReservationsStage2
    ORDER BY NEWID()
)
INSERT INTO Borrowing (BorrowID, BookID, MemberID, BorrowDate, DueDate, ReturnDate)
SELECT 
    @BorrowID2 + ROW_NUMBER() OVER (ORDER BY ReservationDate),
    BookID,
    MemberID,
    BorrowDate,
    DATEADD(DAY, 14, BorrowDate) AS DueDate,
    CASE 
        WHEN ABS(CHECKSUM(NEWID())) % 100 < 80 
            THEN DATEADD(DAY, 10 + (ABS(CHECKSUM(NEWID())) % 5), BorrowDate)
        ELSE 
            DATEADD(DAY, 16 + (ABS(CHECKSUM(NEWID())) % 10), BorrowDate)
    END AS ReturnDate
FROM ToConvert;

PRINT 'Added ' + CAST(@@ROWCOUNT AS VARCHAR) + ' new borrowings from reservations.';

DROP TABLE #NewReservationsStage2;
GO

-- =====================================================
-- FINAL VERIFICATION
-- =====================================================
SELECT 'Stage 2 expansion complete.' AS Status;
SELECT 
    (SELECT COUNT(*) FROM Author) AS AuthorCount,
    (SELECT COUNT(*) FROM Book) AS BookCount,
    (SELECT COUNT(*) FROM Member) AS MemberCount,
    (SELECT COUNT(*) FROM Borrowing) AS BorrowingCount,
    (SELECT COUNT(*) FROM Review) AS ReviewCount,
    (SELECT COUNT(*) FROM Reservation) AS ReservationCount;
GO

-- Borrowing trend by year (final)
SELECT 
    YEAR(BorrowDate) AS BorrowYear,
    COUNT(*) AS BorrowCount,
    AVG(CASE WHEN ReturnDate > DueDate THEN 1.0 ELSE 0 END) AS LateRate
FROM Borrowing
GROUP BY YEAR(BorrowDate)
ORDER BY BorrowYear;
GO

-- Conversion rate verification (should be ~75%)
SELECT 
    'Reservation Conversion Rate' AS Metric,
    COUNT(DISTINCT r.ReservationID) AS TotalReservations,
    COUNT(DISTINCT b.BorrowID) AS ConvertedReservations,
    (COUNT(DISTINCT b.BorrowID) * 100.0 / COUNT(DISTINCT r.ReservationID)) AS ConversionRate
FROM Reservation r
LEFT JOIN Borrowing b ON 
    b.BookID = r.BookID 
    AND b.MemberID = r.MemberID
    AND b.BorrowDate > r.ReservationDate
    AND DATEDIFF(DAY, r.ReservationDate, b.BorrowDate) <= 30;
GO