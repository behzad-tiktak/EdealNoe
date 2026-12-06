-- =============================================
-- Script: TBL-RBAC-001-Customers.sql
-- Module: RBAC (Platform)
-- Description: Create table Customers for platform-level customer management
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-04
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[RBAC].[Customers]') AND type in (N'U'))
BEGIN
    CREATE TABLE [RBAC].[Customers] (
        [Id]          INT            IDENTITY(1,1) NOT NULL,
        [CustomerCode] NVARCHAR(20)  NOT NULL,
        [Name]        NVARCHAR(100)  NOT NULL,
        [ContactName] NVARCHAR(100)  NULL,
        [Phone]       NVARCHAR(20)   NULL,
        [Address]     NVARCHAR(MAX)  NULL,
        [IsActive]    BIT           NOT NULL DEFAULT 1,
        [CreatedAt]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]   DATETIME       NULL,

        CONSTRAINT [PK_RBAC_Customers] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_RBAC_Customers_CustomerCode] UNIQUE NONCLUSTERED ([CustomerCode])
    );
END

PRINT 'Table [RBAC].[Customers] created successfully.';
GO