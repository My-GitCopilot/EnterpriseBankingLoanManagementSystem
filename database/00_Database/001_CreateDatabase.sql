/******************************************************************************
Project      : Enterprise Banking Loan Management System
Module       : Database
Script No.   : 001
Script Name  : CreateDatabase.sql
Author       : Ranjeet Batham
Description  : Creates the EnterpriseBankingDB database.
******************************************************************************/

IF DB_ID('EnterpriseBankingDB') IS NULL
BEGIN
    CREATE DATABASE EnterpriseBankingDB;
END;
GO
