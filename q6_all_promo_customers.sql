 -- q6_all_promo_customers
 
 -- Q6 list customers who placed more than 1 order and all their orders are on promo only
  
 select customer_code,count(*),count(Promo_code_Name)
 from orders
 group by Customer_code
 having count(*)>1 and count(*)=count(Promo_code_Name);