-- =============================================
-- Script: TBL-DLV-004-ExitPermission.sql
-- Module: DLV (Delivery)
-- Description: Create table ExitPermission
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[DLV].[ExitPermission]') AND type in (N'U'))
BEGIN
    CREATE TABLE [DLV].[ExitPermission] (
        [Id]              INT            IDENTITY(1,1) NOT NULL,
        [PermissionNumber] VARCHAR(50)   NOT NULL,
        [DeliveryOrderId] INT            NOT NULL,
        [ExitType]        VARCHAR(20)    NOT NULL,
        [ItemDescription] NVARCHAR(200)  NOT NULL,
        [Quantity]        INT            NOT NULL,
        [IssuedAt]        DATETIME       NOT NULL DEFAULT GETDATE(),
        [IssuedByUserId]  INT            NOT NULL,
        [ValidUntil]      DATETIME       NOT NULL,
        [IsUsed]          BIT            NOT NULL DEFAULT 0,
        [UsedAt]          DATETIME       NULL,
        [GateKeeperId]    INT            NULL,
        [CreatedAt]       DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_DLV_ExitPermission] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_DLV_ExitPermission_DeliveryOrder] FOREIGN KEY ([DeliveryOrderId])
            REFERENCES [DLV].[DeliveryOrder] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_DLV_ExitPermission_IssuedBy] FOREIGN KEY ([IssuedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [FK_DLV_ExitPermission_GateKeeper] FOREIGN KEY ([GateKeeperId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [CHK_DLV_ExitPermission_ExitType] CHECK ([ExitType] IN ('Product', 'Zinc', 'Mold', 'Waste', 'Other')),
        CONSTRAINT [UQ_DLV_ExitPermission_PermissionNumber] UNIQUE ([PermissionNumber])
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[DLV].[ExitPermission]') AND name = N'IX_DLV_ExitPermission_DeliveryOrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_DLV_ExitPermission_DeliveryOrderId] ON [DLV].[ExitPermission] ([DeliveryOrderId]);
END

PRINT 'Table [DLV].[ExitPermission] created successfully.';
GO
