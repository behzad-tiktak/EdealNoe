-- =============================================
-- Script: TBL-PRD-000-Master.sql
-- Module: PRD (Production)
-- Description: Master script to create PRD schema and execute all table scripts
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'PRD')
BEGIN
    EXEC('CREATE SCHEMA [PRD] AUTHORIZATION [dbo]');
    PRINT 'Schema [PRD] created.';
END
ELSE
BEGIN
    PRINT 'Schema [PRD] already exists.';
END

:r .\TBL-PRD-001-ProductionOrder.sql
:r .\TBL-PRD-002-ProductionStep.sql
:r .\TBL-PRD-003-ProductionReport.sql
:r .\TBL-PRD-004-WorkStation.sql

PRINT 'PRD module database setup completed.';
GO