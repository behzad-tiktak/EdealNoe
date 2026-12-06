-- =============================================
-- Script: TBL-DLV-003-CustomerCredit.sql
-- Module: DLV (Delivery)
-- Description: Create table CustomerCredit
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[DLV].[CustomerCredit]') AND type in (N'U'))
BEGIN
    CREATE TABLE [DLV].[CustomerCredit] (
        [Id]                INT            IDENTITY(1,1) NOT NULL,
        [CustomerId]        INT            NOT NULL,
        [CreditLimit]       DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [UsedCredit]        DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [AvailableCredit]   DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [InventoryValue]    DECIMAL(18,2)  NOT NULL DEFAULT 0,
        [LastUpdated]       DATETIME       NOT NULL DEFAULT GETDATE(),
        [CalculationMethod] VARCHAR(20)    NOT NULL DEFAULT 'Fixed',

        CONSTRAINT [PK_DLV_CustomerCredit] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_DLV_CustomerCredit_Customer] FOREIGN KEY ([CustomerId])
            REFERENCES [RBAC].[Customers] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [CHK_DLV_CustomerCredit_Method] CHECK ([CalculationMethod] IN ('Fixed', 'InventoryBased', 'Mixed'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[DLV].[CustomerCredit]') AND name = N'IX_DLV_CustomerCredit_CustomerId')
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX [IX_DLV_CustomerCredit_CustomerId] ON [DLV].[CustomerCredit] ([CustomerId]);
END

PRINT 'Table [DLV].[CustomerCredit] created successfully.';
GO
