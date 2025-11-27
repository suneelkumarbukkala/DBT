{{ config(
    materialized='table',
     schema = 'RAW_HR'              
) }}

with Employee as (
     select * from (values
           (7499,'ALLEN','SALES',7698,'20-02-2021',1600,500,30),
           (7521,'WARD','SALES',7698,'22-02-2020',1250,800,30),
           (7566,'JONES','MANAGER',7839,'02-04-2020',2975,0,20),
           (7654,'MARTIN','SALES',7698,'28-09-2021',1250,1400,30),
           (7698,'BLACK','MANAGER',7839,'01-05-2020',2850,0,30),
           (7782,'CLARK','MANAGER',7839,'09-06-2021',2450,0,10),
           (7788,'SCOTT','ANALYST',7566,'19-04-2020',3000,0,20),
           (7839,'KING','PRESIDENT',7782,'17-11-2020',5000,0,10),
           (7844,'TURNER','SALES',7698,'08-09-2021',1500,0,30),
           (7876,'ADAAMS','CLERK',7788,'23-05-2021',1100,0,20),
           (7900,'JAMES','CLERK',7698,'03-12-2020',950,0,20),
           (7902,'FORD','ANALYST',7566,'03-12-2021',3000,0,20),
           (7934,'MILLER','CLERK',7782,'23-01-2021',1300,0,10)
         as t(Employee_ID,Employee_Name,Job,Manager_ID,Hire_Date,Salary,Commission,department)
  )
)
select * from Employee

{% if is_incremental() %}
where Employee_ID not in (select Employee_ID from {{ this }})
{% endif %}