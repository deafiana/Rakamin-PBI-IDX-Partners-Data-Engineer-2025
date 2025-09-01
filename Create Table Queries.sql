

-- MAKE TABLE AND SCHEMA

CREATE TABLE DimCustomer (
	CustomerID INT NOT NULL, 
	CustomerName VARCHAR(200) NOT NULL,
	CustomerAddress VARCHAR(200) NOT NULL, 
	CustomerCity VARCHAR(50) NOT NULL,
	CustomerState VARCHAR(50) NOT NULL,
	CustomerAge INT,
	CustomerGender VARCHAR(7) NOT NULL,
	CustomerEmail VARCHAR(200) NOT NULL,
	PRIMARY KEY (CustomerID)
);

CREATE TABLE DimAccount (
	AccountID INT NOT NULL,
	AccountType VARCHAR(200) NOT NULL,
	AccountBalance DECIMAL(10,2) NOT NULL,
	DateOpened DATE NOT NULL,
	AccountStatus VARCHAR(50) NOT NULL,
	CustomerID INT NULL, 
	PRIMARY KEY (AccountID),
	CONSTRAINT FK_Customer  FOREIGN KEY (CustomerID)
	REFERENCES DimCustomer(CustomerID)
);


CREATE TABLE DimBranch(
	BranchID INT NOT NULL,
	BranchName VARCHAR(200) NOT NULL,
	BranchAddress VARCHAR(200) NOT NULL,
	BranchState VARCHAR(50) NOT NULL,
	PRIMARY KEY (BranchID),
);

CREATE TABLE FactTransaction(
	TransactionID INT NOT NULL, 
	TransactionDate DATE NOT NULL,
	Amount DECIMAL(10,2),
	TransactionType VARCHAR(50) NOT NULL,
	BranchID INT,
	AccountID INT,
	CONSTRAINT FK_Branch  FOREIGN KEY (BranchID)
	REFERENCES DimBranch(BranchID),
	CONSTRAINT FK_Account  FOREIGN KEY (AccountID)
	REFERENCES DimAccount(AccountID)
);

ALTER TABLE FactTransaction
ALTER COLUMN TransactionDate DATETIME2(0) NOT NULL;