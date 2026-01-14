-- q2_daily_new_customers

 -- Q2 find daily new customer count  from launch date
 
 select first_date,count(Customer_code) from (
 select customer_code,date(min(placed_at)) as first_date
 from orders
 group by customer_code) as a
 group by first_date;