CREATE TABLE [ranges] (
    [raw] NVARCHAR(MAX)
);
GO


INSERT INTO [ranges] VALUES
('11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124');
GO

WITH [split_ranges] AS (
    SELECT TRIM([value]) AS [range_str]
    FROM STRING_SPLIT((SELECT TOP 1 [raw] FROM [ranges]), ',')
),
[parsed] AS (
    SELECT CAST(LEFT(range_str, CHARINDEX('-', range_str) - 1) AS INTEGER) AS [first_id],
           CAST(SUBSTRING(range_str, CHARINDEX('-', range_str) + 1, 50) AS INTEGER) AS [last_id]
    FROM [split_ranges]
),
[expand] AS (
    SELECT p.[first_id] AS [current], p.[last_id]
    FROM [parsed] AS p
    UNION ALL
    SELECT e.[current] + 1, e.[last_id]
    FROM [expand] AS e
    WHERE e.[current] < e.[last_id]
),
[checked] AS (
    SELECT [current] AS [id],
    	   CAST([current] AS VARCHAR(32)) AS [s]
    FROM [expand]
),
[invalids] AS (
    SELECT [id]
    FROM [checked]
    WHERE
        LEN([s]) % 2 = 0
        AND
        LEFT([s], len([s]) / 2) = RIGHT([s], LEN([s]) / 2)
)
SELECT SUM([id]) AS [invalid ids sum]
FROM [invalids];

