 -- q7_organic_acquisition_percentage
 
 -- Q7 percent of customers were organically acquired in jan 2025 (placed their first order without promo code)
  
 with cte as (
 select *,
 row_number() over (partition by customer_code order by placed_at) as order_number
 from orders
 where month(placed_at)=1 and year(placed_at)=2025
 )
 select count(case when order_number=1 and promo_code_name is null then customer_code end)/
 (select count(distinct(customer_code)) from cte)*100 as percentage
 from cte;