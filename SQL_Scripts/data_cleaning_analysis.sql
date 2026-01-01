USE RFM_Project;
GO

DROP VIEW IF EXISTS	v_RFM_Data;
GO

CREATE VIEW v_RFM_Data AS
SELECT
	CustomerID,
    InvoiceNo,
    InvoiceDate,
    UnitPrice,
    Quantity,
    (UnitPrice * Quantity) as TotalPrice
FROM OnlineRetail
WHERE
	UnitPrice>0
	AND Quantity>0
	AND CustomerID IS NOT NULL;
GO

SELECT TOP 5 * FROM v_RFM_Data;
