-- =============================================
-- Script: TBL-PRD-001-ProductionOrder.sql
-- Module: PRD (Production)
-- Description: Create table ProductionOrder
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[PRD].[ProductionOrder]') AND type in (N'U'))
BEGIN
    CREATE TABLE [PRD].[ProductionOrder] (
        [Id]                    INT            IDENTITY(1,1) NOT NULL,
        [OrderId]               INT            NOT NULL,
        [ProductionStartDate]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [ProductionEndDate]     DATETIME       NULL,
        [Status]                VARCHAR(20)    NOT NULL,
        [ProductionManagerId]   INT            NOT NULL,
        [TotalInputQuantity]    INT            NULL,
        [TotalOutputQuantity]   INT            NULL,
        [TotalWasteQuantity]    INT            NULL,
        [WastePercentage]       DECIMAL(5,2)   NULL,
        [Notes]                 NVARCHAR(MAX)  NULL,
        [CreatedAt]             DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_PRD_ProductionOrder] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_PRD_ProductionOrder_Order] FOREIGN KEY ([OrderId])
            REFERENCES [ORD].[Order] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [FK_PRD_ProductionOrder_Manager] FOREIGN KEY ([ProductionManagerId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_PRD_ProductionOrder_Status] CHECK ([Status] IN ('Approved', 'InProcess', 'Hold', 'Done'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[PRD].[ProductionOrder]') AND name = N'IX_PRD_ProductionOrder_OrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PRD_ProductionOrder_OrderId] ON [PRD].[ProductionOrder] ([OrderId]);
END

PRINT 'Table [PRD].[ProductionOrder] created successfully.';
GO