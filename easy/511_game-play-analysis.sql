--#511 - Find first login date for each players
--Difficulty - easy


select player_id, min(event_date) as first_login
from Activity
group by player_id;