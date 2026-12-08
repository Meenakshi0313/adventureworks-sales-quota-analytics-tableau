USE AdventureWorksDW2025;
GO

-- Check 1: Inspect exact column names, data types, and nullability for Sales Quota star-schema tables
SELECT 
    s.name AS schema_name,
    t.name AS table_name,
    c.column_id,
    c.name AS column_name,
    ty.name AS data_type,
    c.is_nullable
FROM sys.tables t
INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
INNER JOIN sys.columns c ON t.object_id = c.object_id
INNER JOIN sys.types ty ON c.user_type_id = ty.user_type_id
WHERE s.name = 'dbo'
  AND t.name IN (
      'FactSalesQuota',
      'DimEmployee',
      'DimSalesTerritory',
      'DimDate'
  )
ORDER BY t.name, c.column_id;
GO

-- Check 2: Preview sample rows from FactSalesQuota to verify structure and values
SELECT TOP 10 *
FROM dbo.FactSalesQuota;
GO

-- Check 3: Audit row counts, active quota reps, date range, and null/negative quota values
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT EmployeeKey) AS distinct_employees,
    COUNT(DISTINCT DateKey) AS distinct_dates,
    MIN(DateKey) AS min_date_key,
    MAX(DateKey) AS max_date_key,
    SUM(CASE WHEN SalesAmountQuota IS NULL THEN 1 ELSE 0 END) AS null_quota_rows,
    SUM(CASE WHEN SalesAmountQuota < 0 THEN 1 ELSE 0 END) AS negative_quota_rows,
    MIN(SalesAmountQuota) AS min_quota,
    MAX(SalesAmountQuota) AS max_quota
FROM dbo.FactSalesQuota;
GO

-- Check 4: Check for orphan foreign keys in FactSalesQuota with no matching employee or date record
SELECT
    (SELECT COUNT(*)
     FROM dbo.FactSalesQuota f
     LEFT JOIN dbo.DimEmployee d ON f.EmployeeKey = d.EmployeeKey
     WHERE d.EmployeeKey IS NULL) AS orphan_quota_employees,
    (SELECT COUNT(*)
     FROM dbo.FactSalesQuota f
     LEFT JOIN dbo.DimDate d ON f.DateKey = d.DateKey
     WHERE d.DateKey IS NULL) AS orphan_quota_dates;
GO
