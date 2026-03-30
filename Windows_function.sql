SELECT * FROM product_sales.products;

-- please give the windows function name
-- syntax :: windows_function() Over(Partition by cate_col_name order by col_name)
-- Row_number() Assign for count of number to each category.

-- Analyze the aggregate_function()-- 
-- how would you all product cost in category vice 

Select product,brand ,Sum(Cost(Rupees))
over (partition by product order by brand)as runing_cost from products;