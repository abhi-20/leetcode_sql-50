--#1484 - to find for each date the number of different products sold and their names
--Difficulty - easy

select sell_date, count( distinct product) as num_sold,
group_concat(distinct product order by product separator ',') as products
from Activities
group by sell_date
order by sell_date