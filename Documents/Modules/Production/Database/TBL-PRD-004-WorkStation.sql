-- =============================================
-- Script: TBL-PRD-004-WorkStation.sql
-- Module: PRD (Production)
-- Description: Create table WorkStation
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[PRD].[WorkStation]') AND type in (N'U'))
BEGIN
    CREATE TABLE [PRD].[WorkStation] (
        [Id]          INT            IDENTITY(1,1) NOT NULL,
        [Code]        VARCHAR(20)    NOT NULL,
        [Name]        NVARCHAR(100)  NOT NULL,
        [StepType]    VARCHAR(30)    NOT NULL,
        [OperatorId]  INT            NULL,
        [IsActive]    BIT            NOT NULL DEFAULT 1,
        [CreatedAt]   DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_PRD_WorkStation] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_PRD_WorkStation_Operator] FOREIGN KEY ([OperatorId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [CHK_PRD_WorkStation_StepType] CHECK ([StepType] IN ('Printing', 'Lamination', 'UV', 'Letterpress', 'Cutting', 'Packing'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[PRD].[WorkStation]') AND name = N'IX_PRD_WorkStation_Code')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PRD_WorkStation_Code] ON [PRD].[WorkStation] ([Code]);
END

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = N'FK_PRD_ProductionStep_WorkStation' AND parent_object_id = OBJECT_ID(N'[PRD].[ProductionStep]'))
BEGIN
    ALTER TABLE [PRD].[ProductionStep] WITH CHECK ADD CONSTRAINT [FK_PRD_ProductionStep_WorkStation]
        FOREIGN KEY ([WorkStationId]) REFERENCES [PRD].[WorkStation] ([Id]) ON DELETE SET NULL;
    PRINT 'FK_PRD_ProductionStep_WorkStation added.';
END

PRINT 'Table [PRD].[WorkStation] created successfully.';
GO
