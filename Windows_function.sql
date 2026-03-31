use bigbasket;
Select *from products;
-- please give the windows function name
-- syntax :: windows_function() Over(Partition by cate_col_name order by col_name)
-- Row_number() Assign for count of number to each category.

-- Analyze the aggregate_function()-- 
-- how would you all product cost in category vice 
#Sum()
Select product_name,unit,
sum(price)
Over(partition by product_name order by unit)as total_price from products;

#Count
Select product_name ,brand ,price,
count(price)
Over (Partition by product_name order by brand)as Count_Unit from products
order by price limit 1;

#AVG()
Select *from orders;
Select order_id, delivery_status, payment_method,
AVG(total_amount)
Over (partition by order_id order by payment_method ) as AVG_per_Order from orders
order by total_amount limit 5;

#Min()
Select *from orders;
Select order_id, delivery_status,order_date,
Min(total_amount)
Over (partition by order_id order by delivery_status)as Minimum_amount from orders
order by total_amount limit 1;


#MAX()
Select *from products;
Select product_name, description, unit,
MAX(Price)
Over (partition by product_name order by description)as Maximum_price from products
order by price limit 5;

#Ranking function()
Select *from customers;
# row_number
Select first_name,registration_date, city,state,
Row_number()
Over (partition by first_name order by state)as count_name from customers;

#Row
Select first_name,registration_date, city,state,
Rank() 
Over (partition by first_name order by state)as count_name from customers;

#Dense_Rank()
Select first_name ,last_name,city,
Dense_Rank() 
Over (partition by first_name order by state)as count_name from customers;

 # Ntile(N): splits the data into "n" parts.
 Select *from products;
 Select product_name,description,price,
 ntile(2)
 Over (partition by brand order by price)as ntile_product from products;
 
 #Value function()
 #LAG()
 Select *From orders;
 Select order_id ,payment_method, total_amount,delivery_status,
 LAG(total_amount)
 Over (Partition by payment_method order by delivery_status)as previous_amount from orders
 order by total_amount limit 5;
 
# LEAD()
 Select order_id ,payment_method, total_amount,delivery_status,
 LEAD(total_amount)
 Over (Partition by payment_method order by delivery_status)as NEXT_amount from orders
 order by total_amount limit 3;
 
 #First_value()
 Select *From products;
 Select product_name, description, unit,
 First_value(Price)
 Over(Partition by brand order by unit)as first_price from products
 order by price limit 5;
 
 #Last_value
  Select *From products;
 Select product_name, description, unit,
 last_value(Price)
 Over(Partition by brand order by unit)as first_price from products
 order by price limit 2;

 
 
 
 
 




