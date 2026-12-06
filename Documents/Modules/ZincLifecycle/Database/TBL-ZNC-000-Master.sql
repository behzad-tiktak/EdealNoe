-- =============================================
-- Script: TBL-ZNC-000-Master.sql
-- Module: ZNC (Zinc Lifecycle)
-- Description: Master script to create ZNC schema and execute all table scripts
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-04
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

-- Create ZNC schema if not exists
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = N'ZNC')
BEGIN
    EXEC('CREATE SCHEMA [ZNC] AUTHORIZATION [dbo]');
    PRINT 'Schema [ZNC] created.';
END
ELSE
BEGIN
    PRINT 'Schema [ZNC] already exists.';
END

-- Execute table creation scripts
-- :r .\TBL-ZNC-001-ZincAsset.sql
-- :r .\TBL-ZNC-002-ZincMovementLog.sql

PRINT 'ZNC module database setup completed.';
GO