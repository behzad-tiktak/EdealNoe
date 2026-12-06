-- =============================================
-- Script: TBL-RBAC-004-Permissions.sql
-- Module: RBAC (Platform)
-- Description: Create table Permissions for role-based access control
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[RBAC].[Permissions]') AND type in (N'U'))
BEGIN
    CREATE TABLE [RBAC].[Permissions] (
        [Id]            INT            IDENTITY(1,1) NOT NULL,
        [Category]      NVARCHAR(20)   NOT NULL,
        [Action]        NVARCHAR(20)   NOT NULL,
        [Description]   NVARCHAR(500)  NULL,
        [IsActive]      BIT            NOT NULL DEFAULT 1,
        [CreatedAt]     DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_RBAC_Permissions] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_RBAC_Permissions_CategoryAction] UNIQUE NONCLUSTERED ([Category], [Action])
    );
END

PRINT 'Table [RBAC].[Permissions] created successfully.';
GO