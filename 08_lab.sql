use infs_skorzynskik;

-- zad 1

select c.FULL_NAME, a.STREET, char_length(a.STREET), left(a.STREET, 5)
from client_address a, customer c
where a.CLIENT_ID = c.CLIENT_ID;

select c.SHORT_NAME, a.STREET, char_length(a.STREET), left(a.STREET, 5), t.ADDRESS_TYPE_NAME
from customer c
left join client_address a on c.CLIENT_ID = a.CLIENT_ID
left join address_type t on a.ADDRESS_TYPE = t.ADDRESS_TYPE_ID;

select p.PRODUCT_NAME, c.CATEGORY_NAME, left(p.PRODUCT_NAME, 3) from product p, category c
where p.CATEGORY_ID = c.CATEGORY_ID;

select PRODUCT_NAME, `DESCRIPTION` from product
where PRODUCT_ID in (SELECT PRODUCT_ID FROM order_position);

-- zad 2

select c.FULL_NAME, o.ORDER_NUMBER, o.ORDER_DATE, TIMESTAMPDIFF(DAY, o.ORDER_DATE, CURRENT_DATE())
from customer c, `order` o
where c.CLIENT_ID = o.CLIENT_ID;

select *,
CASE
	WHEN s.STATUS_NAME not in ("Zwrocone", "Zamkniete") THEN DATE_ADD(o.ORDER_DATE, INTERVAL 14 DAY)
END AS termin_platnosci
from `order` o, order_status s
where o.ORDER_STATUS = s.STATUS_ID;

select e.FIRST_NAME, e.LAST_NAME, e.DATE_OF_EMPLOYMENT, dayofweek(e.DATE_OF_EMPLOYMENT), d.DEPARTMENT_NAME `dzień tygodnia`
from employee e
left join department d on e.DEPARTMENT_ID = d.DEPARTMENT_ID;

select c.CLIENT_ID, GROUP_CONCAT(DISTINCT c.FULL_NAME) `pełna nazwa`, TIMESTAMPDIFF(DAY, MIN(o.ORDER_DATE), MAX(o.ORDER_DATE)) `różnica dni`
from customer c
left join `order` o on c.CLIENT_ID = o.CLIENT_ID
group by c.CLIENT_ID;

-- zad 3

select
	GROUP_CONCAT(DISTINCT c.FULL_NAME) `nazwa`,
    GROUP_CONCAT(CONCAT_WS(" ", a.STREET, a.POSTAL_CODE, a.CITY))
from customer c, client_address a
where c.CLIENT_ID = a.CLIENT_ID
group by c.CLIENT_ID;

select CITY, GROUP_CONCAT(distinct left(POSTAL_CODE, 2))
from client_address
group by CITY;

select 
	CONCAT(LAST_NAME, " ", FIRST_NAME) `nazwisko i imie`,
    d.DEPARTMENT_NAME,
    timestampdiff(day, e.DATE_OF_EMPLOYMENT, current_date()) `dni zatrudnienia`
from employee e
left join department d
on e.DEPARTMENT_ID = d.DEPARTMENT_ID;

select
	GROUP_CONCAT(DISTINCT c.FULL_NAME) `nazwa klienta`,
    GROUP_CONCAT(right(o.ORDER_NUMBER, 3) separator ", ") `numery zamówień`
from customer c
left join `order` o on c.CLIENT_ID = o.CLIENT_ID
group by c.CLIENT_ID;

select *,
	concat(
		left(lower(FIRST_NAME), 3),
		right(upper(LAST_NAME), 4),
        char_length(FIRST_NAME) + char_length(LAST_NAME)
    ) haslo
from employee;




-- helpers

select * from client_address;
select * from address_type;

create table address_type as select * from company_2025.ADDRESS_TYPE;





















