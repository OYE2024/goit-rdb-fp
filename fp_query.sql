create schema pandemic;
use pandemic;

select * from infectious_cases;

create table countries (
	Code varchar(10) primary key,
    Entity varchar(255) not null
);

insert into countries (Code, Entity)
select distinct Code, Entity
from infectious_cases
where code is not null;

select * from countries;

alter table infectious_cases
drop column Entity;

alter table infectious_cases
modify column Code varchar(10) not null;

alter table infectious_cases
add primary key (Code, Year);

alter table infectious_cases
add constraint fk_country_code
foreign key (Code) references countries (Code);

select count(*) from infectious_cases;

-- task 3
select 
	code, 
	entity, 
    avg(number_rabies) as avg_number_rabies,
    min(number_rabies) as min_number_rabies,
    max(number_rabies) as max_number_rabies,
    sum(number_rabies) as sum_number_rabies 
from (
	select c.Code as code, c.Entity as entity, i.Number_rabies as number_rabies
	from infectious_cases as i
	inner join countries as c on i.Code = c.Code
	where i.Number_rabies != ''
) as temp_table
group by code, entity
order by avg_number_rabies desc
limit 10;

-- task 4
select 
	Year, 
    makedate(Year, 1) as first_day_of_year, 
    curdate() as cur_date,
    timestampdiff(year, makedate(Year, 1), curdate()) as diff_years
from infectious_cases;

-- task 5 
drop function if exists diff_years;

delimiter \\
create function diff_years(year int)
returns int
deterministic 
no sql
begin
	return timestampdiff(year, makedate(year, 1), curdate());
end 
\\

delimiter ;

select 
	Year, 
    diff_years(Year) as diff_years  
from infectious_cases;
 





