-- q1_top_outlet_by_cuisine

-- Q1 find top 1 outlet by cuisine type

with cte as (
select cuisine,Restaurant_id,count(*) as order_count
from orders
group by cuisine,Restaurant_id)
select * from (
select *,
row_number() over (partition by cuisine order by order_count desc) as rn
 from cte) a 
 where rn=1;