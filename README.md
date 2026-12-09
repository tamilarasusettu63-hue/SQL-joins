# SQL: Answering Business Questions

## What I did
(Write 3-4 sentences in your own words: the database you built, the six
questions you answered, and which SQL features each one used.)

## Files
- `schema.sql`  - creates and fills the `customers` and `orders` tables
- `queries.sql` - six business questions, each with a query

## Output screenshots
See the `screenshots/` folder: one image per query (`01_where.png` to `06_cte.png`).

## How to run
    sqlite3 shop.db < schema.sql
    sqlite3 -header -column shop.db < queries.sql

## What I learned
(Write in your own words. Ideas to reflect on: what was the difference
between JOIN and LEFT JOIN when I looked for customers with no orders?
Why does WHERE not work on SUM() and what would I use instead? When did a
CTE make a query easier to read?)
