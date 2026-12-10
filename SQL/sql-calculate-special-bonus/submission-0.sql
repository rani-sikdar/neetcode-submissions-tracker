-- Write your query below
-- this question belongs to "case" type
-- when employee id is odd and name not start with M then salary as 100% bonus
-- else bonus is 0
select employee_id, 
case
    when employee_id%2 <> 0 and name not like 'M%'
    then salary
    else 0
end as bonus
from employees 
order by employee_id;