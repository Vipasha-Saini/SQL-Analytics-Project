 -- q4_inactive_promo_customers
 
 -- Q4 list all customers with no order in the last 7 days but were acquired one month ago with their first order on promo.
 -- consider current date as 31-march-2025
 
with cte as (
 select Customer_code,min(placed_at) as first_order_date,
 max(placed_at) as latest_order_date from orders
 group by customer_code)
 select cte.*,Promo_code_Name
 from cte inner join orders o on
 cte.Customer_code=o.Customer_code
 and cte.first_order_date=o.Placed_at
 where o.promo_code_name is not null
 and latest_order_date < '2025-03-24'
 and first_order_date <'2025-02-28';