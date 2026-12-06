-- =============================================
-- Script: TBL-INV-001-Warehouse.sql
-- Module: INV (Inventory)
-- Description: Create table Warehouse
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[INV].[Warehouse]') AND type in (N'U'))
BEGIN
    CREATE TABLE [INV].[Warehouse] (
        [Id]               INT            IDENTITY(1,1) NOT NULL,
        [Code]             NVARCHAR(20)   NOT NULL,
        [Name]             NVARCHAR(100)  NOT NULL,
        [Type]             VARCHAR(20)    NOT NULL,
        [OwnerCustomerId]  INT            NULL,
        [IsActive]         BIT            NOT NULL DEFAULT 1,
        [CreatedAt]        DATETIME       NOT NULL DEFAULT GETDATE(),
        [UpdatedAt]        DATETIME       NULL,

        CONSTRAINT [PK_INV_Warehouse] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [UK_INV_Warehouse_Code] UNIQUE NONCLUSTERED ([Code]),
        CONSTRAINT [FK_INV_Warehouse_Customer] FOREIGN KEY ([OwnerCustomerId])
            REFERENCES [RBAC].[Customers] ([Id])
            ON DELETE RESTRICT,
        CONSTRAINT [CHK_INV_Warehouse_Type] CHECK ([Type] IN ('Company', 'Customer', 'WIP', 'Scrap', 'Finished'))
    );
END

PRINT 'Table [INV].[Warehouse] created successfully.';
GO