-- CREATE STORED PROCEDURES

USE DWH;
GO

CREATE OR ALTER PROCEDURE dbo.DailyTransaction
	(
		@start_date date,
		@end_date date
	)
	AS
	BEGIN
	SELECT 
		FORMAT(TransactionDate, 'yyyy-MM-dd') AS Date,
		COUNT(TransactionID) AS TotalTransaction,
		SUM(Amount) AS TotalAmount
	FROM dbo.FactTransaction
	WHERE FORMAT(TransactionDate, 'yyyy-MM-dd') BETWEEN @start_date AND @end_date
	GROUP BY FORMAT(TransactionDate, 'yyyy-MM-dd');
END;
GO

EXEC dbo.DailyTransaction @start_date='2024-01-18', @end_date='2024-01-20';
GO

CREATE OR ALTER PROCEDURE dbo.BalancePerCustomer
	(
		@name varchar(100)
	)
	AS
	BEGIN
	SELECT 
		c.CustomerName,
		a.AccountType,
		a.AccountBalance AS Balance,
		a.AccountBalance + 
		SUM(CASE
			WHEN t.TransactionType = 'Deposit' THEN t.Amount
			ELSE -t.Amount
		END) AS CurrentBalance
	FROM 
		dbo.DimCustomer c
		INNER JOIN dbo.DimAccount a ON c.CustomerID=a.CustomerID
		INNER JOIN dbo.FactTransaction t ON a.AccountID = t.AccountID
	WHERE c.CustomerName LIKE @name +'%' AND a.AccountStatus='active'
	GROUP BY c.CustomerName, a.AccountType, a.AccountBalance;
END;

EXEC BalancePerCustomer @name='Shelly'