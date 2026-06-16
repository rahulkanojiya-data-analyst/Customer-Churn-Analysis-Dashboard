create database churn_analysis;
use churn_analysis;
select count(*) as Total_Customer 
 from customer_churn;

select churn,count(*) as Churn_Count
 from  customer_churn
group by churn;
select gender,count(*) as Customers
from customer_churn
group by gender;
select gender,count(*) as churn_Count
from customer_churn
where churn="Yes"
group by gender;

select contract,count(*) as Customers
from customer_churn
group by contract;
select contract,count(*) as Customer_churned
from customer_churn
where churn="Yes"
group by contract;

select avg(MonthlyCharges)
from customer_churn;

select avg(MonthlyCharges)
from customer_churn
where churn="Yes";

select avg(MonthlyCharges)
from customer_churn
where churn="No";

select CustomerId,Monthlycharges
from customer_churn
order by MonthlyCharges DESC
limit 10;

select CustomerId,Tenure
from customer_churn
order by Tenure desc
Limit 20;

select CustomerId ,MonthlyCharges,
case
when MonthlyCharges<35 Then 'Low'
when MonthlyCharges<70 Then 'Medium'
else 'High'
end as ChargeCategory
from customer_churn;

select 
round(
 count(case when churn="Yes" Then 1 End)
*100/count(*),
2
) as Customer_churn_Rate
from customer_churn;
