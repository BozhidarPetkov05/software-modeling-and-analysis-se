
CREATE DATABASE SteamDW;
GO

USE SteamDW;
GO

CREATE TABLE DimUsers (
    UserKey INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL UNIQUE,
    Username NVARCHAR(50) NOT NULL,
    Country NVARCHAR(50),
    RegistrationDate DATE,
    AccountStatus NVARCHAR(20)
);

CREATE TABLE DimDevelopers (
    DeveloperKey INT IDENTITY(1,1) PRIMARY KEY,
    DeveloperId INT NOT NULL UNIQUE,
    DeveloperName NVARCHAR(100) NOT NULL,
    Country NVARCHAR(50),
    FoundationDate DATE
);

CREATE TABLE DimPublishers (
    PublisherKey INT IDENTITY(1,1) PRIMARY KEY,
    PublisherId INT NOT NULL UNIQUE,
    PublisherName NVARCHAR(100) NOT NULL,
    Country NVARCHAR(50)
);

CREATE TABLE DimGames (
    GameKey INT IDENTITY(1,1) PRIMARY KEY,
    GameId INT NOT NULL UNIQUE,
    Title NVARCHAR(150) NOT NULL,
    ReleaseDate DATE,
    Price DECIMAL(10,2),
    AgeRating INT,
    OperatingSystem NVARCHAR(100),
    DeveloperKey INT,
    PublisherKey INT,

    FOREIGN KEY (DeveloperKey)
        REFERENCES DimDevelopers(DeveloperKey),

    FOREIGN KEY (PublisherKey)
        REFERENCES DimPublishers(PublisherKey)
);

CREATE TABLE DimGenres (
    GenreKey INT IDENTITY(1,1) PRIMARY KEY,
    GenreId INT NOT NULL UNIQUE,
    GenreName NVARCHAR(50) NOT NULL,
    Description NVARCHAR(255)
);

CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE NOT NULL UNIQUE,
    DayNumber INT,
    MonthNumber INT,
    MonthName NVARCHAR(20),
    QuarterNumber INT,
    YearNumber INT,
    DayOfWeek NVARCHAR(20)
);

CREATE TABLE DimPaymentMethods (
    PaymentMethodKey INT IDENTITY(1,1) PRIMARY KEY,
    PaymentMethod NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE DimPurchaseStatus (
    PurchaseStatusKey INT IDENTITY(1,1) PRIMARY KEY,
    PurchaseStatus NVARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE BridgeGameGenres (
    GameKey INT NOT NULL,
    GenreKey INT NOT NULL,

    PRIMARY KEY (GameKey, GenreKey),

    FOREIGN KEY (GameKey)
        REFERENCES DimGames(GameKey),

    FOREIGN KEY (GenreKey)
        REFERENCES DimGenres(GenreKey)
);


CREATE TABLE FactPurchases (
    PurchaseFactKey BIGINT IDENTITY(1,1) PRIMARY KEY,
    PurchaseId INT NOT NULL,
    UserKey INT NOT NULL,
    GameKey INT NOT NULL,
    DateKey INT NOT NULL,
    PaymentMethodKey INT NOT NULL,
    PurchaseStatusKey INT NOT NULL,

    Quantity INT NOT NULL DEFAULT 1,
    UnitPrice DECIMAL(10,2) NOT NULL,
    Revenue DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (UserKey) REFERENCES DimUsers(UserKey),
    FOREIGN KEY (GameKey) REFERENCES DimGames(GameKey),
    FOREIGN KEY (DateKey) REFERENCES DimDate(DateKey),
    FOREIGN KEY (PaymentMethodKey)
        REFERENCES DimPaymentMethods(PaymentMethodKey),
    FOREIGN KEY (PurchaseStatusKey)
        REFERENCES DimPurchaseStatus(PurchaseStatusKey)
);

CREATE TABLE FactReviews (
    ReviewFactKey BIGINT IDENTITY(1,1) PRIMARY KEY,
    ReviewId INT NOT NULL UNIQUE,
    UserKey INT NOT NULL,
    GameKey INT NOT NULL,
    DateKey INT NOT NULL,

    Rating INT NOT NULL,
    IsRecommended BIT NOT NULL,
    ReviewCount INT NOT NULL DEFAULT 1,

    FOREIGN KEY (UserKey) REFERENCES DimUsers(UserKey),
    FOREIGN KEY (GameKey) REFERENCES DimGames(GameKey),
    FOREIGN KEY (DateKey) REFERENCES DimDate(DateKey)
);

CREATE TABLE FactWishlist (
    WishlistFactKey BIGINT IDENTITY(1,1) PRIMARY KEY,
    UserKey INT NOT NULL,
    GameKey INT NOT NULL,
    DateKey INT NOT NULL,

    WishlistCount INT NOT NULL DEFAULT 1,

    FOREIGN KEY (UserKey) REFERENCES DimUsers(UserKey),
    FOREIGN KEY (GameKey) REFERENCES DimGames(GameKey),
    FOREIGN KEY (DateKey) REFERENCES DimDate(DateKey),

    UNIQUE (UserKey, GameKey, DateKey)
);
GO
