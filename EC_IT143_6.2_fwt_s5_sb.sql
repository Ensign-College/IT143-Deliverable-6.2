
-- Step 5: Test the Last Modified By trigger

USE EC_IT143_DA;
GO

DECLARE @TestCustomerID INT;

SELECT TOP 1 @TestCustomerID = CustomerID
FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;

UPDATE dbo.t_w3_schools_customers
SET City = City
WHERE CustomerID = @TestCustomerID;

SELECT
    CustomerID,
    ContactName,
    City,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = @TestCustomerID;
GO
