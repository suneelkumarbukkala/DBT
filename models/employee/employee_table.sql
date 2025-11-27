{{ config(
    materialized='table',
    schema = 'RAW_HR'
) }}

SELECT
    7369 AS Employee_ID,
    'SMITH' AS Employee_Name,
    'CLERK' AS Job,
    7902 AS Manager_ID,
    ('17-12-2019') AS Hire_Date,
    8000 AS Salary,
    NULL AS Commission,
    20 AS department
 