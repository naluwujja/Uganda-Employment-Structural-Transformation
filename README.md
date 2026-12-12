# Project 1: Uganda's Employment Structure, 1991–2024

Author: Naluwujja Ashley Hope


## Research question

To what extent has Uganda's employment structure shifted from agriculture towards industry and services over time, and which economic sectors have contributed most to this change?

Supporting questions:
1. How have the employment shares of agriculture, industry and services changed from 1991 to 2024?
2. Is the pattern the same before and after 2013?
3. Which activities gained or lost share, and which created the most jobs?
4. What happened to manufacturing and construction inside industry?

## Data

- **Source file:** `Data.csv` (the file does not state its original source or methodology).
- **Content:** annual employment in thousands by economic activity, 1991–2024.
- **Size:** 816 rows, 7 columns (Year, Code, Activity, Classification level, Parent aggregate, Broad sector, Employment in thousands).
- **Important structure:** the file stacks four classification levels in one table: Overall (total), Broad Sector (3), Aggregate (6) and Detailed (14). Each level adds up to the total, so summing across levels counts every job three times.

## Files

| File | Purpose |
|---|---|
| `Data.csv` | Raw data |
| `employment_csv/Employment_Broad.csv` | Cleaned: 3 broad sectors by year (102 rows) |
| `employment_csv/Employment_Aggregate.csv` | Cleaned: 6 industry groups by year (204 rows) |
| `employment_csv/Employment_Detailed.csv` | Cleaned: 14 activities by year (476 rows) |
| `employment_csv/Years.csv` | Year list with a Period column (34 rows) |
| `Report_YourFullName.pdf` | Written report (covers both projects) |
| `Slides_YourFullName.pdf` | Presentation slides (6 slides, covers both projects) |

## Cleaning steps (Power Query)

1. Load `Data.csv` as a staging query named `Raw` (Enable load off). Remove the automatic Changed Type step and set types: Year as whole number, employment as decimal, the rest as text.
2. Rename `Employment in thousands` to `Employment_000`.
3. Trim text in all text columns.
4. Replace `Service` with `Services` in Broad sector (match entire cell contents).
5. Shorten long activity and group names (for example `Wholesale and Retail Trade; Repair of Motor Vehicles and Motorcycles` becomes `Wholesale & Retail Trade`).
6. Create three reference queries from `Raw` and filter `Classification level`:
   - `Employment_Broad`: Broad Sector. Keep Year, Broad sector, Employment_000.
   - `Employment_Aggregate`: Aggregate. Keep Year, Activity, Broad sector, Employment_000. Rename Activity to Industry group.
   - `Employment_Detailed`: Detailed. Keep Year, Activity, Parent aggregate, Broad sector, Employment_000. Rename Parent aggregate to Industry group.
7. Create `Years`: reference `Raw`, keep Year, remove duplicates, add a conditional column `Period` (1991–2012 if Year is at most 2012, otherwise 2013–2024).
8. Overall rows are used only to check totals (one 2012 total row has an invalid "X" in Parent aggregate).
9. Close & Apply.

Expected row counts: Employment_Broad 102, Employment_Aggregate 204, Employment_Detailed 476, Years 34.

## Data model

`Years[Year]` links one-to-many (single direction) to `Year` in each of the three employment tables. Set `Year` to "Don't summarize".

## Key DAX measures

- `Jobs (000s)`, `Share of Employment %` (share within the selected year, using REMOVEFILTERS on Broad sector)
- `Share 1991 %`, `Share 2024 %`, `Jobs 1991 (m)`, `Jobs 2024 (m)`, `Job Growth Multiple`
- `Agriculture Share %`, `Services Share %`, and agriculture share change measures for 1991–2024, 1991–2012 and 2013–2024 (in percentage points)
- `Detail Share %`, `Share Change 1991-2012 (pts)`, `Share Change 2013-2024 (pts)`, `Jobs Added 1991-2024 (000s)`, `Share of Total Job Growth %`, `Jobs Growth Rate %`

## Dashboard pages

1. Overview (KPI cards)
2. The broad shift (share lines, 1991 vs 2024 columns, jobs by sector)
3. Which sectors drove the change (share change bars for 1991–2012 and 2013–2024, share of job growth)
4. Industry and growth rates (industry share lines, growth rate bars)
5. Conclusions

Chart titles state the finding for each visual.

## Key findings

- Employment tripled, from 6.4 million to 19.8 million jobs (3.1x).
- Agriculture's share fell only 1.1 points (72.6% to 71.5%). Services rose 1.8 points (20.0% to 21.8%). Industry fell 0.7 points (7.5% to 6.7%).
- 1991–2012 was a real shift: agriculture -6.4 points, services +5.9, led by wholesale and retail trade (+2.1), construction (+1.7), transport (+1.0) and education (+0.9).
- The series breaks in 2013: agriculture jumps from 66.1% to 71.9% and services drops from 25.8% to 21.1% in one year. After 2013 shares barely move.
- Industry did not grow its share: manufacturing fell from 6.2% to 3.8%. Construction (1.0% to 2.4%) was the only industrial gainer.
- Agriculture created 9.5 million of the 13.4 million new jobs (71%).

## Recommendations

- Raise productivity and value addition in agriculture.
- Support labour-intensive manufacturing, for example agro-processing.
- Back job-creating services and construction with skills and finance.
- Confirm the 2013 break with the data provider before using the series for monitoring.

## Limitations

- The 2013 break means 1991–2012 and 2013–2024 should not be compared directly.
- The file does not state its source or methodology.
- Job counts do not show productivity, earnings or informality.

## Use of AI

I used Claude (Anthropic's AI assistant) to help plan the Power Query steps and DAX measures, choose visuals and chart titles, check figures against the data, and draft the report, slides and this README. I reviewed the numbers and built the dashboards in Power BI.
