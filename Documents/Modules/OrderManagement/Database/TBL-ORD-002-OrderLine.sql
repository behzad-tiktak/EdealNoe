-- =============================================
-- Script: TBL-ORD-002-OrderLine.sql
-- Module: ORD (Order Management)
-- Description: Create table OrderLine
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[ORD].[OrderLine]') AND type in (N'U'))
BEGIN
    CREATE TABLE [ORD].[OrderLine] (
        [Id]          INT            IDENTITY(1,1) NOT NULL,
        [OrderId]     INT            NOT NULL,
        [LineNumber]  INT            NOT NULL,
        [PaperTypeId] INT            NOT NULL,
        [PaperBrandId] INT           NOT NULL,
        [RawWidth]    DECIMAL(18,3)  NOT NULL,
        [RawHeight]   DECIMAL(18,3)  NOT NULL,
        [CutWidth]    DECIMAL(18,3)  NOT NULL,
        [CutHeight]   DECIMAL(18,3)  NOT NULL,
        [RawQuantity] INT            NOT NULL,
        [CutQuantity] INT            NOT NULL,
        [CreatedAt]   DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]   DATETIME       NULL,

        CONSTRAINT [PK_ORD_OrderLine] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_ORD_OrderLine_Order] FOREIGN KEY ([OrderId])
            REFERENCES [ORD].[Order] ([Id])
            ON DELETE CASCADE
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ORD].[OrderLine]') AND name = N'IX_ORD_OrderLine_OrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ORD_OrderLine_OrderId] ON [ORD].[OrderLine] ([OrderId]);
END

PRINT 'Table [ORD].[OrderLine] created successfully.';
GO