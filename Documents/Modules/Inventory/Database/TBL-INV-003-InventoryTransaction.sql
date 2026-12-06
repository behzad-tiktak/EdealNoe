-- =============================================
-- Script: TBL-INV-003-InventoryTransaction.sql
-- Module: INV (Inventory)
-- Description: Create table InventoryTransaction
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[INV].[InventoryTransaction]') AND type in (N'U'))
BEGIN
    CREATE TABLE [INV].[InventoryTransaction] (
        [Id]               INT            IDENTITY(1,1) NOT NULL,
        [InventoryItemId]  INT            NOT NULL,
        [TransactionType]  VARCHAR(20)    NOT NULL,
        [Quantity]         DECIMAL(18,3)  NOT NULL,
        [FromWarehouseId]  INT            NULL,
        [ToWarehouseId]    INT            NULL,
        [RelatedOrderId]   INT            NULL,
        [ReferenceNumber]  NVARCHAR(100)  NULL,
        [ChangedByUserId]  INT            NOT NULL,
        [ChangedAt]        DATETIME       NOT NULL DEFAULT GETDATE(),
        [Notes]            NVARCHAR(MAX)  NULL,

        CONSTRAINT [PK_INV_InventoryTransaction] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_INV_InventoryTransaction_Item] FOREIGN KEY ([InventoryItemId])
            REFERENCES [INV].[InventoryItem] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [FK_INV_InventoryTransaction_FromWarehouse] FOREIGN KEY ([FromWarehouseId])
            REFERENCES [INV].[Warehouse] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [FK_INV_InventoryTransaction_ToWarehouse] FOREIGN KEY ([ToWarehouseId])
            REFERENCES [INV].[Warehouse] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [FK_INV_InventoryTransaction_Order] FOREIGN KEY ([RelatedOrderId])
            REFERENCES [ORD].[Order] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [FK_INV_InventoryTransaction_User] FOREIGN KEY ([ChangedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_INV_InventoryTransaction_Type] CHECK ([TransactionType] IN ('In', 'Out', 'Transfer', 'Adjustment'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[INV].[InventoryTransaction]') AND name = N'IX_INV_InventoryTransaction_ItemTime')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_INV_InventoryTransaction_ItemTime] ON [INV].[InventoryTransaction] ([InventoryItemId], [ChangedAt]);
END

PRINT 'Table [INV].[InventoryTransaction] created successfully.';
GO