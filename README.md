# IMDB Movies Analysis using SQL

## Overview
A MySQL project exploring movie and director data, including movie counts, director information, female director representation, popularity, ratings, estimated profitability, and director performance.

## Database and tables
- Database: `project_movie_database`
- Tables: `directors`, `movies`
- Relationship: `directors.ID = movies.Director ID`

## Tools
- MySQL
- MySQL Workbench
- Optional: Power BI

## Questions explored
1. Retrieve all movies and directors.
2. Count movie records.
3. Find selected directors and directors whose names start with S.
4. Count female directors and list the first ten alphabetically.
5. Find the three most popular movies.
6. Find the three movies with highest estimated profit.
7. Find the highest-rated movie released since 1 January 2000.
8. Find movies directed by Brenda Chapman.
9. Find the director with the most movies.
10. Find the director with the highest total estimated profit.

## Main calculation
Estimated profit = Revenue - Budget. This is not audited net profit.

## How to run
1. Connect to your authorized MySQL database.
2. Run `USE project_movie_database;`.
3. Run `DESCRIBE directors;` and `DESCRIBE movies;` to verify column names.
4. Adjust SQL identifiers to match your schema, then execute the queries.

## Assumptions and data notes
- Gender coding follows the project brief: 1 = Female; 0 or 2 = Male.
- “Bankable” is not defined in the brief. This analysis uses estimated profit (Revenue - Budget); confirm whether the required definition is revenue or ROI instead.
- Check NULL financial values, duplicate IDs, unmatched director IDs, and date formats.
- Do not commit passwords, host details, or database secrets to GitHub.

## Outcome
The queries provide a structured analysis of movie records, director activity, popularity, ratings, and estimated financial performance.
