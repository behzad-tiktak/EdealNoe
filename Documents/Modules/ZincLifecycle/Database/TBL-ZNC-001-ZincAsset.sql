-- =============================================
-- Script: TBL-ZNC-001-ZincAsset.sql
-- Module: ZNC (Zinc Lifecycle)
-- Description: Create table ZincAsset for tracking zinc/mold assets
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-04
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[ZNC].[ZincAsset]') AND type in (N'U'))
BEGIN
    CREATE TABLE [ZNC].[ZincAsset] (
        [Id]                    INT            IDENTITY(1,1) NOT NULL,
        [Code]                  NVARCHAR(50)   NOT NULL,
        [Type]                  NVARCHAR(10)   NOT NULL,
        [OwnerCustomerId]       INT            NOT NULL,
        [Size]                  NVARCHAR(20)   NOT NULL,
        [ColorCount]            INT            NULL,
        [Status]                NVARCHAR(20)   NOT NULL,
        [CurrentLocation]       NVARCHAR(100)  NULL,
        [CurrentOrderId]        INT            NULL,
        [CreatedAt]             DATETIME       NOT NULL DEFAULT GETDATE(),
        [LastStatusChangeAt]    DATETIME       NULL,

        CONSTRAINT [PK_ZNC_ZincAsset] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_ZNC_ZincAsset_Code] UNIQUE NONCLUSTERED ([Code]),
        CONSTRAINT [FK_ZNC_ZincAsset_Customer] FOREIGN KEY ([OwnerCustomerId])
            REFERENCES [RBAC].[Customers] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [FK_ZNC_ZincAsset_Order] FOREIGN KEY ([CurrentOrderId])
            REFERENCES [ORD].[Order] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [CHK_ZNC_ZincAsset_Type] CHECK ([Type] IN ('Zinc', 'Mold')),
        CONSTRAINT [CHK_ZNC_ZincAsset_Size] CHECK ([Size] IN ('TwoSheet', 'FourSheet')),
        CONSTRAINT [CHK_ZNC_ZincAsset_ColorCount] CHECK ([ColorCount] >= 1 AND [ColorCount] <= 5),
        CONSTRAINT [CHK_ZNC_ZincAsset_Status] CHECK ([Status] IN ('New', 'Archived', 'InProduction', 'Used', 'Damaged', 'Scrap'))
    );
END

-- Indexes for performance
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ZNC].[ZincAsset]') AND name = N'IX_ZNC_ZincAsset_Status')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ZNC_ZincAsset_Status] ON [ZNC].[ZincAsset] ([Status]);
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ZNC].[ZincAsset]') AND name = N'IX_ZNC_ZincAsset_OwnerCustomerId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ZNC_ZincAsset_OwnerCustomerId] ON [ZNC].[ZincAsset] ([OwnerCustomerId]);
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[ZNC].[ZincAsset]') AND name = N'IX_ZNC_ZincAsset_CurrentOrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_ZNC_ZincAsset_CurrentOrderId] ON [ZNC].[ZincAsset] ([CurrentOrderId]);
END

PRINT 'Table [ZNC].[ZincAsset] created successfully.';
GO