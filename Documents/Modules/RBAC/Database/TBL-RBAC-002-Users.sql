-- =============================================
-- Script: TBL-RBAC-002-Users.sql
-- Module: RBAC (Platform)
-- Description: Create table Users for platform-level user management
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-04
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[RBAC].[Users]') AND type in (N'U'))
BEGIN
    CREATE TABLE [RBAC].[Users] (
        [Id]          INT            IDENTITY(1,1) NOT NULL,
        [Username]    NVARCHAR(50)   NOT NULL,
        [PasswordHash] NVARCHAR(256) NOT NULL,
        [FullName]    NVARCHAR(100)  NOT NULL,
        [Email]       NVARCHAR(100)  NULL,
        [IsActive]    BIT           NOT NULL DEFAULT 1,
        [CreatedAt]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]   DATETIME       NULL,

        CONSTRAINT [PK_RBAC_Users] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_RBAC_Users_Username] UNIQUE NONCLUSTERED ([Username])
    );
END

PRINT 'Table [RBAC].[Users] created successfully.';
GO