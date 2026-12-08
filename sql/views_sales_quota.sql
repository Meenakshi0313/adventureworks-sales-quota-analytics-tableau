USE AdventureWorksDW2025;
GO

-- =====================================================================
-- SALES QUOTA VIEWS (gold_quota)
-- =====================================================================

-- View 1: Expose quota fact records with standardized date and decimal(18,2) quota precision
CREATE OR ALTER VIEW gold_quota.fact_sales_quota AS
SELECT
    SalesQuotaKey,
    EmployeeKey,
    DateKey,
    CAST(Date AS date) AS quota_date,
    CalendarYear,
    CalendarQuarter,
    CAST(SalesAmountQuota AS decimal(18, 2)) AS sales_amount_quota
FROM dbo.FactSalesQuota;
GO

-- View 2: Expose employee dimension attributes and construct a clean full employee_name
CREATE OR ALTER VIEW gold_quota.dim_employees AS
SELECT
    EmployeeKey,
    ParentEmployeeKey,
    SalesTerritoryKey,
    FirstName,
    LastName,
    LTRIM(RTRIM(
        FirstName +
        CASE WHEN MiddleName IS NOT NULL AND LTRIM(RTRIM(MiddleName)) <> '' THEN ' ' + MiddleName ELSE '' END +
        ' ' + LastName
    )) AS employee_name,
    Title,
    DepartmentName,
    SalesPersonFlag,
    CurrentFlag,
    StartDate,
    EndDate,
    Status
FROM dbo.DimEmployee;
GO

-- View 3: Expose sales territory attributes with snake_case region, country, and group names
CREATE OR ALTER VIEW gold_quota.dim_territories AS
SELECT
    SalesTerritoryKey,
    SalesTerritoryRegion AS territory_region,
    SalesTerritoryCountry AS territory_country,
    SalesTerritoryGroup AS territory_group
FROM dbo.DimSalesTerritory;
GO

-- View 4: Expose calendar and fiscal date attributes for time-series and quarterly pacing analysis
CREATE OR ALTER VIEW gold_quota.dim_date AS
SELECT
    DateKey,
    FullDateAlternateKey AS quota_date,
    CalendarYear,
    CalendarQuarter,
    CalendarSemester,
    FiscalYear,
    FiscalQuarter,
    FiscalSemester,
    MonthNumberOfYear,
    EnglishMonthName AS month_name,
    EnglishDayNameOfWeek AS day_name,
    DayNumberOfWeek,
    DayNumberOfMonth,
    DayNumberOfYear,
    WeekNumberOfYear
FROM dbo.DimDate;
GO
