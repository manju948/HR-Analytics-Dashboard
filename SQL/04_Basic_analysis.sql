USE HR_Analytics;
GO

DROP TABLE IF EXISTS Employees;
GO

SELECT COUNT(*) AS TotalEmployees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition];

SELECT TOP 10 *
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition];

SELECT COUNT(*) AS TotalEmployees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition];

SELECT Department,
COUNT(*) AS TotalEmployees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY Department
ORDER BY TotalEmployees DESC;

SELECT Gender,
COUNT(*) AS TotalEmployees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY Gender;


SELECT Attrition,
COUNT(*) AS Employees
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY Attrition;

SELECT Department,
AVG(MonthlyIncome) AS AvgSalary
FROM [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
GROUP BY Department
ORDER BY AvgSalary DESC;