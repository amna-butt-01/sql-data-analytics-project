/*
==============================================
Create Database and Schema
==============================================
Script purpose:
  This script create a new database named 'OnlineRetailAnalytics' after checking if it already exists.
  If the database exists, it is dropped and recreated. additionally, the script create a schema called dbo
Warning:
  Running this script will drop the entire 'OnlineRetailAnalytics' database if it exists.
  All the data in the database will be permanently delected, so take the backup first before running it.
Note:
The BULK INSERT path point to 'C:\Users\Cv\Downloads\online_retail_II.csv~\'.
Change them to the folder where you saved the CSV files.
*/
USE master;
GO

-- drop the database 'OnlineRetailAnalytics'
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'OnlineRetailAnalytics') 
BEGIN
  ALTER DATABASE OnlineRetailAnalytics
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE OnlineRetailAnalytics;
END;
GO

-- create the 'OnlineRetailAnalytics' datebase
CREATE DATABASE OnlineRetailAnalytics;
GO

USE OnlineRetailAnalytics;
GO

-- create schema
CREATE SCHEMA dbo;
GO 

IF OBJECT_ID('dbo.CustomerOrders', 'U') IS NOT NULL
  DROP TABLE dbo.CustomerOrders
CREATE TABLE dbo.CustomerOrders(
	Invoice varchar(50),
	StockCode varchar(50),
	Description nvarchar(max),
	Quantity int,
	InvoiceDate varchar(50),
	Price decimal(18,2),
	Customer varchar(50),
	Country nvarchar(100)
);
Go

PRINT '>> Truncating Table : dbo.CustomerOrders';
TRUNCATE TABLE dbo.CustomerOrders;
PRINT '>> Inserting Into Table : dbo.CustomerOrders';
BULK INSERT dbo.CustomerOrders
FROM 'C:\Users\Cv\Downloads\online_retail_II.csv~\online_retail_II.csv'
WITH (
    FORMAT = 'CSV', 
	  FIRSTROW = 2,
	  FIELDTERMINATOR = ',',
	  ROWTERMINATOR = '0x0a',
	  TABLOCK
);
GO
