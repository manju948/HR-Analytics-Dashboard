USE HR_Analytics;
GO
-- Department with Highest Attrition
SELECT Department,
       COUNT(*) AS AttritionCount
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
WHERE Attrition = 1
GROUP BY Department
ORDER BY AttritionCount DESC;

-- Average Salary by Job Role
SELECT JobRole,
       AVG(MonthlyIncome) AS AverageSalary
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY JobRole
ORDER BY AverageSalary DESC;

--Top 5 Highest Paid Employees
SELECT TOP 5
EmployeeNumber,
JobRole,
MonthlyIncome
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
ORDER BY MonthlyIncome DESC;

-- Employees by Education Field
SELECT EducationField,
COUNT(*) AS Employees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY EducationField
ORDER BY Employees DESC;

--Overtime vs Attrition
SELECT OverTime,
Attrition,
COUNT(*) AS Employees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY OverTime, Attrition;

--Salary Rank 
SELECT EmployeeNumber,
JobRole,
MonthlyIncome,
RANK() OVER(ORDER BY MonthlyIncome DESC) AS SalaryRank
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition];