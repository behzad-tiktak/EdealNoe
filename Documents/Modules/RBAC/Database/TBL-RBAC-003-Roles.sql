-- =============================================
-- Script: TBL-RBAC-003-Roles.sql
-- Module: RBAC (Platform)
-- Description: Create table Roles for role-based access control
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[RBAC].[Roles]') AND type in (N'U'))
BEGIN
    CREATE TABLE [RBAC].[Roles] (
        [Id]            INT            IDENTITY(1,1) NOT NULL,
        [Name]          NVARCHAR(50)   NOT NULL,
        [Description]   NVARCHAR(500)  NULL,
        [IsActive]      BIT            NOT NULL DEFAULT 1,
        [CreatedAt]     DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]     DATETIME       NULL,

        CONSTRAINT [PK_RBAC_Roles] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_RBAC_Roles_Name] UNIQUE NONCLUSTERED ([Name])
    );
END

PRINT 'Table [RBAC].[Roles] created successfully.';
GO