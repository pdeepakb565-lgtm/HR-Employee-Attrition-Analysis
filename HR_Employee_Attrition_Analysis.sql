
USE HR_Analytics;
GO

-- Check total employee records
SELECT COUNT(*) AS Total_Employees
FROM dbo.HR_Employee;

-- View first 10 employee records
SELECT TOP 10 *
FROM dbo.HR_Employee;


-- 1. Overall Employee Attrition Analysis

SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 1 THEN 1 ELSE 0 END)
        AS Employees_Left,
    SUM(CASE WHEN Attrition = 0 THEN 1 ELSE 0 END)
        AS Active_Employees,
    CAST(
        SUM(CASE WHEN Attrition = 1 THEN 1.0 ELSE 0 END)
        * 100 / COUNT(*) AS DECIMAL(10,2)
    ) AS Attrition_Rate
FROM dbo.HR_Employee;


-- 2. Department-wise Attrition
SELECT Department,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY Department
ORDER BY Employees_Left DESC;


-- 3. Gender-wise Attrition
SELECT Gender,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY Gender;


-- 4. Overtime-wise Attrition
SELECT OverTime,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY OverTime;


-- 5. Education Field-wise Attrition
SELECT EducationField,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY EducationField
ORDER BY Employees_Left DESC;


-- 6. Job Role-wise Attrition
SELECT JobRole,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY JobRole
ORDER BY Employees_Left DESC;


-- 7. Age-wise Attrition
SELECT Age,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY Age
ORDER BY Age;


-- 8. Monthly Income-wise Attrition
SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Below 3000'
        WHEN MonthlyIncome < 6000 THEN '3000-5999'
        WHEN MonthlyIncome < 10000 THEN '6000-9999'
        ELSE '10000 and Above'
    END AS Income_Group,
    COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Below 3000'
        WHEN MonthlyIncome < 6000 THEN '3000-5999'
        WHEN MonthlyIncome < 10000 THEN '6000-9999'
        ELSE '10000 and Above'
    END
ORDER BY Employees_Left DESC;


-- 9. Job Satisfaction-wise Attrition
SELECT JobSatisfaction,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- 10. Years at Company-wise Attrition
SELECT YearsAtCompany,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;


-- 11. Work-Life Balance-wise Attrition
SELECT WorkLifeBalance,
       COUNT(*) AS Employees_Left
FROM dbo.HR_Employee
WHERE Attrition = 1
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;
