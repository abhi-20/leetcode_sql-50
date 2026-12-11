--#1587 - report the name and balance of users with a balance higher than 10000
--Difficulty - easy

select u.name, sum(t.amount) as balance
from Transactions t
left join Users u
on t.account = u.account
group by t.account
having sum(t.amount) > 10000