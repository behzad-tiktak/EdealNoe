-- =============================================
-- Script: TBL-RBAC-005-UserRoles.sql
-- Module: RBAC (Platform)
-- Description: Create table UserRoles for many-to-many user-role mapping
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[RBAC].[UserRoles]') AND type in (N'U'))
BEGIN
    CREATE TABLE [RBAC].[UserRoles] (
        [Id]                INT      IDENTITY(1,1) NOT NULL,
        [UserId]            INT      NOT NULL,
        [RoleId]            INT      NOT NULL,
        [IsActive]          BIT      NOT NULL DEFAULT 1,
        [AssignedAt]        DATETIME NOT NULL DEFAULT GETDATE(),
        [AssignedByUserId]  INT      NULL,

        CONSTRAINT [PK_RBAC_UserRoles] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_RBAC_UserRoles_UserIdRoleId] UNIQUE NONCLUSTERED ([UserId], [RoleId]),
        CONSTRAINT [FK_RBAC_UserRoles_User] FOREIGN KEY ([UserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_RBAC_UserRoles_Role] FOREIGN KEY ([RoleId])
            REFERENCES [RBAC].[Roles] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_RBAC_UserRoles_AssignedBy] FOREIGN KEY ([AssignedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE SET NULL
    );
END

PRINT 'Table [RBAC].[UserRoles] created successfully.';
GO