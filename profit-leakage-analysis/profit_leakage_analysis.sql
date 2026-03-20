-- verifying if nulls

select 
count(case when Order_ID is null then 1 end) as order_id_null,
count(case when sales is null then 1 end) as sales_null,
count(case when profit is null then 1 end)as profit_nill
 from ecommerce;
 
 -- verifying if duplicates
 
 select Order_ID, 
 count(*) as duplicates
 from ecommerce
 group by Order_ID
 having duplicates > 1;
 
 -- verifying the data 
  select min(Discount) min_discount,
 max(Discount) max_discount
 from ecommerce;
select min(Quantity) min_Quantity,
 max(Quantity) max_Quantity
 from ecommerce;
 
 -- Relationship between Discount and Profit
 
 select Discount, avg(profit) as avg_profit from ecommerce
 group by Discount
 order by Discount desc
 ;
 
 select (case when Discount = 0 then "No discount" 
			when Discount between 0.01 and 0.14 then "Low discount" 
            when Discount between 0.15 and 0.25 then "Medium discount"
            when Discount between 0.26 and 0.50 then "High discount"
            end) as discount_group,
           round(avg(profit),2) as avg_profit,
            round(avg(sales),2) as avg_sales
from ecommerce
group by discount_group
order by avg_profit; -- ### discount is not even helping sales (ineffective discounting strategy)###

-- Is this happening for ALL categories?

select Category, (case when Discount = 0 then "No discount" 
			when Discount between 0.01 and 0.14 then "Low discount" 
            when Discount between 0.15 and 0.25 then "Medium discount"
            when Discount between 0.26 and 0.50 then "High discount"
            end) as discount_group,
           round(avg(profit),2) as avg_profit,
            round(avg(sales),2) as avg_sales,
            round(((round(avg(profit),2))/(  round(avg(sales),2)))*100,2) as profit_margin
from ecommerce
group by Category,discount_group
order by profit_margin; 

-- Which sub-category has lowest profit

select
 Sub_Category,
 Category,
round(sum(profit),2) as total_profit,
round(sum(sales),2) as total_sales
 from ecommerce
 group by Sub_Category,Category
 order by total_profit;
 
 
select
(case when Discount = 0 then "No discount" 
			when Discount between 0.01 and 0.14 then "Low discount" 
            when Discount between 0.15 and 0.25 then "Medium discount"
            when Discount between 0.26 and 0.50 then "High discount"
            end) as discount_group,
 Sub_Category,
 Category,
round(sum(profit),2) as total_profit,
round(sum(sales),2) as total_sales
 from ecommerce
 group by Sub_Category,Category,discount_group
 order by total_profit; -- ### Office Supplies -> low profit due to low sales || Furniture -> losses due to high discount ###
 
 
