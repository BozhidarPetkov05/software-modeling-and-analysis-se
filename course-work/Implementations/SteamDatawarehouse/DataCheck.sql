USE SteamDW;
GO

SELECT * FROM DimUsers;
SELECT * FROM DimGames;
SELECT * FROM DimDevelopers;
SELECT * FROM DimPublishers;
SELECT * FROM DimGenres;
SELECT * FROM DimDate;
SELECT * FROM DimPaymentMethods;
SELECT * FROM DimPurchaseStatus;

SELECT * FROM FactPurchases;
SELECT * FROM FactReviews;
SELECT * FROM FactWishlist;

SELECT * FROM BridgeGameGenres;
GO
