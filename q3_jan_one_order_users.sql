 -- q3_jan_one_order_users
 
 -- Q3 count of all users who were acquired in Jan 2025 and only placed one order in Jan and did not place any other order
 
 select count(*) from (
 select customer_code,count(order_id) from orders
 where month(placed_at)=1 and year(Placed_at)=2025
 and customer_code not in (select Customer_code from orders where month(Placed_at)<>1)
 group by customer_code
 having count(Order_id)=1) a;