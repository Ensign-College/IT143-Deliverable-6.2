
-- Step 1: Ask the business question
-- How can we identify the SQL Server user
-- who last modified a customer record?

USE EC_IT143_DA;
GO

SELECT CustomerID, ContactName, City
FROM dbo.t_w3_schools_customers;
GO
