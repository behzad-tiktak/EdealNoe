-- =============================================
-- Script: TBL-ORD-001-Order.sql
-- Module: ORD (Order Management)
-- Description: Create table Order for order management
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-04
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[ORD].[Order]') AND type in (N'U'))
BEGIN
    CREATE TABLE [ORD].[Order] (
        [Id]                  INT            IDENTITY(1,1) NOT NULL,
        [OrderNumber]         NVARCHAR(50)   NOT NULL,
        [CustomerId]          INT            NOT NULL,
        [OrderDate]           DATETIME       NOT NULL DEFAULT GETDATE(),
        [Status]              NVARCHAR(30)   NOT NULL,
        [ApprovalDate]        DATETIME       NULL,
        [TotalQuantity]       INT            NULL,
        [RequiresSupervisor]  BIT           NOT NULL DEFAULT 0,
        [SupervisorScheduledAt] DATETIME     NULL,
        [SupervisorNotified]  BIT           NOT NULL DEFAULT 0,
        [Notes]               NVARCHAR(MAX)  NULL,
        [CreatedByUserId]     INT            NOT NULL,
        [CreatedAt]           DATETIME       NOT NULL DEFAULT GETDATE(),
        [LastModifiedAt]      DATETIME       NULL,

        CONSTRAINT [PK_ORD_Order] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_ORD_Order_OrderNumber] UNIQUE NONCLUSTERED ([OrderNumber]),
        CONSTRAINT [FK_ORD_Order_Customer] FOREIGN KEY ([CustomerId])
            REFERENCES [RBAC].[Customers] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [FK_ORD_Order_CreatedByUser] FOREIGN KEY ([CreatedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_ORD_Order_Status] CHECK ([Status] IN ('Standby', 'PendingApproval', 'Approved', 'InProcess', 'Hold', 'Done', 'DeliverBlock', 'DeliverInProcess', 'DeliverDone', 'Cancelled'))
    );
END

-- Indexes
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ORD].[Order]') AND name = N'IX_ORD_Order_CustomerId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ORD_Order_CustomerId] ON [ORD].[Order] ([CustomerId]);
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ORD].[Order]') AND name = N'IX_ORD_Order_Status')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ORD_Order_Status] ON [ORD].[Order] ([Status]);
END

PRINT 'Table [ORD].[Order] created successfully.';
GO