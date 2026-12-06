-- =============================================
-- Script: TBL-INV-002-InventoryItem.sql
-- Module: INV (Inventory)
-- Description: Create table InventoryItem
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[INV].[InventoryItem]') AND type in (N'U'))
BEGIN
    CREATE TABLE [INV].[InventoryItem] (
        [Id]          INT            IDENTITY(1,1) NOT NULL,
        [WarehouseId] INT            NOT NULL,
        [MaterialId]  INT            NOT NULL,
        [Quantity]    DECIMAL(18,3)  NOT NULL DEFAULT 0,
        [Unit]        VARCHAR(20)    NOT NULL,
        [BatchNumber] NVARCHAR(50)   NULL,
        [EntryDate]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [ExpiryDate]  DATETIME       NULL,
        [CreatedAt]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]   DATETIME       NULL,

        CONSTRAINT [PK_INV_InventoryItem] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_INV_InventoryItem_Warehouse] FOREIGN KEY ([WarehouseId])
            REFERENCES [INV].[Warehouse] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_INV_InventoryItem_Unit] CHECK ([Unit] IN ('Bundle', 'Sheet', 'Kilogram', 'Piece', 'Barrel'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[INV].[InventoryItem]') AND name = N'IX_INV_InventoryItem_WarehouseMaterial')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_INV_InventoryItem_WarehouseMaterial] ON [INV].[InventoryItem] ([WarehouseId], [MaterialId]);
END

PRINT 'Table [INV].[InventoryItem] created successfully.';
GO