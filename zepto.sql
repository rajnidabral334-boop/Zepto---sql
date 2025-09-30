create database Zeptodb;
create table zepto(
sku_id SERIAL PRIMARY KEY,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountpercent numeric(5,2),
available_quantity integer,
discounted_selling_price numeric(8,2),
weight_in_gms integer,
out_of_stock boolean,
quantity integer);

--  count of rows
select count(*)from zepto_v2;

-- sample data
select * from zepto_v2
limit 10;

-- null values
select * from zepto_v2
where name is null
or
category is null
or
mrp is null
or
discountpercent is null
or
discountedSellingPrice is null
or
weightingms is null
or
availableQuantity is null
or
outofstock is null
or
quantity is null;

-- different product categories
select distinct category
from zepto_v2
order by category;

-- Product in stock Vs out of stock
select outofstock, count(skuid)
from zepto_v2
group by outofstock;

-- product names present multiple times
select name, count(skuid) as "Number of skus"
from zepto_v2
group by name
having count(skuid)>1
order by count(skuid) desc;

-- Data cleaning
-- product with price=0
select *from zepto_v2
where mrp = 0 or discountedSellingPrice = 0;
SET SQL_SAFE_UPDATES = 0;

delete from zepto_v2
where mrp = 0;

-- convert paise to rupees
update zepto_v2
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

select mrp, discountedsellingprice from zepto_v2;

-- Insights

-- Q1. Find the top 10 best value products based on the different percentage.

Select distinct 
name, 
mrp, 
discountpercent
from zepto_v2
order by discountpercent desc
limit 10;

-- Q2. what are the products with high mrp but out of stock.

SELECT DISTINCT name, mrp
FROM zepto_v2
WHERE outofstock = TRUE 
  AND mrp > 300
ORDER BY mrp DESC;

-- Q3. Calculate estimated revenue for each category.

select category,
sum(discountedsellingprice * availablequantity) as total_revenue
from zepto_v2
group by category
order by total_revenue;

-- Q4. Find all products where mrp is greater than Rs 500 and discount is less than 10%.

select distinct name, mrp, discountpercent
from zepto_v2
where mrp>500 and discountPercent<10
order by mrp desc, discountPercent desc;

-- Q5.Identify the top 5 categories offereing the highest average discount percentage.alter

select category,
round(avg(discountpercent),2) as avg_discount
from zepto_v2
group by category
order by avg_discount desc
limit 5;

-- Q6. Find the price per gram for products above 100g and sort by best value.alter

select distinct name, weightingms, discountedsellingprice,
round(discountedsellingprice/weightingms) as price_per_gram
from zepto_v2
where weightInGms>= 100
order by price_per_gram;

-- Q7. Groups the product into categories like low, medium, bulk.

select distinct name, weightingms,
case when weightingms < 1000 then 'Low'
when weightingms < 5000 then 'Medium'
else 'Bulk'
End as weight_category
from zepto_v2;

-- Q8. What is the total inventory weight per category.

select category,
sum(weightingms * availablequantity) as total_weight
from zepto_v2
group by category
order by total_weight;






