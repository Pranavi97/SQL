SELECT max(cost) as highest
from TABLE

select *
FROM
where cost > 30 

select service,sum(cost) total
FROM
GROUP BY service
GROUP BY total DESC

select count(*)
from table 
GROUP BY service

select service
sum(cost)
FROM
group by service
having cost > 500

SELECT service,
round
sum(cost)*100/sum(sum(cost)) over (), 2


with service as (select service, sum(cost) as totalcost
from TABLE
group by service)

select * 

from service
where totalcost>(select sum)
