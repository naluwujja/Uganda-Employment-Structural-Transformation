SELECT * FROM Data

-- Question 1: Which five detailed economic activities employed the most people in 2024 (the latest year
SELECT TOP 5
       Activity,
       Broad_Sector,
       Employment_in_thousands
FROM   Data
WHERE  Classification_level = 'Detailed'
  AND  Year = 2024
ORDER BY Employment_in_thousands DESC;

-- Finding: Agriculture, Forestry and Fishing dominates with about 14.1 million jobs, nearly 8 times the next activity, Wholesale and Retail Trade (about 1.8 million).

-- Question 2: How many detailed activities sit under each parent aggregate, and how much do they employ in total and on average in 2024?
SELECT Parent_aggregate,
       COUNT(*)                                AS DetailedActivities,
       ROUND(SUM(Employment_in_thousands), 1)      AS TotalEmployment2024,
       ROUND(AVG(Employment_in_thousands), 1)      AS AvgPerActivity
FROM   Data
WHERE  Classification_level = 'Detailed'
  AND  Year = 2024
GROUP BY Parent_aggregate
ORDER BY TotalEmployment2024 DESC;
-- Finding: Agriculture (a single activity) is the largest parent aggregate at about 14.1 million jobs; the Trade/Transport/Accommodation/Business group is next with 5 activities and about 3.0 million jobs.

-- Question 3: Which detailed activities grew fastest in employment between 1991 and 2024?
SELECT Activity,
       ROUND(SUM(CASE WHEN Year = 1991 THEN Employment_in_thousands END), 1) AS Emp1991,
       ROUND(SUM(CASE WHEN Year = 2024 THEN Employment_in_thousands END), 1) AS Emp2024,
       ROUND((SUM(CASE WHEN Year = 2024 THEN Employment_in_thousands END)
            - SUM(CASE WHEN Year = 1991 THEN Employment_in_thousands END)) * 100.0
            / SUM(CASE WHEN Year = 1991 THEN Employment_in_thousands END), 1) AS GrowthPct
FROM   Data
WHERE  Classification_level = 'Detailed'
  AND  Year IN (1991, 2024)
GROUP BY Activity
ORDER BY GrowthPct DESC;
-- Finding: Real Estate and Business Services grew fastest (about +1,087%) followed by Construction (+646%), while Manufacturing grew slowest (+90%), so every activity at least almost doubled.


-- Question 4: Which detailed activities averaged more than 500 thousand jobs a year across 1991-2024, and what were their lowest and highest levels?
SELECT Activity,
       COUNT(*)                              AS YearsOfData,
       ROUND(AVG(Employment_in_thousands), 1)    AS AvgEmployment,
       ROUND(MIN(Employment_in_thousands), 1)    AS MinEmployment,
       ROUND(MAX(Employment_in_thousands), 1)    AS MaxEmployment
FROM   Data
WHERE  Classification_level = 'Detailed'
GROUP BY Activity
HAVING AVG(Employment_in_thousands) > 500
ORDER BY AvgEmployment DESC;
-- Finding: Only three of 14 activities pass 500 thousand on average (Agriculture about 8.06 million, Wholesale and Retail about 1.14 million, Manufacturing about 558 thousand), each with 34 years of data.

-- Question 5: What share of total employment did the Services sector hold in each year?
SELECT s.Year,
       ROUND(s.Employment_in_thousands, 1)  AS ServiceEmployment,
       ROUND(t.Employment_in_thousands, 1)  AS TotalEmployment,
       ROUND(s.Employment_in_thousands * 100.0 / t.Employment_in_thousands, 1) AS ServiceSharePct
FROM   Data AS s
JOIN   Data AS t
       ON s.Year = t.Year
WHERE  s.Code = 'EMP_BR_SER'
  AND  t.Code = 'EMP_TOT'
ORDER BY s.Year;
-- Finding: The Services share rose steadily from 20.0% (1991) to 25.8% (2012), then dropped to 21.1% in 2013 and has crept back to 21.8% by 2024, a break that looks like a data revision rather than real job losses.