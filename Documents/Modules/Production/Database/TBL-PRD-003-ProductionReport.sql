-- =============================================
-- Script: TBL-PRD-003-ProductionReport.sql
-- Module: PRD (Production)
-- Description: Create table ProductionReport
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[PRD].[ProductionReport]') AND type in (N'U'))
BEGIN
    CREATE TABLE [PRD].[ProductionReport] (
        [Id]                INT            IDENTITY(1,1) NOT NULL,
        [ProductionOrderId] INT            NOT NULL,
        [ReportDate]        DATETIME       NOT NULL DEFAULT GETDATE(),
        [InputQuantity]     INT            NOT NULL,
        [OutputQuantity]    INT            NOT NULL,
        [WasteQuantity]     INT            NOT NULL DEFAULT 0,
        [WasteReason]       NVARCHAR(MAX)  NULL,
        [WasteOwner]        VARCHAR(10)    NOT NULL DEFAULT 'Company',
        [Notes]             NVARCHAR(MAX)  NULL,
        [ReportedByUserId]  INT            NOT NULL,
        [CreatedAt]         DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_PRD_ProductionReport] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_PRD_ProductionReport_Order] FOREIGN KEY ([ProductionOrderId])
            REFERENCES [PRD].[ProductionOrder] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_PRD_ProductionReport_Reporter] FOREIGN KEY ([ReportedByUserId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_PRD_ProductionReport_WasteOwner] CHECK ([WasteOwner] IN ('Customer', 'Company'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[PRD].[ProductionReport]') AND name = N'IX_PRD_ProductionReport_ProductionOrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PRD_ProductionReport_ProductionOrderId] ON [PRD].[ProductionReport] ([ProductionOrderId]);
END

PRINT 'Table [PRD].[ProductionReport] created successfully.';
GO
