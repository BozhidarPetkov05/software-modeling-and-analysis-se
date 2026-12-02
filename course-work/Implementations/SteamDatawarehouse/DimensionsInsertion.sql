
USE SteamDW;
GO

-- Users
INSERT INTO DimUsers
    (UserId, Username, Country, RegistrationDate, AccountStatus)
SELECT
    UserId, Username, Country,
    CAST(RegistrationDate AS DATE), AccountStatus
FROM SteamDB.dbo.Users;

-- Developers
INSERT INTO DimDevelopers
    (DeveloperId, DeveloperName, Country, FoundationDate)
SELECT
    DeveloperId, Name, Country, FoundationDate
FROM SteamDB.dbo.Developers;

-- Publishers
INSERT INTO DimPublishers
    (PublisherId, PublisherName, Country)
SELECT
    PublisherId, Name, Country
FROM SteamDB.dbo.Publishers;

-- Games
INSERT INTO DimGames
    (GameId, Title, ReleaseDate, Price,
     AgeRating, OperatingSystem, DeveloperKey, PublisherKey)
SELECT
    g.GameId,
    g.Title,
    g.ReleaseDate,
    g.Price,
    g.AgeRating,
    g.OperatingSystem,
    d.DeveloperKey,
    p.PublisherKey
FROM SteamDB.dbo.Games g
JOIN DimDevelopers d
    ON g.DeveloperId = d.DeveloperId
JOIN DimPublishers p
    ON g.PublisherId = p.PublisherId;

-- Genres
INSERT INTO DimGenres
    (GenreId, GenreName, Description)
SELECT
    GenreId, Name, Description
FROM SteamDB.dbo.Genres;

-- Game genres
INSERT INTO BridgeGameGenres (GameKey, GenreKey)
SELECT
    dg.GameKey,
    dge.GenreKey
FROM SteamDB.dbo.GameGenres gg
JOIN DimGames dg ON gg.GameId = dg.GameId
JOIN DimGenres dge ON gg.GenreId = dge.GenreId;

-- Payment methods
INSERT INTO DimPaymentMethods (PaymentMethod)
VALUES ('Unknown');

INSERT INTO DimPaymentMethods (PaymentMethod)
SELECT DISTINCT PaymentMethod
FROM SteamDB.dbo.Payments;

-- Purchase statuses
INSERT INTO DimPurchaseStatus (PurchaseStatus)
SELECT DISTINCT Status
FROM SteamDB.dbo.Purchases;
GO
