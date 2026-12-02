
USE SteamDW;
GO

DECLARE @StartDate DATE = '2000-01-01';
DECLARE @EndDate DATE = '2050-12-31';

;WITH DateSeries AS
(
    SELECT @StartDate AS CurrentDate

    UNION ALL

    SELECT DATEADD(DAY, 1, CurrentDate)
    FROM DateSeries
    WHERE CurrentDate < @EndDate
)
INSERT INTO DimDate
(
    DateKey,
    FullDate,
    DayNumber,
    MonthNumber,
    MonthName,
    QuarterNumber,
    YearNumber,
    DayOfWeek
)
SELECT
    CONVERT(INT, FORMAT(CurrentDate, 'yyyyMMdd')),
    CurrentDate,
    DAY(CurrentDate),
    MONTH(CurrentDate),
    DATENAME(MONTH, CurrentDate),
    DATEPART(QUARTER, CurrentDate),
    YEAR(CurrentDate),
    DATENAME(WEEKDAY, CurrentDate)
FROM DateSeries
OPTION (MAXRECURSION 0);
GO
