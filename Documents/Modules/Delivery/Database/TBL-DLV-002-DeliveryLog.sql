-- =============================================
-- Script: TBL-DLV-002-DeliveryLog.sql
-- Module: DLV (Delivery)
-- Description: Create table DeliveryLog
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[DLV].[DeliveryLog]') AND type in (N'U'))
BEGIN
    CREATE TABLE [DLV].[DeliveryLog] (
        [Id]                INT            IDENTITY(1,1) NOT NULL,
        [DeliveryOrderId]   INT            NOT NULL,
        [FromStatus]        VARCHAR(20)    NOT NULL,
        [ToStatus]          VARCHAR(20)    NOT NULL,
        [ChangedByUserId]   INT            NOT NULL,
        [ChangedAt]         DATETIME       NOT NULL DEFAULT GETDATE(),
        [Reason]            NVARCHAR(MAX)  NULL,
        [CreatedAt]         DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_DLV_DeliveryLog] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_DLV_DeliveryLog_DeliveryOrder] FOREIGN KEY ([DeliveryOrderId])
            REFERENCES [DLV].[DeliveryOrder] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_DLV_DeliveryLog_ChangedBy] FOREIGN KEY ([ChangedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[DLV].[DeliveryLog]') AND name = N'IX_DLV_DeliveryLog_DeliveryOrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_DLV_DeliveryLog_DeliveryOrderId] ON [DLV].[DeliveryLog] ([DeliveryOrderId]);
END

PRINT 'Table [DLV].[DeliveryLog] created successfully.';
GO
