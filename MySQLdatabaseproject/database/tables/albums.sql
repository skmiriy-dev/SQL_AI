DROP TABLE IF EXISTS dbo.Albums;
GO

CREATE TABLE dbo.Albums (
    AlbumID        INT IDENTITY(1,1) PRIMARY KEY,
    ArtistID       INT NOT NULL,
    AlbumTitle     NVARCHAR(150) NOT NULL,
    ReleaseYear    SMALLINT      NOT NULL,
    TrackCount     INT           NOT NULL CHECK (TrackCount > 0),
    Price          DECIMAL(6,2)  NOT NULL CHECK (Price >= 0),
    CONSTRAINT FK_Albums_Artists FOREIGN KEY (ArtistID)
        REFERENCES dbo.Artists(ArtistID)
);
GO

INSERT INTO dbo.Albums (ArtistID, AlbumTitle, ReleaseYear, TrackCount, Price)
VALUES
    (1, 'Neon Highways',      2010, 11, 9.99),
    (1, 'Static Bloom',       2018, 9,  8.49),
    (2, 'Golden Hour Diaries',2021, 12, 10.99),
    (3, 'Aurora Frequencies', 2016, 8,  7.99),
    (4, 'Blue Room Sessions', 2003, 10, 11.49);
GO

-- JOIN QUERY: Albums with their Artist details
SELECT
    ar.ArtistName,
    ar.Genre,
    ar.Country,
    al.AlbumTitle,
    al.ReleaseYear,
    al.TrackCount,
    al.Price
FROM dbo.Albums al
INNER JOIN dbo.Artists ar
    ON al.ArtistID = ar.ArtistID
ORDER BY ar.ArtistName, al.ReleaseYear;
GO