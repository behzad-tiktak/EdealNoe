-- =============================================
-- Script: TBL-ZNC-002-ZincMovementLog.sql
-- Module: ZNC (Zinc Lifecycle)
-- Description: Create table ZincMovementLog for tracking zinc/mold movement history
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-04
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[ZNC].[ZincMovementLog]') AND type in (N'U'))
BEGIN
    CREATE TABLE [ZNC].[ZincMovementLog] (
        [Id]                INT            IDENTITY(1,1) NOT NULL,
        [ZincId]            INT            NOT NULL,
        [FromStatus]        NVARCHAR(20)   NOT NULL,
        [ToStatus]          NVARCHAR(20)   NOT NULL,
        [FromLocation]      NVARCHAR(100)  NULL,
        [ToLocation]        NVARCHAR(100)  NULL,
        [RelatedOrderId]    INT            NULL,
        [ChangedByUserId]   INT            NOT NULL,
        [ChangedAt]         DATETIME       NOT NULL DEFAULT GETDATE(),
        [Notes]             NVARCHAR(MAX)  NULL,

        CONSTRAINT [PK_ZNC_ZincMovementLog] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_ZNC_ZincMovementLog_Zinc] FOREIGN KEY ([ZincId])
            REFERENCES [ZNC].[ZincAsset] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [FK_ZNC_ZincMovementLog_Order] FOREIGN KEY ([RelatedOrderId])
            REFERENCES [ORD].[Order] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [FK_ZNC_ZincMovementLog_User] FOREIGN KEY ([ChangedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_ZNC_ZincMovementLog_FromStatus] CHECK ([FromStatus] IN ('New', 'Archived', 'InProduction', 'Used', 'Damaged', 'Scrap')),
        CONSTRAINT [CHK_ZNC_ZincMovementLog_ToStatus] CHECK ([ToStatus] IN ('New', 'Archived', 'InProduction', 'Used', 'Damaged', 'Scrap'))
    );
END

-- Indexes for performance
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ZNC].[ZincMovementLog]') AND name = N'IX_ZNC_ZincMovementLog_ZincId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ZNC_ZincMovementLog_ZincId] ON [ZNC].[ZincMovementLog] ([ZincId], [ChangedAt]);
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ZNC].[ZincMovementLog]') AND name = N'IX_ZNC_ZincMovementLog_OrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ZNC_ZincMovementLog_OrderId] ON [ZNC].[ZincMovementLog] ([RelatedOrderId]);
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ZNC].[ZincMovementLog]') AND name = N'IX_ZNC_ZincMovementLog_UserId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ZNC_ZincMovementLog_UserId] ON [ZNC].[ZincMovementLog] ([ChangedByUserId]);
END

PRINT 'Table [ZNC].[ZincMovementLog] created successfully.';
GO