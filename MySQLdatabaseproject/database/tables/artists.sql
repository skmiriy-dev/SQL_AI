DROP TABLE IF EXISTS dbo.Artists;
GO

CREATE TABLE dbo.Artists (
    ArtistID       INT IDENTITY(1,1) PRIMARY KEY,
    ArtistName     NVARCHAR(100) NOT NULL,
    Genre          NVARCHAR(50)  NULL,
    Country        NVARCHAR(50)  NULL,
    FormedYear     SMALLINT      NULL,
    CreatedDate    DATETIME2     NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

INSERT INTO dbo.Artists (ArtistName, Genre, Country, FormedYear)
VALUES
    ('The Midnight Echoes', 'Rock',        'USA',       2005),
    ('Aria Kapoor',         'Pop',         'India',     2015),
    ('Nordic Static',       'Electronic',  'Sweden',    2011),
    ('Delta Horizon',       'Jazz',        'UK',        1998);
GO

SELECT * FROM dbo.Artists;
GO