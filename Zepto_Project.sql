drop table if exists  zepto;

create table zepto(
sku_id serial primary key,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discount numeric(5,2),
Availablequantity int,
discount_selling_price numeric(8,2),
weightInGms int,
outoffStock boolean,
quantity int
);

select * from zepto;

-- Data Explortion

select count(*) from zepto;

-- Simple Data
Select * from zepto
limit 10;

-- find Null Value

select * from zepto
where name is null
or
category is null
or
mrp is null
or
discount is null
or
availablequantity is null
or 
discount_selling_price is null
or 
weightingms is null
or
outoffstock is null
or
quantity is null;

-- Different Product categories

select distinct category 
from zepto
order by category;

select * from zepto;
-- Product in stock vs outof Stock

select outoffStock,count(sku_id) 
from zepto
group by outoffStock;


-- Product Name present in multiple time

select name,count(sku_id)
from zepto
group by name
having count(sku_id)>1
order by count(sku_id)desc;

-- Data Cleaning

-- product With price =0
select * from zepto
where mrp=0 or discount_selling_price =0;

-- return 1 row  so delete this row

delete from zepto
where mrp =0;

-- convert price to rupees

update zepto
set mrp = mrp/100.0,
discount_selling_price =discount_selling_price/100.0


select mrp,discount_selling_price from zepto;

-- Find the top 10 best-value ptoduct base on the discount precentage.

select distinct name,mrp,discount
from zepto
order by discount desc
limit 10;

-- What are the Product with High MRP but Out of Stock

select Distinct name,mrp
from zepto
where outoffStock = TRUE AND mrp >300
order by mrp desc;

--Calculate Estimated Revenu for Each Category

select * from zepto;

select category ,sum(quantity * discount_selling_price ) as total_Revenu
from zepto
group by category
order by total_Revenu;

-- Find all product where mrp is greater then 500 and discount is less then 10%

select  name ,mrp ,discount
from zepto
where mrp >500 and discount<10
order by mrp desc ,discount desc;

-- identify the topo 5 category offering the highest average discount percentage.

select category,round(avg(discount),2)as Avg_discount
from zepto
group by category
order by Avg_discount desc
limit 5;

-- Fing the price per gram for prodect above 100g and sort by best value

select * from zepto;
select distinct name,weightingms,discount_selling_price,
round(discount_selling_price/weightingms,2) as price_per_gram
from zepto
where weightingms >=100
order by price_per_gram;

-- Group the product into category like low, medium ,Bulk

select distinct name, weightingms,
case when weightingms <100 then 'Low'
   when weightingms  <500 then 'Medium'
else 'Bulk'
end as weight_category
from zepto;

-- What is the Total Inventory Weight per category 

select * from zepto;
select category,
sum(weightingms * availablequantity) as Total_weight
from zepto
group by Category
order by Total_weight;



