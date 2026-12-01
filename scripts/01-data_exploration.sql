/*
===============================
Database Exploration
===============================
purpose:
  - To explore the structure of the database, inculding
  the list of tables and their schemas.
  - To check the columns and the metadata for specific tables.
*/
-- Explore all objects in the database
SELECT
   TABLE_CATALOG,
   TABLE_SCHEMA,
   TABLE_NAME,
   TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES;

-- Explore all columns in the database
SELECT
   COLUMN_NAME,
   DATA_TYPE,
   IS_NULLABLE,
   CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME ='CustomerOrders';
