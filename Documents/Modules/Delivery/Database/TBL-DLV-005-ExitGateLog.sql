-- =============================================
-- Script: TBL-DLV-005-ExitGateLog.sql
-- Module: DLV (Delivery)
-- Description: Create table ExitGateLog
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[DLV].[ExitGateLog]') AND type in (N'U'))
BEGIN
    CREATE TABLE [DLV].[ExitGateLog] (
        [Id]             INT            IDENTITY(1,1) NOT NULL,
        [ExitPermissionId] INT           NOT NULL,
        [GateKeeperId]   INT            NOT NULL,
        [ExitDateTime]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [VehiclePlate]   VARCHAR(20)    NOT NULL,
        [DriverName]     NVARCHAR(100)  NOT NULL,
        [DriverNationalId] VARCHAR(20) NOT NULL,
        [Notes]          NVARCHAR(MAX)  NULL,
        [CreatedAt]      DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_DLV_ExitGateLog] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_DLV_ExitGateLog_ExitPermission] FOREIGN KEY ([ExitPermissionId])
            REFERENCES [DLV].[ExitPermission] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_DLV_ExitGateLog_GateKeeper] FOREIGN KEY ([GateKeeperId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[DLV].[ExitGateLog]') AND name = N'IX_DLV_ExitGateLog_ExitPermissionId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_DLV_ExitGateLog_ExitPermissionId] ON [DLV].[ExitGateLog] ([ExitPermissionId]);
END

PRINT 'Table [DLV].[ExitGateLog] created successfully.';
GO
