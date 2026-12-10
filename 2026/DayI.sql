/*
Maybe there's a faster way to find what they're looking for: identify the three most common IDs in the list. For example:

57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76

In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the gizmos, contraptions, and apparatuses! (Multiplying these IDs together gives 186276.)

Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?

*/


WITH [t] AS (SELECT TOP 3
       CAST([value] AS INTEGER) AS [answer],
       ROW_NUMBER() OVER (order by count(*) DESC) AS [row_number]
FROM STRING_SPLIT('57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76', CHAR(10))
group by [value]
order by count(*) DESC)
SELECT
  MAX(CASE WHEN [row_number] = 1 THEN [answer] END) *
  MAX(CASE WHEN [row_number] = 2 THEN [answer] END) *
  MAX(CASE WHEN [row_number] = 3 THEN [answer] END)
FROM [t];
GO
