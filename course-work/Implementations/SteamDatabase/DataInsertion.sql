USE SteamDB;
GO

-- 1. Developers
INSERT INTO Developers (Name, Country, Website, FoundationDate) VALUES
('Valve', 'United States', 'https://valvesoftware.com', '1996-08-24'),
('Rockstar Games', 'United States', 'https://rockstargames.com', '1998-12-01'),
('CD Projekt Red', 'Poland', 'https://cdprojektred.com', '2002-05-01'),
('Ubisoft Montreal', 'Canada', 'https://ubisoft.com', '1997-04-25'),
('Bethesda Game Studios', 'United States', 'https://bethesda.net', '2001-01-01'),
('Electronic Arts', 'United States', 'https://ea.com', '1982-05-27');

-- 2. Publishers
INSERT INTO Publishers (Name, Country, Website) VALUES
('Valve', 'United States', 'https://store.steampowered.com'),
('Rockstar Games', 'United States', 'https://rockstargames.com'),
('CD Projekt', 'Poland', 'https://cdprojekt.com'),
('Ubisoft', 'France', 'https://ubisoft.com'),
('Bethesda Softworks', 'United States', 'https://bethesda.net'),
('Electronic Arts', 'United States', 'https://ea.com');

-- 3. Genres
INSERT INTO Genres (Name, Description) VALUES
('Action', 'Fast-paced gameplay and combat'),
('RPG', 'Role-playing games with character progression'),
('Shooter', 'First-person and third-person shooters'),
('Open World', 'Expansive open-world exploration'),
('Sports', 'Competitive sports simulations');

-- 4. Games
INSERT INTO Games (Title, Description, ReleaseDate, Price, AgeRating, OperatingSystem, DeveloperId, PublisherId) VALUES
('Counter-Strike 2', 'Tactical 5v5 competitive shooter', '2023-09-27', 0.00, 18, 'Windows, Linux', 1, 1),
('Left 4 Dead 2', 'Cooperative zombie survival shooter', '2009-11-17', 9.99, 18, 'Windows, macOS, Linux', 1, 1),
('Grand Theft Auto V', 'Open-world action adventure in Los Santos', '2015-04-14', 29.99, 18, 'Windows', 2, 2),
('Red Dead Redemption 2', 'Western open-world action adventure', '2019-11-05', 59.99, 18, 'Windows', 2, 2),
('Cyberpunk 2077', 'Futuristic open-world RPG in Night City', '2020-12-10', 59.99, 18, 'Windows', 3, 3),
('The Witcher 3: Wild Hunt', 'Dark fantasy story-driven RPG', '2015-05-19', 39.99, 18, 'Windows', 3, 3),
('Assassin''s Creed Valhalla', 'Viking-era open-world action RPG', '2020-11-10', 49.99, 18, 'Windows', 4, 4),
('The Elder Scrolls V: Skyrim', 'High fantasy open-world RPG', '2011-11-11', 39.99, 18, 'Windows', 5, 5),
('EA SPORTS FC 25', 'Realistic football simulation', '2024-09-27', 69.99, 3, 'Windows', 6, 6);

-- 5. GameGenres
INSERT INTO GameGenres (GameId, GenreId) VALUES
(1, 3), (1, 1),
(2, 3), (2, 1),
(3, 1), (3, 4),
(4, 1), (4, 4),
(5, 2), (5, 4),
(6, 2), (6, 4),
(7, 1), (7, 2), (7, 4),
(8, 2), (8, 4),
(9, 5);

-- 6. Users
INSERT INTO Users (Username, Email, Password, RegistrationDate, Country, DateOfBirth, AccountStatus) VALUES
('ivan_p', 'ivan.p@example.com', 'pwd123', '2025-01-10T12:00:00', 'Bulgaria', '1999-04-12', 'Active'),
('maria_k', 'maria.k@example.com', 'pwd123', '2025-01-22T15:30:00', 'Bulgaria', '2001-08-22', 'Active'),
('lukas_m', 'lukas.m@example.com', 'pwd123', '2025-02-05T18:00:00', 'Germany', '1997-11-03', 'Active'),
('chloe_d', 'chloe.d@example.com', 'pwd123', '2025-02-19T14:15:00', 'France', '2000-02-19', 'Active'),
('liam_w', 'liam.w@example.com', 'pwd123', '2025-03-11T20:10:00', 'United Kingdom', '1995-06-27', 'Active'),
('sofia_r', 'sofia.r@example.com', 'pwd123', '2025-03-28T09:45:00', 'Bulgaria', '2002-01-14', 'Inactive'),
('mateo_s', 'mateo.s@example.com', 'pwd123', '2025-04-18T17:20:00', 'United States', '1998-09-09', 'Active'),
('anna_n', 'anna.n@example.com', 'pwd123', '2025-05-04T13:05:00', 'Poland', '2000-12-30', 'Suspended'),
('nikolay_d', 'nikolay.d@example.com', 'pwd123', '2025-05-19T11:20:00', 'Bulgaria', '1996-07-15', 'Active'),
('hannah_b', 'hannah.b@example.com', 'pwd123', '2025-06-03T16:40:00', 'Germany', '2001-03-08', 'Active'),
('lucas_f', 'lucas.f@example.com', 'pwd123', '2025-06-21T19:10:00', 'France', '1994-12-01', 'Active'),
('oliver_t', 'oliver.t@example.com', 'pwd123', '2025-07-14T10:50:00', 'United Kingdom', '1999-10-19', 'Active'),
('emma_j', 'emma.j@example.com', 'pwd123', '2025-08-09T21:00:00', 'United States', '2002-05-25', 'Active'),
('jakub_z', 'jakub.z@example.com', 'pwd123', '2025-09-12T14:30:00', 'Poland', '1997-02-11', 'Active'),
('elena_v', 'elena.v@example.com', 'pwd123', '2025-10-08T18:15:00', 'Bulgaria', '2000-09-30', 'Active'),
('max_w', 'max.w@example.com', 'pwd123', '2025-11-15T12:45:00', 'Germany', '1993-01-20', 'Inactive'),
('camille_p', 'camille.p@example.com', 'pwd123', '2026-01-12T17:00:00', 'France', '2001-07-04', 'Active'),
('noah_c', 'noah.c@example.com', 'pwd123', '2026-03-20T15:25:00', 'United States', '1996-11-17', 'Active'),
('zofia_k', 'zofia.k@example.com', 'pwd123', '2026-06-05T13:50:00', 'Poland', '1998-04-02', 'Active'),
('george_h', 'george.h@example.com', 'pwd123', '2026-09-18T20:30:00', 'United Kingdom', '1995-08-14', 'Suspended');

-- 7. Libraries & Wishlists
INSERT INTO Libraries (LastUpdatedDate, UserId) VALUES
('2025-01-11T10:00:00', 1), ('2025-01-23T10:00:00', 2), ('2025-02-06T10:00:00', 3),
('2025-02-20T10:00:00', 4), ('2025-03-12T10:00:00', 5), ('2025-03-29T10:00:00', 6),
('2025-04-19T10:00:00', 7), ('2025-05-05T10:00:00', 8), ('2025-05-20T10:00:00', 9),
('2025-06-04T10:00:00', 10), ('2025-06-22T10:00:00', 11), ('2025-07-15T10:00:00', 12),
('2025-08-10T10:00:00', 13), ('2025-09-13T10:00:00', 14), ('2025-10-09T10:00:00', 15),
('2025-11-16T10:00:00', 16), ('2026-01-13T10:00:00', 17), ('2026-03-21T10:00:00', 18),
('2026-06-06T10:00:00', 19), ('2026-09-19T10:00:00', 20);

INSERT INTO Wishlists (LastUpdatedDate, UserId) VALUES
('2025-01-12T10:00:00', 1), ('2025-01-24T10:00:00', 2), ('2025-02-07T10:00:00', 3),
('2025-02-21T10:00:00', 4), ('2025-03-13T10:00:00', 5), ('2025-03-30T10:00:00', 6),
('2025-04-20T10:00:00', 7), ('2025-05-06T10:00:00', 8), ('2025-05-21T10:00:00', 9),
('2025-06-05T10:00:00', 10), ('2025-06-23T10:00:00', 11), ('2025-07-16T10:00:00', 12),
('2025-08-11T10:00:00', 13), ('2025-09-14T10:00:00', 14), ('2025-10-10T10:00:00', 15),
('2025-11-17T10:00:00', 16), ('2026-01-14T10:00:00', 17), ('2026-03-22T10:00:00', 18),
('2026-06-07T10:00:00', 19), ('2026-09-20T10:00:00', 20);

-- 8. Purchases
INSERT INTO Purchases (PurchaseDate, TotalAmount, Status, Currency, UserId) VALUES
('2025-01-15T14:00:00', 9.99, 'Completed', 'EUR', 1),
('2025-02-10T16:20:00', 89.98, 'Completed', 'EUR', 1),
('2025-02-18T12:10:00', 29.99, 'Completed', 'EUR', 2),
('2025-03-09T19:00:00', 39.99, 'Refunded', 'EUR', 3),
('2025-04-18T19:10:00', 59.99, 'Completed', 'EUR', 2),
('2025-04-25T17:40:00', 69.98, 'Completed', 'EUR', 4),
('2025-05-12T15:20:00', 59.99, 'Completed', 'GBP', 5),
('2025-05-28T20:05:00', 39.99, 'Completed', 'EUR', 9),
('2025-06-06T18:30:00', 89.98, 'Completed', 'EUR', 10),
('2025-06-14T21:15:00', 109.98, 'Completed', 'EUR', 11),
('2025-06-22T17:10:00', 47.99, 'Completed', 'EUR', 3),
('2025-06-28T21:00:00', 79.98, 'Completed', 'EUR', 1),
('2025-07-05T16:00:00', 59.99, 'Completed', 'GBP', 12),
('2025-07-15T14:40:00', 49.99, 'Refunded', 'EUR', 4),
('2025-07-24T19:50:00', 69.99, 'Completed', 'USD', 7),
('2025-08-19T13:30:00', 39.99, 'Completed', 'USD', 13),
('2025-09-22T18:30:00', 59.99, 'Completed', 'GBP', 5),
('2025-10-16T16:45:00', 49.99, 'Completed', 'EUR', 15),
('2025-11-12T20:10:00', 95.98, 'Completed', 'EUR', 9),
('2025-11-19T18:25:00', 119.98, 'Completed', 'EUR', 10),
('2025-11-25T21:40:00', 77.98, 'Completed', 'USD', 7),
('2025-11-27T20:15:00', 63.98, 'Completed', 'EUR', 1),
('2025-12-18T19:00:00', 89.98, 'Completed', 'EUR', 11),
('2026-01-20T14:15:00', 19.98, 'Completed', 'EUR', 17),
('2026-02-14T15:00:00', 69.99, 'Completed', 'USD', 7),
('2026-03-26T17:30:00', 49.99, 'Pending', 'USD', 18),
('2026-04-11T16:10:00', 59.99, 'Completed', 'EUR', 2),
('2026-05-09T18:00:00', 39.99, 'Refunded', 'GBP', 12),
('2026-06-12T20:20:00', 109.98, 'Completed', 'PLN', 19),
('2026-06-25T19:15:00', 89.98, 'Completed', 'EUR', 15),
('2026-06-30T17:45:00', 31.99, 'Completed', 'PLN', 8),
('2026-07-18T21:00:00', 99.98, 'Completed', 'EUR', 11),
('2026-08-22T15:40:00', 59.99, 'Completed', 'USD', 13),
('2026-09-10T12:10:00', 39.99, 'Pending', 'EUR', 2),
('2026-10-27T18:50:00', 79.98, 'Completed', 'GBP', 20),
('2026-11-20T19:50:00', 119.98, 'Completed', 'EUR', 3);

-- 9. PurchaseGames
INSERT INTO PurchaseGames (PurchaseId, GameId, PriceAtPurchase) VALUES
(1, 2, 9.99),
(2, 4, 59.99), (2, 3, 29.99),
(3, 3, 29.99),
(4, 6, 39.99),
(5, 5, 59.99),
(6, 6, 39.99), (6, 3, 29.99),
(7, 5, 59.99),
(8, 8, 39.99),
(9, 4, 47.99), (9, 6, 41.99),
(10, 5, 59.99), (10, 7, 49.99),
(11, 6, 39.99), (11, 2, 8.00),
(12, 4, 47.99), (12, 8, 31.99),
(13, 5, 59.99),
(14, 7, 49.99),
(15, 9, 69.99),
(16, 8, 39.99),
(17, 5, 59.99),
(18, 7, 49.99),
(19, 4, 47.99), (19, 3, 47.99),
(20, 5, 59.99), (20, 4, 59.99),
(21, 9, 55.99), (21, 2, 21.99),
(22, 4, 47.99), (22, 8, 15.99),
(23, 6, 39.99), (23, 7, 49.99),
(24, 2, 9.99), (24, 1, 9.99),
(25, 9, 69.99),
(26, 7, 49.99),
(27, 5, 59.99),
(28, 8, 39.99),
(29, 4, 47.99), (29, 5, 61.99),
(30, 6, 39.99), (30, 7, 49.99),
(31, 8, 31.99),
(32, 4, 49.99), (32, 7, 49.99),
(33, 5, 59.99),
(34, 6, 39.99),
(35, 3, 29.99), (35, 7, 49.99),
(36, 4, 59.99), (36, 5, 59.99);

-- 10. Payments
INSERT INTO Payments (PaymentDate, Amount, PaymentMethod, PaymentStatus, TransactionReference, PurchaseId) VALUES
('2025-01-15T14:01:00', 9.99, 'Credit Card', 'Succeeded', 'TXN-2025-001', 1),
('2025-02-10T16:21:00', 89.98, 'Credit Card', 'Succeeded', 'TXN-2025-002', 2),
('2025-02-18T12:11:00', 29.99, 'PayPal', 'Succeeded', 'TXN-2025-003', 3),
('2025-03-09T19:01:00', 39.99, 'Debit Card', 'Refunded', 'TXN-2025-004', 4),
('2025-04-18T19:11:00', 59.99, 'PayPal', 'Succeeded', 'TXN-2025-005', 5),
('2025-04-25T17:41:00', 69.98, 'Credit Card', 'Succeeded', 'TXN-2025-006', 6),
('2025-05-12T15:21:00', 59.99, 'Credit Card', 'Succeeded', 'TXN-2025-007', 7),
('2025-05-28T20:06:00', 39.99, 'Steam Wallet', 'Succeeded', 'TXN-2025-008', 8),
('2025-06-06T18:31:00', 89.98, 'PayPal', 'Succeeded', 'TXN-2025-009', 9),
('2025-06-14T21:16:00', 109.98, 'Credit Card', 'Succeeded', 'TXN-2025-010', 10),
('2025-06-22T17:11:00', 47.99, 'Steam Wallet', 'Succeeded', 'TXN-2025-011', 11),
('2025-06-28T21:01:00', 79.98, 'Credit Card', 'Succeeded', 'TXN-2025-012', 12),
('2025-07-05T16:01:00', 59.99, 'PayPal', 'Succeeded', 'TXN-2025-013', 13),
('2025-07-15T14:41:00', 49.99, 'Debit Card', 'Refunded', 'TXN-2025-014', 14),
('2025-07-24T19:51:00', 69.99, 'Credit Card', 'Succeeded', 'TXN-2025-015', 15),
('2025-08-19T13:31:00', 39.99, 'Steam Wallet', 'Succeeded', 'TXN-2025-016', 16),
('2025-09-22T18:31:00', 59.99, 'Credit Card', 'Succeeded', 'TXN-2025-017', 17),
('2025-10-16T16:46:00', 49.99, 'Debit Card', 'Succeeded', 'TXN-2025-018', 18),
('2025-11-12T20:11:00', 95.98, 'PayPal', 'Succeeded', 'TXN-2025-019', 19),
('2025-11-19T18:26:00', 119.98, 'Credit Card', 'Succeeded', 'TXN-2025-020', 20),
('2025-11-25T21:41:00', 77.98, 'Credit Card', 'Succeeded', 'TXN-2025-021', 21),
('2025-11-27T20:16:00', 63.98, 'PayPal', 'Succeeded', 'TXN-2025-022', 22),
('2025-12-18T19:01:00', 89.98, 'Steam Wallet', 'Succeeded', 'TXN-2025-023', 23),
('2026-01-20T14:16:00', 19.98, 'Debit Card', 'Succeeded', 'TXN-2026-024', 24),
('2026-02-14T15:01:00', 69.99, 'Credit Card', 'Succeeded', 'TXN-2026-025', 25),
('2026-03-26T17:31:00', 49.99, 'Steam Wallet', 'Pending', 'TXN-2026-026', 26),
('2026-04-11T16:11:00', 59.99, 'PayPal', 'Succeeded', 'TXN-2026-027', 27),
('2026-05-09T18:01:00', 39.99, 'Debit Card', 'Refunded', 'TXN-2026-028', 28),
('2026-06-12T20:21:00', 109.98, 'Credit Card', 'Succeeded', 'TXN-2026-029', 29),
('2026-06-25T19:16:00', 89.98, 'PayPal', 'Succeeded', 'TXN-2026-030', 30),
('2026-06-30T17:46:00', 31.99, 'Debit Card', 'Succeeded', 'TXN-2026-031', 31),
('2026-07-18T21:01:00', 99.98, 'Credit Card', 'Succeeded', 'TXN-2026-032', 32),
('2026-08-22T15:41:00', 59.99, 'Steam Wallet', 'Succeeded', 'TXN-2026-033', 33),
('2026-09-10T12:11:00', 39.99, 'Steam Wallet', 'Pending', 'TXN-2026-034', 34),
('2026-10-27T18:51:00', 79.98, 'Credit Card', 'Succeeded', 'TXN-2026-035', 35),
('2026-11-20T19:51:00', 119.98, 'PayPal', 'Succeeded', 'TXN-2026-036', 36);

-- 11. LibraryGames
INSERT INTO LibraryGames (LibraryId, GameId, AddedDate) VALUES
(1, 1, '2025-01-11T10:00:00'), (1, 2, '2025-01-15T14:00:00'), (1, 3, '2025-02-10T16:20:00'),
(1, 4, '2025-02-10T16:20:00'), (1, 8, '2025-06-28T21:00:00'),
(2, 3, '2025-02-18T12:10:00'), (2, 5, '2025-04-18T19:10:00'),
(3, 2, '2025-06-22T17:10:00'), (3, 4, '2025-11-20T19:50:00'), (3, 5, '2025-11-20T19:50:00'),
(4, 3, '2025-04-25T17:40:00'), (4, 6, '2025-04-25T17:40:00'),
(5, 5, '2025-05-12T15:20:00'),
(7, 9, '2025-07-24T19:50:00'), (7, 2, '2025-11-25T21:40:00'),
(8, 8, '2026-06-30T17:45:00'),
(9, 4, '2025-11-12T20:10:00'), (9, 8, '2025-05-28T20:05:00'),
(10, 4, '2025-06-06T18:30:00'), (10, 5, '2025-11-19T18:25:00'),
(11, 5, '2025-06-14T21:15:00'), (11, 6, '2025-12-18T19:00:00'), (11, 7, '2025-06-14T21:15:00'),
(12, 5, '2025-07-05T16:00:00'),
(13, 8, '2025-08-19T13:30:00'), (13, 5, '2026-08-22T15:40:00'),
(15, 7, '2025-10-16T16:45:00'), (15, 6, '2026-06-25T19:15:00'),
(17, 2, '2026-01-20T14:15:00'), (17, 1, '2026-01-20T14:15:00'),
(19, 4, '2026-06-12T20:20:00'), (19, 5, '2026-06-12T20:20:00'),
(20, 3, '2026-10-27T18:50:00'), (20, 7, '2026-10-27T18:50:00');

-- 12. WishlistGames
INSERT INTO WishlistGames (WishlistId, GameId, AddedDate) VALUES
(1, 5, '2025-03-01T11:00:00'), (1, 7, '2025-05-10T12:00:00'),
(2, 4, '2025-03-15T12:00:00'), (2, 8, '2025-07-01T13:00:00'),
(3, 6, '2025-04-10T14:00:00'),
(4, 5, '2025-06-01T15:00:00'),
(5, 3, '2025-06-15T16:00:00'), (5, 9, '2025-10-01T16:00:00'),
(6, 4, '2025-05-05T10:30:00'),
(7, 5, '2025-08-20T17:00:00'),
(9, 5, '2025-06-18T11:20:00'),
(11, 4, '2025-07-10T18:10:00'),
(12, 3, '2025-08-25T14:00:00'),
(14, 4, '2025-10-12T15:45:00'), (14, 8, '2025-11-05T19:20:00'),
(16, 6, '2025-12-01T12:00:00'),
(18, 4, '2026-04-02T16:30:00'), (18, 9, '2026-05-15T17:00:00');

-- 13. Reviews
INSERT INTO Reviews (Rating, Comment, ReviewDate, LastModifiedDate, IsRecommended, UserId, GameId) VALUES
(5, 'Great classic for quick matches with friends.', '2025-02-01T18:00:00', NULL, 1, 1, 2),
(5, 'Massive open world with tons of content.', '2025-03-02T20:00:00', '2025-03-10T10:00:00', 1, 1, 3),
(5, 'One of the best open-world stories ever made.', '2025-03-12T19:00:00', NULL, 1, 1, 4),
(4, 'Very fun gameplay, though online has occasional lag.', '2025-03-15T21:00:00', NULL, 1, 2, 3),
(5, 'Incredible atmosphere and side quests.', '2025-05-05T20:30:00', NULL, 1, 2, 5),
(4, 'Strong story, though the campaign feels a bit long.', '2025-05-20T17:15:00', NULL, 1, 4, 6),
(5, 'Amazing narrative and visuals after the updates.', '2025-06-10T22:00:00', NULL, 1, 5, 5),
(3, 'Fun football mechanics, but too many microtransactions.', '2025-08-10T16:00:00', NULL, 0, 7, 9),
(5, 'Endless replayability with community mods.', '2025-07-05T22:00:00', NULL, 1, 9, 8),
(4, 'Solid combat, but repetitive side activities.', '2025-07-20T18:40:00', NULL, 1, 11, 7),
(5, 'A masterpiece in attention to detail.', '2025-07-01T21:10:00', NULL, 1, 10, 4),
(2, 'Feels repetitive after a few hours.', '2026-07-25T15:00:00', NULL, 0, 12, 5),
(5, 'Timeless RPG classic.', '2026-07-12T20:00:00', NULL, 1, 8, 8),
(4, 'Great weekend action game.', '2026-08-30T19:00:00', NULL, 1, 13, 8),
(3, 'Average experience, expected more depth.', '2026-11-10T17:20:00', NULL, 0, 15, 7);