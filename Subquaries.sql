Select * from products;
#1: Find all products whose price is above the product average
Select prod_id ,prod_name , category,price
from products
Where price >(Select Avg(price)from products);

#Q2: List products that have never been ordered
Select prod_id ,prod_name ,price
from products
Where prod_id Not in(
				Select Distinct prod_id  from orders);

-- Alternative using NOT EXISTS (better for NULL handling):
Select p.prod_id, p.prod_name,p.price
from products p
Where Not Exists(Select 1 from orders o 
				Where o.prod_id=p.prod_id);
                
                
#Q3: Find the second-highest price
Select mAx(price)as second_highest_salary
from products
where price>(Select Max(price)from products);

Select distinct price
from products 
order by price Desc
limit 1 offset 1; # offset is used indexing the price 0 1 2 ..

-- # Show order where average price  exceeds 120
select prod_id,AVG(price)as avg_price
from products 
group by prod_id
HAving Avg(price)>50;

-- Alternative using subquery in FROM clause:
Select product_id ,avg_price
from (Select prod_id as product_id ,avg(price)as avg_price from products
group by prod_id ) as orders_averages
where avg_price>70;

# Get product who placed orders in the last 5 days
select prod_id ,prod_name
from products
where prod_id In(Select Distinct prod_id from orders
				Where order_date>=current_date ()- interval 30 Day
)


#Correlated Subqueries (6-10)
#Find employees earning more than their department average
 


             