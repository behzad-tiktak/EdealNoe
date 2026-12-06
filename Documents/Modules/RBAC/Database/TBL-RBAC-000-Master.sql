-- =============================================
-- Script: TBL-RBAC-000-Master.sql
-- Module: RBAC (Platform)
-- Description: Master script to create RBAC schema and execute all table scripts
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

-- Create RBAC schema if not exists
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'RBAC')
BEGIN
    EXEC('CREATE SCHEMA [RBAC] AUTHORIZATION [dbo]');
    PRINT 'Schema [RBAC] created.';
END
ELSE
BEGIN
    PRINT 'Schema [RBAC] already exists.';
END

-- Execute table creation scripts
-- :r .\TBL-RBAC-001-Customers.sql
-- :r .\TBL-RBAC-002-Users.sql
-- :r .\TBL-RBAC-003-Roles.sql
-- :r .\TBL-RBAC-004-Permissions.sql
-- :r .\TBL-RBAC-005-UserRoles.sql

PRINT 'RBAC module database setup completed.';
GO