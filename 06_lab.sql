use infs_skorzynskik;

-- zad 1

select avg(pensja) srednia from employee; 

select JOB_POSITION_ID, count(JOB_POSITION_ID), avg(pensja) from employee
group by JOB_POSITION_ID;

select DEPARTMENT_ID, AVG(TIMESTAMPDIFF(YEAR, BIRTH_DATE, CURRENT_DATE())) wiek from employee
group by DEPARTMENT_ID;

-- zad 2

select DEPARTMENT_ID, SUM(pensja) suma from employee
group by DEPARTMENT_ID
order by suma desc;

select JOB_POSITION_ID `stanowisko`, AVG(pensja) `średnia pensja` from employee
group by JOB_POSITION_ID
having COUNT(*) >= 3 and AVG(pensja) > 3000;

select DEPARTMENT_ID, COUNT(DISTINCT pensja) `różne pensje` from employee
group by DEPARTMENT_ID
having COUNT(EMPLOYEE_NAME) > 4
order by `różne pensje`;

-- zad 3

create table department as select * from company_2025.DEPARTMENT;
create table job_position as select * from company_2025.JOB_POSITION;

select d.DEPARTMENT_NAME, COUNT(*) `ilość pracowników` from department d left join
employee e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
group by d.DEPARTMENT_NAME;

select d.DEPARTMENT_NAME, CONCAT(e.FIRST_NAME, ' ', e.LAST_NAME) `imię i nazwisko`
from department d join
employee e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID;


-- zad 4

select e.LAST_NAME, j.POSITION_NAME
from employee e natural join job_position j
where YEAR(e.BIRTH_DATE) BETWEEN 1990 and 1999;

select e.FIRST_NAME, e.LAST_NAME from employee e, job_position j
where e.JOB_POSITION_ID = j.JOB_POSITION_ID and
j.POSITION_NAME like "Magazynier"
order by e.BIRTH_DATE desc
limit 5;

select CONCAT(c1.SHORT_NAME, ' - ', c2.SHORT_NAME) para from customer c1
join customer c2 on c1.CLIENT_ID + 5 = c2.CLIENT_ID;

-- zad 5

select j.POSITION_NAME, avg(e.pensja) `średnia pensja` from job_position j, employee e, department d
where j.JOB_POSITION_ID = e.JOB_POSITION_ID and e.DEPARTMENT_ID = d.DEPARTMENT_ID and
d.DEPARTMENT_NAME not in ("IT", "HR") and d.DEPARTMENT_NAME in (
	select d1.DEPARTMENT_NAME from department d1, employee e1
    where d1.DEPARTMENT_ID = e1.DEPARTMENT_ID
    group by d1.DEPARTMENT_NAME
    having COUNT(*) > 3
)
group by j.POSITION_NAME;

select j.POSITION_NAME, GROUP_CONCAT(CONCAT(e.FIRST_NAME, ' ', e.LAST_NAME) SEPARATOR ', ') `imiona i nazwiska`,
MAX(e.BIRTH_DATE) `data najmłodszej osoby`,
MIN(e.BIRTH_DATE) `data najstarszej osoby`
from job_position j, employee e, department d
where (j.JOB_POSITION_ID = e.JOB_POSITION_ID and d.DEPARTMENT_ID = e.DEPARTMENT_ID)
group by j.POSITION_NAME;


-- helpers

select * from employee;
select * from department;
select * from job_position;

rename table depratment to department;
































