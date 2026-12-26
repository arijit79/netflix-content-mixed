# Netflix Content Catalogue Analysis (Python + SQL + Excel)

![Dashboard](dashboard.png)

By **Arijit Majumder** — fresher Data Analyst (MBA in Data Analytics, EIILM Kolkata). Learning portfolio project. I deliberately used three tools here because that is how analyst jobs actually work: clean in Python, answer questions in SQL, summarise for stakeholders in Excel.

**Business problem:** A streaming catalogue is a licensing budget made visible. What is in the library, which countries and genres dominate, and how recent is the content viewers are paying for?

**Tools:** Python (pandas) for cleaning/checks, SQL for business questions, Advanced Excel for the stakeholder summary.

## Key insights at a glance

| Metric | Value | What it means for the business |
|---|---|---|
| Titles analysed | 5,200 | A full catalogue-sized dataset |
| Movies vs TV shows | 3,494 (67.2%) vs 1,706 (32.8%) | Two-thirds movies, but TV drives binge hours |
| #1 content country | United States, 1,729 titles (33.2%) | One-third of the library is US content |
| #2 content country | India, 837 titles (16.1%) | India is the second-biggest content source — ahead of the UK |
| UK / South Korea | 566 (10.9%) / 487 (9.4%) | K-content is now a top-4 pillar |
| Biggest genre bucket | Comedy, 784 titles | Genre spread is even — no single genre dominates |
| Average movie runtime | 103 minutes | Standard feature length; no short-form shift visible |
| Average TV show length | 4.5 seasons | Shows run long enough to build habit |
| Content from 2015+ | 68.4% of catalogue | A recency-heavy library; older catalogue is thin |
| Content from 2020+ | 33.2% | One-third of everything is from the last few years |
| Top maturity rating | TV-MA, 1,910 titles | Adult-rated content is the largest rating bucket |

## Detailed findings

1. **India is the #2 content source.** United States 1,729 titles (33.2%), India 837 (16.1%), United Kingdom 566 (10.9%), South Korea 487 (9.4%), France 411, Japan 400, Canada 388, Spain 382. For an Indian viewer and an Indian analyst, that is the headline: Indian content is not a regional add-on, it is the second pillar. Recommendation: Indian originals and licensing deserve budget weight matching that share, and Hindi/regional discovery surfaces matter commercially.
2. **Movies dominate count, TV dominates commitment.** 67.2% movies vs 32.8% TV shows, but TV shows average 4.5 seasons — each TV title represents many more viewing hours and stronger retention. Recommendation: judge TV investment on hours and completion, not title count, or the catalogue will look movie-heavy while behaviour is series-heavy.
3. **Genre is evenly spread — depth everywhere, dominance nowhere.** Comedy 784, Kids 762, Romance 751, Drama 741, Thriller 733, Action 719, Documentary 710. The gap between #1 and #7 is only 74 titles. Recommendation: differentiation will not come from genre count; it comes from quality, originals and recommendation. Kids at #2 (762) quietly signals family-account strategy.
4. **The library is recency-heavy.** 68.4% of titles are from 2015+, 33.2% from 2020+. Yearly additions ran 305–383 through 2015–2021, dipped 2022–2024 (240, 207, 165), then jumped to 463 in 2025 in this data. Recommendation: older catalogue depth is the gap — classic licensing is cheaper than originals and fills the long tail.
5. **Indian content skews Romance/Drama/Thriller.** Of India's 837 titles, 566 are movies and 271 TV shows; top genres Romance (143), Drama (140), Thriller (131). Recommendation: Indian originals strategy already leans on emotional storytelling; comedy/action originals are the white space to test.
6. **Adult ratings lead.** TV-MA 1,910 titles, TV-14 1,537, PG-13 683, R 481, TV-PG 378, PG 211. Recommendation: parental controls and kids profiles are not features, they are necessities with this mix — which connects back to Kids being the #2 genre.
7. **Runtime is conventional.** Movies average 103 minutes. No evidence here of a short-form pivot inside the catalogue itself. Recommendation: short-form competition comes from other platforms, not from inside this library's format choices.

## How I built this — step by step

### 1. Data source (honest note)
Clearly-labelled **realistic synthetic catalogue modelled on the Kaggle Netflix titles dataset**: 5,200 titles with `show_id, type, title, country, release_year, rating, listed_in, duration_min, seasons`. Not Netflix's real internal catalogue. Every number is computed from the included files.

### 2. Python cleaning and checks (`analysis.py`)
- Loaded the CSV with pandas and printed shape first (5,200 × 9) — never analyse before knowing the shape.
- Checked missing values: `duration_min` is empty for TV shows (1,706 rows) and `seasons` empty for movies (3,494 rows). That is structural missingness, not dirty data — a movie has no seasons. I kept both columns and analysed each type separately instead of deleting rows or filling fake zeros. Knowing when NOT to impute is part of cleaning.
- Verified type mix, top countries and genre counts in pandas before writing any SQL, so SQL results had an independent cross-check.

### 3. SQL business questions (`sql_queries.sql`)
Five queries, MySQL-compatible, verified on the included database (`netflix.db`), outputs saved in `results/`:
1. **Type mix** — `COUNT(*)` by type with percentage via subquery `(SELECT COUNT(*) FROM titles)`.
2. **Top countries** — GROUP BY country, ORDER BY titles DESC, LIMIT 8. This produced the US/India headline.
3. **Genre mix** — GROUP BY listed_in, ordered descending.
4. **Recent growth** — titles per release_year from 2015, showing the recency-heavy shape and the 2022–24 dip.
5. **India share** — `100.0*SUM(country='India')/COUNT(*)` = 16.1%. The `100.0` avoids integer-division truncation.

### 4. Excel stakeholder summary (`Netflix_Summary.xlsx`)
- **Summary sheet:** total titles 5,200, movies 3,494, TV shows 1,706, India titles 837, average movie minutes 102.8 — the five numbers a manager asks for first.
- **By Country sheet:** top-8 country table for anyone who wants the detail without opening SQL.
- Excel is the delivery layer here, not the analysis layer — analysis happened in Python/SQL, Excel presents it.

### 5. Dashboard design choices
- Country bars sorted descending with India highlighted — the story for my audience.
- Type split and genre bars side by side; release-year trend below to show recency.
- KPI cards: titles, India share, movie %, 2015+ share.

### 6. Validation
Pandas counts, SQL outputs in `results/`, and Excel summary all agree: 5,200 titles, India 837 (16.1%), Comedy 784, 2015+ = 68.4%.

## Files in this repo

| File | What it is |
|---|---|
| `dashboard.png` | Dashboard screenshot above |
| `analysis.py` | Python/pandas cleaning checks and first-pass counts |
| `sql_queries.sql` | 5 business-question queries |
| `netflix.db` | Database with the `titles` table |
| `Netflix_Summary.xlsx` | Summary + By Country stakeholder sheets |
| `data/netflix_titles_cleaned.csv` | 5,200 titles behind every number |
| `results/01–05_*.csv` | Saved output of each SQL query |
| `README.md` | This file |

## How to reproduce
1. Python: `pip install pandas`, then run `python analysis.py` from this folder — it prints shape, type mix, top countries, genre counts.
2. SQL: open `netflix.db` in a SQLite/MySQL-compatible tool and run `sql_queries.sql` against table `titles`; compare with `results/*.csv`.
3. Excel: open `Netflix_Summary.xlsx` for the stakeholder view.
4. Check the headline: India 837 of 5,200 = 16.1%.

## Skills demonstrated
Python/pandas data checks, handling structural missing values correctly, SQL aggregation with percentage subqueries and LIMIT ranking, Excel summary design, mixed-tool workflow end to end.

## What I learned
The missing-values lesson was the real one: duration missing for TV shows is information, not dirt. Filling zeros would have destroyed the average-runtime number. I also learned the discipline of cross-checking the same count three ways (pandas, SQL, Excel) — when all three agree, I can defend the number in a room.

## Limitations and next steps
- Synthetic catalogue; real analysis needs viewership hours, completion rate and licensing cost per title — count alone does not prove value.
- One genre bucket per title here; real `listed_in` is multi-label and needs splitting before genre analysis.
- Country is single-valued; co-productions would need careful handling.
- Next steps: decade-wise catalogue depth, rating × genre matrix, and India-vs-US release-year trend to see if India's share is growing.

## 60-second interview explanation
"I analysed a 5,200-title streaming catalogue using the mixed-tool workflow analyst jobs ask for: Python for cleaning checks, SQL for business questions, Excel for the stakeholder summary. Movies are 67% of titles, the US is the top content country at 33%, and India is second with 837 titles, 16.1% — ahead of the UK and South Korea. Genre is evenly spread with Comedy first at 784, and 68% of the library is from 2015 onwards, so it is recency-heavy. One cleaning decision I am proud of: duration is missing for TV shows and seasons for movies — that is structural, so I analysed each type separately instead of filling zeros. I cross-checked every headline number in pandas, SQL and Excel."

## LinkedIn post draft (reach format)
India is Netflix's #2 content source in this catalogue: 837 of 5,200 titles.

Python cleaning, SQL questions, Excel summary — one mixed-tool project.

Will Indian originals overtake US content on global platforms?

#DataAnalyst #Python #SQL
