-- Library database: SQL Server (T-SQL).
-- Run the database creation and sample data script first.
-- Run queries 8-10 in order on the original sample database (reader ID 7 must be unused).
USE [Library];
GO


-- 1. Books and genres
SELECT K.Title, J.Name AS Genre
FROM dbo.Books K INNER JOIN dbo.Genres J ON K.GenreID=J.GenreID
ORDER BY K.Title;

-- 2. Books and authors
SELECT K.Title, A.Name AS Author
FROM dbo.Books K INNER JOIN dbo.BookAuthors KA ON K.BookID=KA.BookID
INNER JOIN dbo.Authors A ON KA.AuthorID=A.AuthorID;

-- 3. Active loans
SELECT C.Name, K.Title, Z.DueDate
FROM dbo.Loans Z JOIN dbo.Readers C ON Z.ReaderID=C.ReaderID
JOIN dbo.Books K ON Z.BookID=K.BookID
WHERE Z.ReturnDate IS NULL;

-- 4. Loan count per reader
SELECT C.Name, COUNT(Z.LoanID) AS LoanCount
FROM dbo.Readers C LEFT JOIN dbo.Loans Z ON C.ReaderID=Z.ReaderID
GROUP BY C.ReaderID,C.Name ORDER BY LoanCount DESC;

-- 5. Genres with more than one book
SELECT J.Name, COUNT(K.BookID) AS BookCount
FROM dbo.Books K RIGHT JOIN dbo.Genres J ON K.GenreID=J.GenreID
GROUP BY J.GenreID,J.Name HAVING COUNT(K.BookID)>1;

-- 6. Overdue books and days overdue
SELECT K.Title, DATEDIFF(day,Z.DueDate,GETDATE()) AS DaysOverdue
FROM dbo.Loans Z JOIN dbo.Books K ON Z.BookID=K.BookID
WHERE Z.ReturnDate IS NULL AND Z.DueDate<CAST(GETDATE() AS date);

-- 7. Earliest and latest publication year
SELECT MIN(PublicationYear) AS EarliestYear, MAX(PublicationYear) AS LatestYear FROM dbo.Books;

-- 8. Insert a sample reader
IF EXISTS (SELECT 1 FROM dbo.Readers WHERE ReaderID = 7)
    THROW 50001, 'Demo Reader ID 7 is already in use.', 1;
INSERT INTO dbo.Readers VALUES (7, N'Demo Reader', NULL);
SELECT * FROM dbo.Readers WHERE ReaderID=7;

-- 9. Update the sample reader phone number
UPDATE dbo.Readers SET Phone='DEMO-0007' WHERE ReaderID=7 AND Name=N'Demo Reader';
SELECT * FROM dbo.Readers WHERE ReaderID=7;

-- 10. Delete the sample reader
DELETE FROM dbo.Readers WHERE ReaderID=7 AND Name=N'Demo Reader';
SELECT * FROM dbo.Readers;
