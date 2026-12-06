-- =============================================
-- Script: TBL-DLV-000-Master.sql
-- Module: DLV (Delivery)
-- Description: Master script to create DLV schema and execute all table scripts
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'DLV')
BEGIN
    EXEC('CREATE SCHEMA [DLV] AUTHORIZATION [dbo]');
    PRINT 'Schema [DLV] created.';
END
ELSE
BEGIN
    PRINT 'Schema [DLV] already exists.';
END

:r .\TBL-DLV-001-DeliveryOrder.sql
:r .\TBL-DLV-002-DeliveryLog.sql
:r .\TBL-DLV-003-CustomerCredit.sql
:r .\TBL-DLV-004-ExitPermission.sql
:r .\TBL-DLV-005-ExitGateLog.sql

PRINT 'DLV module database setup completed.';
GO
