--#1084 - Report products that were only sold in the first quarter of 2019, between 2019-01-01 and 2019-03-31 inclusive
--Difficulty - medium

select p.product_id, p.product_name
from Sales s
left join Product p
on s.product_id = p.product_id
group by s.product_id
having min(s.sale_date) >= '2019-01-01'
and max(s.sale_date) <= '2019-03-31'