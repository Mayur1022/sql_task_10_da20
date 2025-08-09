--1.sales report based on year(sales_yearly_report)

CREATE or replace PROCEDURE sales_yearly_report()
LANGUAGE plpgsql
AS $$
BEGIN
create table sales_yearly_report as
select extract(year from order_date) as report_year,round(sum(sales)) as total_sales,
sum(qty) as total_quantity,round(sum(profit))as total_profit,
avg(sales) as avg_sales from sales
group by report_year order by report_year asc;
END;
$$;

call sales_yearly_report();

SELECT * FROM sales_yearly_report;
---------------------------------------------------------
--2.sales report based on month and year(sales_monthly_yearly_report)

CREATE or replace PROCEDURE sales_monthly_yearly_report()
LANGUAGE plpgsql
AS $$
BEGIN
create table sales_monthly_yearly_report as select extract(year from order_date) as report_year,
to_char(order_date,'Month')as report_month,
round(sum(sales)) as total_sales,
sum(qty) as total_quantity,round(sum(profit))as total_profit,avg(sales)as avg_sales from sales
group by report_year,report_month order by report_year asc;
END;
$$;

call sales_monthly_yearly_report();

select * from sales_monthly_yearly_report;
-------------------------------------------
--3.sales report based on ship mode and year(ship_mode_sales_report)

CREATE or replace PROCEDURE ship_mode_sales_report()
LANGUAGE plpgsql
AS $$
BEGIN
create table ship_mode_sales_report as
select extract(year from order_date) as report_year,ship_mode,
round(sum(sales)) as total_sales,
sum(qty) as total_quantity,round(sum(profit))as total_profit,avg(sales) as avg_sales
from ecom_data
group by report_year,ship_mode order by report_year asc;
END;
$$;

call ship_mode_sales_report();

select * from ship_mode_sales_report;
-------------------------------------------

--4.sales report based on region(region_sales_report)

CREATE or replace PROCEDURE region_sales_report()
LANGUAGE plpgsql
AS $$
BEGIN
create table region_sales_report as
select region,
round(sum(sales)) as total_sales,
sum(qty) as total_quantity,round(sum(profit))as total_profit,avg(sales)as avg_sales
from ecom_data
group by region ;
END;
$$;

call region_sales_report();

select * from region_sales_report;
-------------------------------------------------------------------

