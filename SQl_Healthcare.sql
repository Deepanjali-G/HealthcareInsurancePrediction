create schema healthcare;
use healthcare;

select `Customer ID` , count(*) as ct from hosp
group by `Customer ID`
order by ct desc;

SET SQL_SAFE_UPDATES = 0;

delete from hosp
where `Customer ID` ="?";

alter table hosp
modify  `Customer ID` varchar(10) not null;

alter table hosp
add primary key ( `Customer ID`);

alter table medic
modify  `Customer ID` varchar(10) not null;

alter table medic
add primary key ( `Customer ID`);

SET SQL_SAFE_UPDATES = 1;
select `Customer ID` , count(*) as ct from hosp
group by `Customer ID`
order by ct desc;

SELECT 
    m.diabetes,
    m.`Heart Issues`,
    round(AVG(h.age),0) AS avg_age,
    round(AVG(h.children),0) AS avg_child_dep,
    round(AVG(m.BMI),2) AS avg_bmi,
    round(AVG(h.charges),2) AS avg_charges
FROM
    (select * , 2022 - year AS age
    from hosp) h,
    (SELECT 
        *,
            CASE
                WHEN HBA1C > 6.5 THEN 'Yes'
                ELSE 'No'
            END AS diabetes
    FROM
        medic) m
	where h.`Customer ID` = m.`Customer ID`
GROUP BY m.diabetes ,m.`Heart Issues`;

select `Hospital tier`,count(*) as ct
from hosp
group by `Hospital tier`
order by ct ;

select `City tier`,count(*) as ct
from hosp
group by `City tier`
order by ct ;

SET SQL_SAFE_UPDATES = 0;
update hosp
set `Hospital tier` = "tier - 2"
where `Hospital tier` = "?";

update hosp
set `City tier` = "tier - 2"
where `City tier` = "?";
SET SQL_SAFE_UPDATES = 1;

select `Hospital tier`, `City tier` , avg(charges) as avg_charges
from  hosp
group by `Hospital tier`,`City tier`;

select `Cancer history`, surgery, count(*) as count_pat
from (
select *, 
case 
when NumberOfMajorSurgeries>= 1 then "Yes"
else "No"
end as surgery
from  medic) m
group by `Cancer history`, surgery
having `Cancer history` = "yes"
;

select * from hosp ;
select `State ID` , count(*) as ct
from hosp
group by `State ID`
order by ct desc;
SET SQL_SAFE_UPDATES = 0;
update hosp
set `Hospital tier` = "tier - 2"
where `Hospital tier` = "?";