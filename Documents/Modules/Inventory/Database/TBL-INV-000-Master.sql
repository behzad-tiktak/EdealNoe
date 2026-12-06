-- =============================================
-- Script: TBL-INV-000-Master.sql
-- Module: INV (Inventory)
-- Description: Master script to create INV schema and execute all table scripts
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'INV')
BEGIN
    EXEC('CREATE SCHEMA [INV] AUTHORIZATION [dbo]');
    PRINT 'Schema [INV] created.';
END
ELSE
BEGIN
    PRINT 'Schema [INV] already exists.';
END

-- :r .\TBL-INV-001-Warehouse.sql
-- :r .\TBL-INV-002-InventoryItem.sql
-- :r .\TBL-INV-003-InventoryTransaction.sql

PRINT 'INV module database setup completed.';
GO