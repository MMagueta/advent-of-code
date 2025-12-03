CREATE TABLE [rotation] (
  [instruction] NVARCHAR(3),
  [ordinality] SMALLINT
);
GO

INSERT INTO [rotation]([instruction], [ordinality])
VALUES
('L68', 0),
('L30', 1),
('R48', 2),
('L5', 3),
('R60', 4),
('L55', 5),
('L1', 6),
('L99', 7),
('R14', 8),
('L82', 9);
GO

WITH [parsed] AS (
     SELECT
        [ordinality],
	CAST(LEFT([instruction], 1) AS CHAR(1)) AS [direction],
	CAST(SUBSTRING([instruction], 2, 3) AS SMALLINT) AS [distance]
     FROM [rotation]
),
[rec] AS (
SELECT CAST(-1 AS SMALLINT) AS [ordinality],
       CAST(NULL AS CHAR(1)) AS [direction],
       CAST(NULL AS SMALLINT) AS [distance],
       50 AS [dial],
       0 AS [count]
UNION ALL
SELECT p.[ordinality],
       p.[direction],
       p.[distance],
       CASE p.[direction]
         WHEN 'L' THEN (r.[dial] - p.[distance] + 100) % 100
	 WHEN 'R' THEN (r.[dial] + p.[distance]) % 100
       END AS [dial],
       CASE WHEN
       	      CASE p.[direction]
       	     	WHEN 'L' THEN (r.[dial] - p.[distance] + 100) % 100
	        WHEN 'R' THEN (r.[dial] + p.[distance]) % 100
	      END = 0
	    THEN r.[count] + 1
	    ELSE r.[count]
       END AS [count]
FROM [rec] AS r
JOIN [parsed] AS p ON p.[ordinality] = r.[ordinality] + 1
)
SELECT TOP 1 [count] AS [password] FROM [rec]
ORDER BY [ordinality] DESC;
