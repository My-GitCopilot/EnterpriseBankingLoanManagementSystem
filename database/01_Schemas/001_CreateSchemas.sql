/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Database
Script Name  : 001_CreateSchemas.sql
Description  : Creates all database schemas.
Author       : Ranjeet Batham
******************************************************************************/


-- Platform
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Platform')
BEGIN
    EXEC ('CREATE SCHEMA Platform');
END;
GO

-- Security
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Security')
BEGIN
    EXEC ('CREATE SCHEMA Security');
END;
GO

-- Organization
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Organization')
BEGIN
    EXEC ('CREATE SCHEMA Organization');
END;
GO

-- Master
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Master')
BEGIN
    EXEC ('CREATE SCHEMA Master');
END;
GO

-- Common
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Common')
BEGIN
    EXEC ('CREATE SCHEMA Common');
END;
GO

-- Customer
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Customer')
BEGIN
    EXEC ('CREATE SCHEMA Customer');
END;
GO

-- Loan
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Loan')
BEGIN
    EXEC ('CREATE SCHEMA Loan');
END;
GO

-- Payment
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Payment')
BEGIN
    EXEC ('CREATE SCHEMA Payment');
END;
GO

-- Audit
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Audit')
BEGIN
    EXEC ('CREATE SCHEMA Audit');
END;
GO
