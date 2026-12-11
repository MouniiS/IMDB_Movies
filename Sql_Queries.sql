show databases;
use project_movie_database;
show tables;
describe directors;
describe movies;

-- a. All data about movies
select * from movies;

-- b. All data about directors
select * from directors;

-- c. How many movies are present in IMDB
select count(*) as Total_Movies from movies;

-- d.Find these 3 directors: James Cameron ; Luc Besson ; John Woo
select * from directors where name in ('James Cameron', 'Luc Besson', 'John Woo');

-- e. Find all directors with name starting with S
select * from directors where name like "S%";

-- f. Count female directors
select count(*) as Female_Count from directors where gender=1;

-- g. Name of the 10th first women directors
select id,name from directors where gender=1 order by name limit 10;

-- h. 3 most popular movies
select id,`original_title`,popularity from movies order by popularity desc limit 3;

-- i. 3 most bankable movies
select id,`original_title`, budget, revenue, (revenue - budget) 
as estimated_profit from movies where Budget is not null
and revenue is not null order by estimated_profit desc limit 3;

-- j. Most awarded average vote since the January 1st, 2000
select id, `original_title`, `release_date`, `vote_average` from movies
where `release_date` >= '2000-01-01'
and `vote_average` is not null
order by `vote_average` desc limit 1;

-- k. Movies directed by Brenda Chapman
select m.id, m.`original_title`, m.`release_date` from movies as m
join directors as d on m.`director_id` = d.id
where d.name = 'Brenda Chapman';

-- l. Which director made the most movies
select d.id, d.name,count(*) as movie_count from directors as d
join movies as m on m.`director_id` = d.id
group by d.id, d.name
order by movie_count desc limit 1;

-- m. Which director is the most bankable
select d.id, d.name, sum(m.revenue - m.budget) as total_estimated_profit
from directors as d
join movies as m on m.`director_id` = d.id
where m.Budget is not null and m.revenue is not null
group by d.id, d.name
order by total_estimated_profit desc
limit 1;

