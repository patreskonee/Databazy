--1 (Zobrazenie celkoveho predaja podla kategorie)
select category_name, total_revenue
from dbt_reporting.rpt_category_sales
order by total_revenue desc;

--2 (Zobrazenie top 10 produktov podla predaja)
select product_name, total_revenue
from dbt_reporting.rpt_top_products
where revenue_rank <= 10
order by revenue_rank;

--3 (Predaje podla statu)
select country_name, total_revenue
from dbt_reporting.rpt_country_sales
order by total_revenue desc
limit 10;