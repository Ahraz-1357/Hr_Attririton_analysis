create database hr;
use hr;


select * from Hr_Data; 

SELECT 
    Attrition,
    COUNT(*) AS Count
FROM Hr_Data
WHERE Attrition IN ('Yes', 'No')
GROUP BY Attrition;

-- Overall attrition rate kitna % hai?  
select 
sum(case when attrition = 'Yes' then 1 else 0 end)*100.0/count(*)
from hr_data;
-- Department column mein kitne unique values hain aur kya hain?
select  distinct department from hr_data
group by department;
-- Age column ka average, minimum, aur maximum kya hai?
select
avg(Age) as avg_age,
min(Age) as min_age,
max(Age) as max_age
 from hr_data;
 -- MonthlyIncome ka average, min, max nikaalo.
 select
avg(MonthlyIncome) as avg_age,
min(MonthlyIncome) as min_age,
max(MonthlyIncome) as max_age
 from hr_data;
 -- Gender ke hisaab se total employees ka count nikaalo.
 select
 count(*),
 gender
 from hr_data
 group by gender;
 -- JobRole mein kitni unique roles hain?
 select distinct jobrole from hr_data;
 -- EducationField ke unique values aur unka count nikaalo.
 select count(*), EducationField from hr_data group by EducationField ;
 -- OverTime column mein "Yes" aur "No" ka count kya hai?
 select 
 count(*),
 overtime
 from hr_data
 group by overtime;
 -- Sirf wo employees dikhao jinka Attrition = 'Yes'.
 select * from hr_data
 where attrition = 'Yes';
 -- MonthlyIncome > 10000 wale kitne employees hain?
 select count(*) as 'employees having monthly income > 10000' from employees
 where MonthlyIncome > 10000;
 -- Department ke hisaab se attrition rate (%) nikaalo.

SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_data
GROUP BY Department;
-- JobRole ke hisaab se average MonthlyIncome nikaalo.

 select
 JobRole,
 ROUND(avg(MonthlyIncome),2) as Avg_Monthly_Income
 from hr_data
 group by JobRole;
 -- Gender ke hisaab se attrition rate compare karo.
 
SELECT
    Gender,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_data
GROUP BY Gender;

-- MaritalStatus ke hisaab se count aur attrition rate nikaalo.

 SELECT
    MaritalStatus,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_data
GROUP BY MaritalStatus;
-- OverTime = 'Yes' wale employees ka average MonthlyIncome kya hai vs OverTime = 'No' wale?
 select * from hr_data;
 select
 OverTime,
 ROUND(avg(MonthlyIncome),2) as Avg_Monthly_Income
 from employees
 group by OverTime;
 -- Age ko ascending order mein sort karke top 10 youngest employees dikhao.

 select *
 from(
 select *,
 dense_rank() over(order by age) as age_value
 from hr_data
 ) t
 where age_value<=10;
 --19. BusinessTravel ke unique categories aur unka count nikaalo.
 select BusinessTravel,count(*)count_values from hr_data
 group by BusinessTravel;
--20 Education level (1-5) ke hisaab se average MonthlyIncome nikaalo.

select Education,avg(MonthlyIncome) from hr_data
group by Education;

/*21 Age ko bands mein baato (20-30, 31-40, 41-50, 50+) aur har band ka attrition rate 
nikaalo (CASE WHEN).*/

SELECT 
    CASE 
        WHEN age BETWEEN 20 AND 30 THEN '20-30'
        WHEN age BETWEEN 31 AND 40 THEN '31-40'
        WHEN age BETWEEN 41 AND 50 THEN '41-50'
        ELSE 'Other'
    END AS age_band,
    COUNT(*) AS total_count
FROM 
    hr_data
GROUP BY 
    CASE 
        WHEN age BETWEEN 20 AND 30 THEN '20-30'
        WHEN age BETWEEN 31 AND 40 THEN '31-40'
        WHEN age BETWEEN 41 AND 50 THEN '41-50'
        ELSE 'Other'
    END;
-- 22 YearsAtCompany ko tenure bands mein baato (0-2, 3-5, 6-10, 10+) aur attrition rate nikaalo.

select 
case when Yearsatcompany between 0 and 2 then '0-2'
     when YearsAtCompany between 3 and 5 then '3-5'
     when YearsAtCompany Between 6 and 10 then '6-10'
     when YearsAtCompany >10 then '10+'
end as YearsAtCompany_att_rate,
count(*) as No_of_emp
from HR_DATA
group by 
case when Yearsatcompany between 0 and 2 then '0-2'
     when YearsAtCompany between 3 and 5 then '3-5'
     when YearsAtCompany Between 6 and 10 then '6-10'
     when YearsAtCompany >10 then '10+'
end
--23 Department aur OverTime dono ke combination se attrition rate nikaalo (2-column GROUP BY).
SELECT
    Department,
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS attrition_rate
FROM HR_DATA
GROUP BY Department, OverTime
ORDER BY Department, OverTime;
--24 JobSatisfaction level (1-4) ke hisaab se attrition rate nikaalo — 
--kya low satisfaction wale zyada attrite karte hain?
select JobSatisfaction,
count(*) as number_of_empl,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*(100.0)/count(*),2) as attrition_rate
from HR_DATA
group by JobSatisfaction;
/*WorkLifeBalance score ke hisaab se attrition rate compare karo.*/
select WorkLifeBalance,count(*) as number_of_empl,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
round(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*(100.0)/count(*),2) as attrition_rate
from HR_DATA
group by WorkLifeBalance;
/* 26 DistanceFromHome ko bands mein baato (0-5, 6-15, 16+ km) aur attrition rate check karo —
kya dur rehne wale zyada chhodte hain?*/
select 
case when DistanceFromHome between 0 and 5 then '0-5'
     when DistanceFromHome between 6 and 15 then '6-15'
     when DistanceFromHome >16 then '16+'
end as DistanceFromHome_att_rate,
count(*) as No_of_emp,
sum(case when attrition = 'Yes' then 1 else 0 end ) as attrition_count,
sum(case when attrition = 'Yes' then 1 else 0 end )*100.0/count(*) as attrition_rate
from HR_DATA
group by 
case when DistanceFromHome between 0 and 5 then '0-5'
     when DistanceFromHome between 6 and 15 then '6-15'
     when DistanceFromHome >16 then '16+'
end
order by sum(case when attrition = 'Yes' then 1 else 0 end )*100.0/count(*) desc;
-- 27 PercentSalaryHike ka average nikaalo attrition Yes vs No groups ke liye.
select Attrition,avg(PercentSalaryHike) as AVG_of_empl from HR_DATA
group by attrition;

-- 28.NumCompaniesWorked ke hisaab se attrition rate nikaalo — jyada 
--companies badalne wale zyada attrite karte hain kya?
select 
case when NumCompaniesWorked between 0 and 1 then '0-1'
     when NumCompaniesWorked between 2 and 5 then '2-5'
     when NumCompaniesWorked >=6 then '6+'
end as NumCompaniesWorked_att_rate,
count(*) as No_of_emp,
sum(case when attrition = 'Yes' then 1 else 0 end ) as attrition_count,
sum(case when attrition = 'Yes' then 1 else 0 end )*100.0/count(*) as attrition_rate
from HR_DATA
group by 
case when NumCompaniesWorked between 0 and 1 then '0-1'
     when NumCompaniesWorked between 2 and 5 then '2-5'
     when NumCompaniesWorked >=6 then '6+'
end

--29.StockOptionLevel ke hisaab se attrition rate compare karo.
SELECT 
    StockOptionLevel,
    COUNT(*) AS No_of_emp,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attrition_rate
FROM HR_DATA
GROUP BY StockOptionLevel
ORDER BY StockOptionLevel;
-- 30 TrainingTimesLastYear ke hisaab se attrition rate nikaalo.
SELECT 
    TrainingTimesLastYear,
    COUNT(*) AS No_of_emp,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attrition_rate
FROM HR_DATA
GROUP BY TrainingTimesLastYear
ORDER BY TrainingTimesLastYear;
-- 31 Window function use karke JobRole ko attrition rate ke hisaab se RANK() karo.

SELECT 
    JobRole,
    COUNT(*) AS No_of_emp,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attrition_rate,
    rank() over(order by SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END ) * 100.0 / COUNT(*) desc) as ranking
FROM HR_DATA
GROUP BY JobRole

-- 32 Department ke andar JobRole-wise attrition rate rank karo (PARTITION BY Department).
SELECT 
    JobRole,
    COUNT(*) AS No_of_emp,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attrition_rate,
    rank() over(partition by department order by SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) desc) as ranking
FROM HR_DATA
GROUP BY Department,JobRole
-- 33 Ek query likho jo top 5 sabse high-risk employee groups nikaale — combining OverTime='Yes', 
--low JobSatisfaction, aur YearsAtCompany <= 2 (multi-condition WHERE).
select top 5 * from hr_data
where OverTime='Yes' and JobSatisfaction in (0,1) and YearsAtCompany <=2
order by JobSatisfaction;
 
-- 34 PerformanceRating aur Attrition ke beech relationship dekho —
--kya high performers bhi attrite karte hain, ya sirf low performers?
select PerformanceRating,
sum(case when attrition = 'Yes' then 1 else 0 end)*100.0/count(*) as attrition_rate
from HR_DATA
group by PerformanceRating;
--35. Har JobRole ke liye average TotalWorkingYears aur attrition rate ek saath nikaalo — 
--kya experienced employees ki roles mein bhi attrition high hai?
SELECT 
    JobRole,
    AVG(TotalWorkingYears) AS Avg_Working_Years,
    SUM(CASE 
        WHEN Attrition = 'Yes' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*) AS attrition_rate
FROM HR_DATA
GROUP BY JobRole
ORDER BY attrition_rate DESC;
--36.Ek CTE (WITH clause) banao jo pehle attrition rate by department calculate kare, 
--phir usko overall average se compare kare (kaunse departments average se upar hain).
with calcu as (
    select 
    Department,
    sum(case when attrition = 'Yes' then 1 else 0 end)*100.0/count(*) as attrition_rate
    from HR_DATA
    group by Department
)
select 
    department,
    case when attrition_rate>(select avg(attrition_rate) from calcu) then 'Above'
    else 'Below'
end
from calcu

-- 37 EnvironmentSatisfaction, JobSatisfaction, aur WorkLifeBalance teeno ka combined
--"satisfaction score" (average of the three) banao aur uske hisaab se attrition rate ke 4 buckets 
--banao.
SELECT 
    CASE
        WHEN (EnvironmentSatisfaction + JobSatisfaction + WorkLifeBalance) / 3.0 <= 1 THEN 'Low'
        WHEN (EnvironmentSatisfaction + JobSatisfaction + WorkLifeBalance) / 3.0 <= 2 THEN 'Medium-Low'
        WHEN (EnvironmentSatisfaction + JobSatisfaction + WorkLifeBalance) / 3.0 <= 3 THEN 'Medium-High'
        ELSE 'High'
    END AS satisfaction_bucket,

    COUNT(*) AS No_of_emp,

    SUM(CASE 
        WHEN Attrition = 'Yes' THEN 1 
        ELSE 0 
    END) AS attrition_count,

    SUM(CASE 
        WHEN Attrition = 'Yes' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*) AS attrition_rate

FROM HR_DATA

GROUP BY
    CASE
        WHEN (EnvironmentSatisfaction + JobSatisfaction + WorkLifeBalance) / 3.0 <= 1 THEN 'Low'
        WHEN (EnvironmentSatisfaction + JobSatisfaction + WorkLifeBalance) / 3.0 <= 2 THEN 'Medium-Low'
        WHEN (EnvironmentSatisfaction + JobSatisfaction + WorkLifeBalance) / 3.0 <= 3 THEN 'Medium-High'
        ELSE 'High'
    END

ORDER BY attrition_rate DESC;



select * from hr_data