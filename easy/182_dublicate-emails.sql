--#182 - DUplicate Email
--Difficulty - easy


select email
from Person
group by email
having count(id) >1;