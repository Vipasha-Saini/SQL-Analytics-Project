 -- q5_every_third_order
 -- Q5 Find customer after their every third order 
  
 with cte as (
 select *,
 row_number() over (partition by customer_code order by placed_at) as order_number
 from orders)
 select * from cte
 where order_number%3=0;