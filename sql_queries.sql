-- Netflix content analysis (MySQL-compatible, verified on SQLite)

-- 01_type_mix
SELECT type, COUNT(*) AS titles, ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM titles),1) AS pct FROM titles GROUP BY type;

-- 02_top_countries
SELECT country, COUNT(*) AS titles FROM titles GROUP BY country ORDER BY titles DESC LIMIT 8;

-- 03_genre_mix
SELECT listed_in, COUNT(*) AS titles FROM titles GROUP BY listed_in ORDER BY titles DESC;

-- 04_recent_growth
SELECT release_year, COUNT(*) AS titles FROM titles WHERE release_year>=2015 GROUP BY release_year ORDER BY release_year;

-- 05_india_share
SELECT ROUND(100.0*SUM(country='India')/COUNT(*),1) AS india_pct FROM titles;

