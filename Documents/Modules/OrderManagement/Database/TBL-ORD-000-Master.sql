-- =============================================
-- Script: TBL-ORD-000-Master.sql
-- Module: ORD (Order Management)
-- Description: Master script to create ORD schema and execute all table scripts
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'ORD')
BEGIN
    EXEC('CREATE SCHEMA [ORD] AUTHORIZATION [dbo]');
    PRINT 'Schema [ORD] created.';
END
ELSE
BEGIN
    PRINT 'Schema [ORD] already exists.';
END

-- :r .\TBL-ORD-001-Order.sql
-- :r .\TBL-ORD-002-OrderLine.sql

PRINT 'ORD module database setup completed.';
GO