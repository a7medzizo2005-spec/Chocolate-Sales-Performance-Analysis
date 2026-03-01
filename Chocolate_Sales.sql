select * from Chocolate_Sales

--what the total sales and total boxes shipped

select
    sum(Amount) as Total_sales,
    sum([Boxes_shipped]) as Total_Boxes_Shipped
from Chocolate_Sales;


--what are total sales groubed by country

select Country , sum(Amount) as 'total sales by country'
from Chocolate_Sales
group by Country


--what are total sales by person sales 

select
    Sales_Person,
    sum(Amount) as Total_sales 
from Chocolate_Sales
group by Sales_Person


--whhat are sales by product

select
    Product,
    sum(Amount) as Total_Sales
from Chocolate_Sales
group by Product

--what are monthly sales

select 
    YEAR(date) as Year, 
    MONTH(date) as Month, 
    sum(Amount) as Total_Sales
from Chocolate_Sales
group by Year(date), Month(date)

--average revnue

select 
    sum(Amount) / sum([Boxes_Shipped])as Avg_Revenue_Per_Box
from Chocolate_Sales;

--top product

select 
    Product, 
    sum(Amount) as Total_Sales
from Chocolate_Sales
group by Product


--what is the yearly total sales and year over year
select
Year(date) as year,
sum(Amount) as total_sales
from [chocolate_sales]
group by Year(date)


--what percentage of total revnue
select 
    Country, 
    sum(Amount) as Country_Sales,
    (sum(Amount) * 100.0 / (select SUM(Amount) from Chocolate_Sales)) as Percentage_Contribution
from Chocolate_Sales
group by Country


--What is the quarterly sales performance by year?
select 
    YEAR(Date) as Sales_Year,
    CASE 
        When DATEPART(QUARTER, Date) = 1 THEN 'Q1'
        when DATEPART(QUARTER, Date) = 2 THEN 'Q2'
        when DATEPART(QUARTER, Date) = 3 THEN 'Q3'
        ELSE 'Q4'
    END as Quarter,
    sum(Amount) as Total_Sales,
    sum([Boxes_Shipped]) as Total_Boxes
from Chocolate_Sales
group by YEAR(Date), DATEPART(QUARTER, Date)
























