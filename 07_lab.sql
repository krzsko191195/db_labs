use infs_skorzynskik;

-- zad 1

SELECT c.CLIENT_ID, c.IS_COMPANY, c.TAX_IDENTIFIER, c.FULL_NAME, c.SHORT_NAME
FROM customer c
left join `order` o
on c.CLIENT_ID = o.CLIENT_ID
where o.ORDER_ID is null;

select * from customer
where CLIENT_ID not in
(select distinct CLIENT_ID from `order`);

select u.UNIT_NAME from inventory i
right join unit_of_measurement u
on i.UNIT_ID = u.UNIT_ID
where i.UNIT_ID is null;

select p.PRODUCT_ID, GROUP_CONCAT(DISTINCT p.PRODUCT_NAME) `nazwa produktu`, AVG(o.SELL_PRICE - p.PURCHASE_PRICE) `średni zysk`
from order_position o, product p
where o.PRODUCT_ID = p.PRODUCT_ID
group by p.PRODUCT_ID
order by `średni zysk` desc;


-- zad 2

select * from department;
select * from employee;
select * from `order`;
select * from order_status;

select distinct d.DEPARTMENT_NAME from department d, employee e, `order` o
where d.DEPARTMENT_ID = e.DEPARTMENT_ID and e.EMPLOYEE_NAME = o.EMPLOYEE_ID;

select GROUP_CONCAT(distinct d.DEPARTMENT_NAME) `nazwa departamentu`,
SUM(op.AMOUNT * op.SELL_PRICE) obrot,
SUM(op.AMOUNT * op.SELL_PRICE * IF(os.STATUS_NAME like "zwrocone", -1, 1)) wartosc -- bez zwroconych
from department d, employee e, `order` o, order_position op, order_status os
where d.DEPARTMENT_ID = e.DEPARTMENT_ID and e.EMPLOYEE_NAME = o.EMPLOYEE_ID and o.ORDER_ID = op.ORDER_ID and o.ORDER_STATUS = os.STATUS_ID
group by d.DEPARTMENT_ID;

select GROUP_CONCAT(distinct d.DEPARTMENT_NAME) `nazwa departamentu`, GROUP_CONCAT(distinct os.STATUS_NAME) `status`,
SUM(op.AMOUNT * op.SELL_PRICE) wartosc
from department d, employee e, `order` o, order_position op, order_status os
where d.DEPARTMENT_ID = e.DEPARTMENT_ID and e.EMPLOYEE_NAME = o.EMPLOYEE_ID and o.ORDER_ID = op.ORDER_ID and o.ORDER_STATUS = os.STATUS_ID
group by d.DEPARTMENT_ID, os.STATUS_ID;


-- zad 3

select concat(PRODUCT_NAME, " (", `DESCRIPTION`, ")")
from product;

select concat_ws(", ", PRODUCT_ID, CATEGORY_ID, PRODUCT_NAME, PURCHASE_PRICE, `DESCRIPTION`)
from product;

select GROUP_CONCAT(distinct d.DEPARTMENT_NAME), GROUP_CONCAT(CONCAT_WS(" ", e.FIRST_NAME, e.LAST_NAME)) from
department d, employee e
where d.DEPARTMENT_ID = e.DEPARTMENT_ID
group by d.DEPARTMENT_ID;

select GROUP_CONCAT(distinct c.CATEGORY_NAME), GROUP_CONCAT(p.PRODUCT_NAME) from
category c, product p
where c.CATEGORY_ID = p.PRODUCT_ID and c.CATEGORY_ID not in
(SELECT DISTINCT p.CATEGORY_ID FROM order_position op, product p where op.PRODUCT_ID = p.PRODUCT_ID);


-- zad 4

select o.ORDER_ID,
CASE o.ORDER_ID
	WHEN 3 THEN "Zakończone"
    WHEN 4 THEN "Zakończone"
    WHEN 7 THEN "Zakończone"
    WHEN 10 THEN "Zakończone"
    ELSE "Inny"
END `Status?`
from `order` o;

select p.PRODUCT_NAME,
case
	when i.AMOUNT = 0 then "Brak"
    when i.AMOUNT between 1 and 9 then "Mała ilość"
    when i.AMOUNT between 10 and 30 then "Średnia ilość"
    else "Duża ilość"
end dostepnosc
from
inventory i, product p
where p.PRODUCT_ID = i.PRODUCT_ID;

select CLIENT_ID, IFNULL(TAX_IDENTIFIER, "Klient indywidualny") from customer;

-- zad 5

select city, substring(POSTAL_CODE, 1, 2) from client_address;

select city, GROUP_CONCAT(DISTINCT substring(POSTAL_CODE, 1, 2))
from client_address
group by city;


select city, REGEXP_REPLACE(SUBSTRING(STREET, 5), "[0-9]", "") from client_address;





-- helpers

create table inventory as select * from company_2025.INVENTORY;
create table unit_of_measurement as select * from company_2025.UNIT_OF_MEASUREMENT;

create table product as select * from company_2025.PRODUCT;
create table order_position as select * from company_2025.ORDER_POSITION;

create table order_status as select * from company_2025.ORDER_STATUS;

create table category as select * from company_2025.CATEGORY;

create table client_address as select * from company_2025.CLIENT_ADDRESS;

select * from customer;
select * from product;
select * from order_position;

select * from category;
SELECT DISTINCT p.CATEGORY_ID FROM order_position op, product p where op.PRODUCT_ID = p.PRODUCT_ID;

select * from product p, order_position op
where p.PRODUCT_ID = op.PRODUCT_ID;


select * from client_address;































