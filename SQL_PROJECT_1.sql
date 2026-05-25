create database project;
use project;

create table customers(
customer_id int primary key,
full_name varchar(50) not null,
email varchar(50) not null,
phone varchar(16) not null,
city varchar(50) not null,
username varchar(20) unique not null,
comments varchar(30) not null
);

desc customers;

select * from customers;

-- duplicate table creation --
create table customers_backup as
select * from customers;

desc customers_backup;

select upper(trim(full_name)) from customers_backup;
select lower(trim(email)) from customers_backup;
select upper(trim(city)) from customers_backup;

set sql_safe_updates=0;

update customers_backup
set 
full_name = upper(trim(full_name)),
email = lower(trim(email)),
city = upper(trim(city)),
username = trim(username),
comments = trim(comments)
where customer_id>0;
   
select * from customers_backup;

update customers_backup
set phone = replace(phone,'-',''),
phone = replace(phone,' ','');

select * from customers_backup
where length(phone)=10;

select * from customers_backup
where email not like '%@%.%';


select email,count(*) as total from customers_backup
group by email
having count(*)>1;

select phone,count(*) as total from customers_backup
group by phone
having count(*)>1;

select full_name, count(phone) as total_phn_numbers from customers_backup
group by full_name;

select distinct full_name, count(username) as total from customers_backup
group by full_name;

select distinct * from customers_backup;
