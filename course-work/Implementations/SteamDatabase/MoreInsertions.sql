USE SteamDB;
GO

INSERT INTO Purchases
    (PurchaseDate, TotalAmount, Status, Currency, UserId)
VALUES
('2026-02-10', 54.98, 'Completed', 'EUR', 1),
('2026-03-15', 9.99, 'Completed', 'EUR', 1),
('2026-04-20', 74.98, 'Completed', 'EUR', 2),
('2026-05-12', 59.99, 'Completed', 'EUR', 3),
('2026-05-25', 24.98, 'Completed', 'EUR', 3),
('2026-06-10', 109.98, 'Completed', 'EUR', 4),
('2026-06-18', 39.99, 'Completed', 'EUR', 5),
('2026-07-02', 119.98, 'Completed', 'EUR', 5),
('2026-07-15', 0.00, 'Completed', 'EUR', 6),
('2026-07-25', 29.99, 'Completed', 'EUR', 6),
('2026-08-05', 69.98, 'Completed', 'EUR', 7),
('2026-08-20', 29.99, 'Completed', 'EUR', 8),
('2026-09-10', 89.98, 'Completed', 'EUR', 8),
('2026-10-05', 39.99, 'Completed', 'EUR', 9),
('2026-11-15', 69.98, 'Completed', 'EUR', 10);


INSERT INTO PurchaseGames
    (PurchaseId, GameId, PriceAtPurchase)
VALUES
(31, 3, 29.99),
(31, 7, 24.99),
(32, 21, 9.99),
(33, 4, 59.99),
(33, 10, 14.99),
(34, 2, 59.99),
(35, 8, 14.99),
(35, 9, 9.99),
(36, 6, 59.99),
(36, 12, 49.99),
(37, 11, 39.99),
(38, 14, 59.99),
(38, 15, 59.99),
(39, 1, 0.00),
(39, 23, 0.00),
(40, 25, 29.99),
(41, 3, 29.99),
(41, 13, 39.99),
(42, 5, 29.99),
(43, 16, 39.99),
(43, 17, 49.99),
(44, 18, 39.99),
(45, 20, 59.99),
(45, 22, 9.99);


INSERT INTO Payments
    (PaymentDate, Amount, PaymentMethod,
     PaymentStatus, TransactionReference, PurchaseId)
VALUES
('2026-02-10', 54.98, 'Credit Card', 'Paid', 'TXN-031', 31),
('2026-03-15', 9.99, 'PayPal', 'Paid', 'TXN-032', 32),
('2026-04-20', 74.98, 'Debit Card', 'Paid', 'TXN-033', 33),
('2026-05-12', 59.99, 'PayPal', 'Paid', 'TXN-034', 34),
('2026-05-25', 24.98, 'Credit Card', 'Paid', 'TXN-035', 35),
('2026-06-10', 109.98, 'Steam Wallet', 'Paid', 'TXN-036', 36),
('2026-06-18', 39.99, 'PayPal', 'Paid', 'TXN-037', 37),
('2026-07-02', 119.98, 'Credit Card', 'Paid', 'TXN-038', 38),
('2026-07-15', 0.00, 'Steam Wallet', 'Paid', 'TXN-039', 39),
('2026-07-25', 29.99, 'Debit Card', 'Paid', 'TXN-040', 40),
('2026-08-05', 69.98, 'PayPal', 'Paid', 'TXN-041', 41),
('2026-08-20', 29.99, 'Credit Card', 'Paid', 'TXN-042', 42),
('2026-09-10', 89.98, 'Steam Wallet', 'Paid', 'TXN-043', 43),
('2026-10-05', 39.99, 'Debit Card', 'Paid', 'TXN-044', 44),
('2026-11-15', 69.98, 'PayPal', 'Paid', 'TXN-045', 45);


INSERT INTO dbo.Reviews
    (Rating, Comment, ReviewDate, LastModifiedDate, IsRecommended, UserId, GameId)
VALUES
(9, 'Excellent gameplay!', '2026-10-01', NULL, 1, 1, 4),
(8, 'Very enjoyable game.', '2026-10-02', NULL, 1, 2, 5),
(10, 'Amazing experience.', '2026-10-03', NULL, 1, 3, 6),
(7, 'Good gameplay.', '2026-10-04', NULL, 1, 4, 7),
(9, 'Great graphics.', '2026-10-05', NULL, 1, 5, 8),
(8, 'Really entertaining.', '2026-10-06', NULL, 1, 6, 9),
(10, 'Fantastic story.', '2026-10-07', NULL, 1, 7, 10),
(8, 'Worth playing.', '2026-10-08', NULL, 1, 8, 11),
(6, 'Could be better.', '2026-10-09', NULL, 0, 9, 12),
(9, 'Highly recommended.', '2026-10-10', NULL, 1, 10, 13),
(7, 'Good overall.', '2026-10-11', NULL, 1, 11, 14),
(10, 'One of my favorites.', '2026-10-12', NULL, 1, 12, 15),
(8, 'Very interesting.', '2026-10-13', NULL, 1, 13, 16),
(9, 'Excellent soundtrack.', '2026-10-14', NULL, 1, 14, 17),
(6, 'Average experience.', '2026-10-15', NULL, 0, 15, 18),
(10, 'Masterpiece.', '2026-10-16', NULL, 1, 16, 19),
(7, 'Enjoyable gameplay.', '2026-10-17', NULL, 1, 17, 20),
(9, 'Great atmosphere.', '2026-10-18', NULL, 1, 18, 21),
(8, 'Very entertaining.', '2026-10-19', NULL, 1, 19, 22),
(10, 'Amazing game.', '2026-10-20', NULL, 1, 20, 23),
(9, 'Excellent experience.', '2026-10-21', NULL, 1, 21, 24),
(5, 'Not what I expected.', '2026-10-22', NULL, 0, 22, 25),
(8, 'Good game.', '2026-10-23', NULL, 1, 23, 26),
(9, 'Beautiful world.', '2026-10-24', NULL, 1, 24, 27),
(7, 'Good value.', '2026-10-25', NULL, 1, 25, 28),
(10, 'Loved every minute.', '2026-10-26', NULL, 1, 26, 29),
(6, 'Decent game.', '2026-10-27', NULL, 0, 27, 30),
(8, 'Really enjoyable.', '2026-10-28', NULL, 1, 28, 1),
(9, 'Definitely recommend it.', '2026-10-29', NULL, 1, 29, 2),
(10, 'Excellent game!', '2026-10-30', NULL, 1, 30, 3);
GO

INSERT INTO dbo.WishlistGames (WishlistId, GameId, AddedDate)
SELECT v.WishlistId, v.GameId, v.AddedDate
FROM (VALUES
    (1, 5, '2026-11-01'),
    (2, 6, '2026-11-02'),
    (3, 7, '2026-11-03'),
    (4, 8, '2026-11-04'),
    (5, 9, '2026-11-05'),
    (6, 10, '2026-11-06'),
    (7, 11, '2026-11-07'),
    (8, 12, '2026-11-08'),
    (9, 13, '2026-11-09'),
    (10, 14, '2026-11-10'),
    (11, 15, '2026-11-11'),
    (12, 16, '2026-11-12'),
    (13, 17, '2026-11-13'),
    (14, 18, '2026-11-14'),
    (15, 19, '2026-11-15'),
    (16, 20, '2026-11-16'),
    (17, 21, '2026-11-17'),
    (18, 22, '2026-11-18'),
    (19, 23, '2026-11-19'),
    (20, 24, '2026-11-20'),
    (21, 25, '2026-11-21'),
    (22, 26, '2026-11-22'),
    (23, 27, '2026-11-23'),
    (24, 28, '2026-11-24'),
    (25, 29, '2026-11-25'),
    (26, 30, '2026-11-26'),
    (27, 1, '2026-11-27'),
    (28, 2, '2026-11-28'),
    (29, 3, '2026-11-29'),
    (30, 4, '2026-11-30')
) AS v(WishlistId, GameId, AddedDate)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.WishlistGames wg
    WHERE wg.WishlistId = v.WishlistId
      AND wg.GameId = v.GameId
);
