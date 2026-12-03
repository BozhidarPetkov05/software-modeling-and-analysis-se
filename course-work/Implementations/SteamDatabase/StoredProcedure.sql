USE SteamDB;
GO

CREATE OR ALTER PROCEDURE sp_GetUserLibrary
    @UserId INT,
    @GenreName NVARCHAR(50) = NULL
AS
BEGIN
    IF NOT EXISTS (SELECT * FROM Users WHERE UserId = @UserId)
    BEGIN
        PRINT 'User does not exist.';
        RETURN;
    END;

    IF EXISTS (SELECT * FROM Users WHERE UserId = @UserId AND AccountStatus <> 'Active')
    BEGIN
        PRINT 'Warning: Account is not active.';
    END;

    SELECT
        u.Username,
        g.GameId,
        g.Title,
        g.Price,
        lg.AddedDate,
        gn.Name AS Genre
    FROM LibraryGames lg
    JOIN Libraries l ON lg.LibraryId = l.LibraryId
    JOIN Users u ON l.UserId = u.UserId
    JOIN Games g ON lg.GameId = g.GameId
    LEFT JOIN GameGenres gg ON g.GameId = gg.GameId
    LEFT JOIN Genres gn ON gg.GenreId = gn.GenreId
    WHERE u.UserId = @UserId
      AND (@GenreName IS NULL OR gn.Name = @GenreName)
    ORDER BY lg.AddedDate DESC;
END;
GO

EXEC sp_GetUserLibrary @UserId = 1;
EXEC sp_GetUserLibrary @UserId = 1, @GenreName = 'RPG';
EXEC sp_GetUserLibrary @UserId = 999;