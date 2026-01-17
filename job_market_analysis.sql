
USE project_job_market_analysis;
SELECT * FROM Market;


##task1-States with Most Number of Jobs. 
SELECT Job_Location,COUNT(*) AS Job_Count
FROM Market
GROUP BY Job_Location
ORDER BY Job_Location, Job_Count DESC;
SELECT * FROM Market;




##task2-Average Minimal and Maximal Salaries in Different States 
SELECT Location,
       ROUND(AVG(Lower_salary),2) AS avg_Lower_Salary,
       ROUND(AVG(Upper_salary),2) AS avg_Upper_Salary,
       COUNT(*) AS job_count
FROM Market
GROUP BY Location
ORDER BY avg_Lower_Salary DESC;



##task3-Average Salary in Different States. 
SELECT  
    TRIM(SUBSTRING_INDEX(Location, ',', -1)) AS Location,  
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K
FROM Market
WHERE Avg_SalaryK > 0
GROUP BY Location
ORDER BY Average_Salary_K DESC;


##task4-Top 5 Industries with Maximum Number of Data Science Related Job Postings
SELECT 
    Industry,
    COUNT(*) AS Job_Count
FROM Market
WHERE LOWER(Job_title_sim) LIKE '%data%'
GROUP BY Industry
ORDER BY Job_Count DESC
LIMIT 5;



##task5-Companies with Maximum Number of Job Openings.
 select Company_Name,
	COUNT(*) AS job_opening
from Market
GROUP BY Company_Name
order by Job_opening DESC;



##task6-Job Titles with Most Number of Jobs.
select Job_Title,
	count(*) as job_count
from Market
group by Job_Title
order by job_count desc;



##task7-Salary of Job Titles with Most Number of Jobs.
select Job_Title,Avg_SalaryK,
	count(*) as No_of_jobs
from Market
group by Avg_SalaryK,Job_Title
order by No_of_jobs desc;


##task8-Skills Required by Companies for Each Job Title.
SELECT 
    Company_Name ,Job_Title,
    SUM(python) AS Python_Required,
    SUM(excel) AS Excel_Required,
    SUM(sql_) AS SQL_Required,
    SUM(aws) AS AWS_Required,
    SUM(spark) AS Spark_Required
FROM Market
GROUP BY Company_Name, Job_Title
ORDER BY  Job_Title;



##task9-Relation between Average Salary and Education
SELECT 
    Degree,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary_K,
    COUNT(*) AS Job_Count
FROM Market
WHERE Avg_SalaryK > 0
GROUP BY Degree
ORDER BY Average_Salary_K DESC;








