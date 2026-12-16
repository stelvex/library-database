-- Library management database (Microsoft SQL Server).
-- Run on a server where a database named Library does not already exist.
CREATE DATABASE [Library];
GO
USE [Library];
GO
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET ARITHABORT ON;
SET NUMERIC_ROUNDABORT OFF;
GO

CREATE TABLE dbo.Genres (
    GenreID INT PRIMARY KEY,
    Name NVARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE dbo.Authors (
    AuthorID INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
CREATE TABLE dbo.Books (
    BookID INT PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    PublicationYear INT NOT NULL,
    GenreID INT NOT NULL REFERENCES dbo.Genres(GenreID)
);
CREATE TABLE dbo.BookAuthors (
    BookID INT NOT NULL REFERENCES dbo.Books(BookID),
    AuthorID INT NOT NULL REFERENCES dbo.Authors(AuthorID),
    PRIMARY KEY (BookID, AuthorID)
);
CREATE TABLE dbo.Readers (
    ReaderID INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Phone VARCHAR(20)
);
CREATE TABLE dbo.Employees (
    EmployeeID INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
CREATE TABLE dbo.Loans (
    LoanID INT PRIMARY KEY,
    BookID INT NOT NULL REFERENCES dbo.Books(BookID),
    ReaderID INT NOT NULL REFERENCES dbo.Readers(ReaderID),
    EmployeeID INT NOT NULL REFERENCES dbo.Employees(EmployeeID),
    LoanDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    CHECK (DueDate >= LoanDate),
    CHECK (ReturnDate >= LoanDate)
);
CREATE UNIQUE INDEX UX_ActiveLoan ON dbo.Loans(BookID)
WHERE ReturnDate IS NULL;
GO

-- Sample data from the supplied export.
-- Reader and employee personal details are replaced with fictional placeholders.
INSERT INTO [dbo].[Genres] ([GenreID], [Name]) VALUES (3, N'История');
INSERT INTO [dbo].[Genres] ([GenreID], [Name]) VALUES (1, N'Роман');
INSERT INTO [dbo].[Genres] ([GenreID], [Name]) VALUES (2, N'Фантастика');

INSERT INTO [dbo].[Authors] ([AuthorID], [Name]) VALUES (1, N'Иван Вазов');
INSERT INTO [dbo].[Authors] ([AuthorID], [Name]) VALUES (2, N'Джордж Оруел');
INSERT INTO [dbo].[Authors] ([AuthorID], [Name]) VALUES (3, N'Борис Стругацки');
INSERT INTO [dbo].[Authors] ([AuthorID], [Name]) VALUES (4, N'Аркадий Стругацки');

INSERT INTO [dbo].[Books] ([BookID], [Title], [PublicationYear], [GenreID]) VALUES (1, N'Под игото', 1894, 1);
INSERT INTO [dbo].[Books] ([BookID], [Title], [PublicationYear], [GenreID]) VALUES (2, N'1984', 1949, 2);
INSERT INTO [dbo].[Books] ([BookID], [Title], [PublicationYear], [GenreID]) VALUES (3, N'Пикник край пътя', 1972, 2);
INSERT INTO [dbo].[Books] ([BookID], [Title], [PublicationYear], [GenreID]) VALUES (4, N'Епопея на забравените', 1884, 1);
INSERT INTO [dbo].[Books] ([BookID], [Title], [PublicationYear], [GenreID]) VALUES (5, N'Под игото', 1894, 1);

INSERT INTO [dbo].[BookAuthors] ([BookID], [AuthorID]) VALUES (1, 1);
INSERT INTO [dbo].[BookAuthors] ([BookID], [AuthorID]) VALUES (2, 2);
INSERT INTO [dbo].[BookAuthors] ([BookID], [AuthorID]) VALUES (3, 3);
INSERT INTO [dbo].[BookAuthors] ([BookID], [AuthorID]) VALUES (3, 4);
INSERT INTO [dbo].[BookAuthors] ([BookID], [AuthorID]) VALUES (4, 1);
INSERT INTO [dbo].[BookAuthors] ([BookID], [AuthorID]) VALUES (5, 1);

INSERT INTO dbo.Readers (ReaderID, Name, Phone) VALUES (1, N'Sample Reader 1', NULL);
INSERT INTO dbo.Readers (ReaderID, Name, Phone) VALUES (2, N'Sample Reader 2', NULL);
INSERT INTO dbo.Readers (ReaderID, Name, Phone) VALUES (3, N'Sample Reader 3', NULL);
INSERT INTO dbo.Readers (ReaderID, Name, Phone) VALUES (4, N'Sample Reader 4', NULL);
INSERT INTO dbo.Readers (ReaderID, Name, Phone) VALUES (5, N'Sample Reader 5', NULL);
INSERT INTO dbo.Readers (ReaderID, Name, Phone) VALUES (6, N'Sample Reader 6', NULL);

INSERT INTO dbo.Employees (EmployeeID, Name) VALUES (1, N'Sample Employee 1');
INSERT INTO dbo.Employees (EmployeeID, Name) VALUES (2, N'Sample Employee 2');

INSERT INTO [dbo].[Loans] ([LoanID], [BookID], [ReaderID], [EmployeeID], [LoanDate], [DueDate], [ReturnDate]) VALUES (1, 1, 1, 1, CAST(N'2026-11-15' AS Date), CAST(N'2026-11-29' AS Date), NULL);
INSERT INTO [dbo].[Loans] ([LoanID], [BookID], [ReaderID], [EmployeeID], [LoanDate], [DueDate], [ReturnDate]) VALUES (2, 2, 2, 2, CAST(N'2026-12-10' AS Date), CAST(N'2026-12-24' AS Date), NULL);
INSERT INTO [dbo].[Loans] ([LoanID], [BookID], [ReaderID], [EmployeeID], [LoanDate], [DueDate], [ReturnDate]) VALUES (4, 4, 2, 1, CAST(N'2026-11-30' AS Date), CAST(N'2026-12-14' AS Date), CAST(N'2026-12-12' AS Date));
GO
