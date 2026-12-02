
USE SteamDW;
GO

-- FACT PURCHASES

INSERT INTO FactPurchases
(
    PurchaseId,
    UserKey,
    GameKey,
    DateKey,
    PaymentMethodKey,
    PurchaseStatusKey,
    Quantity,
    UnitPrice,
    Revenue
)
SELECT
    p.PurchaseId,
    du.UserKey,
    dg.GameKey,
    CONVERT(INT, CONVERT(CHAR(8), p.PurchaseDate, 112)),
    dpm.PaymentMethodKey,
    dps.PurchaseStatusKey,
    1,
    pg.PriceAtPurchase,
    pg.PriceAtPurchase
FROM SteamDB.dbo.Purchases p
JOIN SteamDB.dbo.PurchaseGames pg
    ON p.PurchaseId = pg.PurchaseId
JOIN DimUsers du
    ON p.UserId = du.UserId
JOIN DimGames dg
    ON pg.GameId = dg.GameId
JOIN DimPurchaseStatus dps
    ON p.Status = dps.PurchaseStatus
LEFT JOIN SteamDB.dbo.Payments pay
    ON p.PurchaseId = pay.PurchaseId
JOIN DimPaymentMethods dpm
    ON dpm.PaymentMethod =
       COALESCE(pay.PaymentMethod, 'Unknown');

-- FACT REVIEWS

INSERT INTO FactReviews
(
    ReviewId,
    UserKey,
    GameKey,
    DateKey,
    Rating,
    IsRecommended,
    ReviewCount
)
SELECT
    r.ReviewId,
    du.UserKey,
    dg.GameKey,
    CONVERT(INT, CONVERT(CHAR(8), r.ReviewDate, 112)),
    r.Rating,
    r.IsRecommended,
    1
FROM SteamDB.dbo.Reviews r
JOIN DimUsers du
    ON r.UserId = du.UserId
JOIN DimGames dg
    ON r.GameId = dg.GameId;

-- FACT WISHLIST

INSERT INTO FactWishlist
(
    UserKey,
    GameKey,
    DateKey,
    WishlistCount
)
SELECT
    du.UserKey,
    dg.GameKey,
    CONVERT(INT, CONVERT(CHAR(8), wg.AddedDate, 112)),
    1
FROM SteamDB.dbo.WishlistGames wg
JOIN SteamDB.dbo.Wishlists w
    ON wg.WishlistId = w.WishlistId
JOIN DimUsers du
    ON w.UserId = du.UserId
JOIN DimGames dg
    ON wg.GameId = dg.GameId;
GO
