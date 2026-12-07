
-- ============================================
-- HR EMPLOYEE ATTRITION ANALYSIS
-- Database: hr_analytics
-- Table: hr_employee_attrition
-- ============================================

USE hr_analytics;


-- QUERY 1: Overall Employee Attrition

SELECT
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    COUNT(*) - SUM(AttritionFlag) AS EmployeesStayed,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition;


-- QUERY 2: Attrition by Department

SELECT
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY Department
ORDER BY AttritionRate DESC;


-- QUERY 3: Attrition by Job Role

SELECT
    JobRole,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY JobRole
ORDER BY AttritionRate DESC;


-- QUERY 4: Overtime vs Attrition

SELECT
    OverTime,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY OverTime;


-- QUERY 5: Attrition by Age Group

SELECT
    AgeGroup,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY AgeGroup
ORDER BY AttritionRate DESC;


-- QUERY 6: Attrition by Tenure Group

SELECT
    TenureGroup,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY TenureGroup
ORDER BY AttritionRate DESC;


-- QUERY 7: Attrition by Work-Life Balance

SELECT
    WorkLifeBalance,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;

--Query 8: Attrition by Monthly Income Group

SELECT
    IncomeGroup,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY IncomeGroup
ORDER BY AttritionRate DESC;


--Query 9: Attrition by Marital Status

SELECT
    MaritalStatus,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY MaritalStatus
ORDER BY AttritionRate DESC;


--Query 10: Attrition by Job Satisfaction

SELECT
    JobSatisfaction,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


--Query 11: Average Monthly Income – Employees Who Left vs Stayed

SELECT
    Attrition,
    COUNT(*) AS TotalEmployees,
    ROUND(AVG(MonthlyIncome), 2) AS AverageMonthlyIncome
FROM hr_employee_attrition
GROUP BY Attrition;


--Query 12: Attrition by Distance from Home

SELECT
    CASE
        WHEN DistanceFromHome <= 5 THEN 'Near (0-5)'
        WHEN DistanceFromHome <= 10 THEN 'Medium (6-10)'
        ELSE 'Far (11+)'
    END AS DistanceGroup,
    COUNT(*) AS TotalEmployees,
    SUM(AttritionFlag) AS EmployeesLeft,
    ROUND(AVG(AttritionFlag) * 100, 2) AS AttritionRate
FROM hr_employee_attrition
GROUP BY DistanceGroup
ORDER BY AttritionRate DESC;