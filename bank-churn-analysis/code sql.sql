/*
-- checking duplicate customer/account/churn_log
select customerid, count(*) from account
group by customerid
having count(*)>1;

select * from account
where customerid::int in (15634602,15628319)
*/
/*
--checking missing values 
select count(*)-count(customerid),
count(*)-count(numofproducts),
count(*)-count(tenure),
count(*)-count(exited)
from account; 

select count(*)-count(customerid),
count(*)-count(churnreason)
from churn_log;

select count(*)-count(customerid),
count(*)-count(churnreason)
from churn_log;

select count(*)-count(customerid),
count(*)-count(geography),
count(*)-count(gender),
count(*)-count(age),
count(*)-count(tenure),
count(*)-count(estimatedsalary)
from customer;

select count(*)-count(customerid),
count(*)-count(snapshotmonth),
count(*)-count(endingbalance),
count(*)-count(isactivemonth)
from eom_balance;

select count(*)-count(customerid),
count(*)-count(transactiondate),
count(*)-count(amount)
from transaction;

*/

with data_churn as (
select distinct c.customerid, trim(initcap(c.surname)) as name, trim(initcap(c.geography)) as city,
c.gender, cast(c.age as int) as age, cast(c.tenure as int) as tenure, abs(cast(c.estimatedsalary as decimal)) as Salary,
cast(a.numofproducts as int), cast(a.exited as int), cl.churndate,cl.churnreason
from customer as c
left join account as a
on c.customerid = a.customerid
left join churn_log as cl
on c.customerid = cl.customerid::varchar
),
transactions as (
select customerid,to_char(transactiondate, 'mm-yyyy') as month, count(*) as numtransactionout, sum(amount) as sumamount
from transaction
group by customerid,to_char(transactiondate, 'mm-yyyy')
),
eom_balance as (
select eb.customerid, to_char(eb.snapshotmonth, 'mm-yyyy') as month, eb.endingbalance, eb.isactivemonth,
case when t.sumamount is not null then t.sumamount else 0 end as sumamount, case when t.numtransactionout is not null then t.numtransactionout else 0 end as numtransactionout, 
case when t.numtransactionout  >= 3 then 1 
Else 0 end as isactive,
row_number() over(partition by eb.customerid order by to_char(eb.snapshotmonth, 'mm-yyyy')desc) as ranknotchurn,
rank() over(partition by eb.customerid order by endingbalance asc) as rankchurn,
sum(case when t.numtransactionout  >= 3 then 1 Else 0 end) over(partition by eb.customerid order by month desc rows between current row and 2 following) as isactivelast3month,
avg(eb.endingbalance) over(partition by eb.customerid order by month desc rows between current row and 2 following) as avgbalance3month
from eom_balance as eb
left join transactions as t
on eb.customerid = t.customerid
and to_char(eb.snapshotmonth, 'mm-yyyy') = t.month
order by customerid, month
),
eom_balance_filter as (
select customerid, month, endingbalance, isactive,
sumamount,numtransactionout, ranknotchurn, rankchurn, isactivelast3month
from eom_balance 
where (endingbalance = 0 and sumamount != 0 and rankchurn = 1) or(
ranknotchurn = 1 and endingbalance != 0)
)
/*
select dc.customerid, name, dc.city, dc.gender, dc.age, 
case when dc.age < 30 then'Young Adults' 
when dc.age < 60 then 'Adults'
else 'Eldery' end as classage,
dc.tenure, dc.salary,
case when 
dc.exited = 1 and ebf.rankchurn = 1
then ebf.sumamount
when dc.exited = 0 and ebf.ranknotchurn = 1
then ebf.endingbalance end as last_balance, ebf.isactivelast3month,
dc.numofproducts,dc.exited, dc.churndate,dc.churnreason
from data_churn as dc
left join eom_balance_filter as ebf
on dc.customerid = ebf.customerid::varchar;*/

select customerid,month,endingbalance,sumamount,numtransactionout,isactive,
isactivelast3month,avgbalance3month from eom_balance;


