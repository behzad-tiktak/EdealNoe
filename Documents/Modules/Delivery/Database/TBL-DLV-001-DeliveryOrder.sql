-- =============================================
-- Script: TBL-DLV-001-DeliveryOrder.sql
-- Module: DLV (Delivery)
-- Description: Create table DeliveryOrder
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[DLV].[DeliveryOrder]') AND type in (N'U'))
BEGIN
    CREATE TABLE [DLV].[DeliveryOrder] (
        [Id]                 INT            IDENTITY(1,1) NOT NULL,
        [OrderId]            INT            NOT NULL,
        [DeliveryStatus]     VARCHAR(20)    NOT NULL DEFAULT 'Block',
        [TotalAmount]        DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [PaidAmount]         DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [RemainingAmount]    DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [PaymentStatus]      VARCHAR(20)    NOT NULL DEFAULT 'Unpaid',
        [HasBouncedCheck]    BIT            NOT NULL DEFAULT 0,
        [CreditLimit]        DECIMAL(18,2)  NULL,
        [CreditUsed]         DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [CreditRemaining]    DECIMAL(18,2)  NULL,
        [ExitPermissionGranted] BIT         NOT NULL DEFAULT 0,
        [ExitPermissionDate] DATETIME       NULL,
        [GrantedByUserId]    INT            NULL,
        [DeliveryDate]       DATETIME       NULL,
        [ReceivedByCustomer] NVARCHAR(100)  NULL,
        [NationalId]         VARCHAR(20)    NULL,
        [Signature]          NVARCHAR(MAX)  NULL,
        [Notes]              NVARCHAR(MAX)  NULL,
        [CreatedAt]          DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]          DATETIME       NULL,

        CONSTRAINT [PK_DLV_DeliveryOrder] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_DLV_DeliveryOrder_Order] FOREIGN KEY ([OrderId])
            REFERENCES [ORD].[Order] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_DLV_DeliveryOrder_GrantedBy] FOREIGN KEY ([GrantedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [CHK_DLV_DeliveryOrder_Status] CHECK ([DeliveryStatus] IN ('Block', 'InProcess', 'Done', 'Denied')),
        CONSTRAINT [CHK_DLV_DeliveryOrder_PaymentStatus] CHECK ([PaymentStatus] IN ('Unpaid', 'Partial', 'Paid'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[DLV].[DeliveryOrder]') AND name = N'IX_DLV_DeliveryOrder_OrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_DLV_DeliveryOrder_OrderId] ON [DLV].[DeliveryOrder] ([OrderId]);
END

PRINT 'Table [DLV].[DeliveryOrder] created successfully.';
GO
