-- =============================================
-- Script: TBL-PRD-002-ProductionStep.sql
-- Module: PRD (Production)
-- Description: Create table ProductionStep
-- Database: SQL Server
-- Compatible with: ASP.NET Web Forms + C# 5.0
-- Created: 2026-12-05
-- Author: Team Leader
-- =============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[PRD].[ProductionStep]') AND type in (N'U'))
BEGIN
    CREATE TABLE [PRD].[ProductionStep] (
        [Id]                INT            IDENTITY(1,1) NOT NULL,
        [ProductionOrderId] INT            NOT NULL,
        [StepType]          VARCHAR(30)    NOT NULL,
        [StepName]          NVARCHAR(100)  NOT NULL,
        [StepOrder]         INT            NOT NULL,
        [Status]            VARCHAR(20)    NOT NULL DEFAULT 'Pending',
        [AssignedOperatorId] INT           NULL,
        [WorkStationId]     INT            NULL,
        [StartedAt]         DATETIME       NULL,
        [CompletedAt]       DATETIME       NULL,
        [VerifiedAt]        DATETIME       NULL,
        [VerifiedByUserId]  INT            NULL,
        [RejectedAt]        DATETIME       NULL,
        [RejectReason]      NVARCHAR(MAX)  NULL,
        [Notes]             NVARCHAR(MAX)  NULL,
        [CreatedAt]         DATETIME       NOT NULL DEFAULT GETDATE(),

        CONSTRAINT [PK_PRD_ProductionStep] PRIMARY KEY CLUSTERED ([Id]),
        CONSTRAINT [FK_PRD_ProductionStep_Order] FOREIGN KEY ([ProductionOrderId])
            REFERENCES [PRD].[ProductionOrder] ([Id])
            ON DELETE CASCADE,
        CONSTRAINT [FK_PRD_ProductionStep_Operator] FOREIGN KEY ([AssignedOperatorId])
            REFERENCES [RBAC].[Users] ([Id])
            ON DELETE SET NULL,
        CONSTRAINT [CHK_PRD_ProductionStep_Status] CHECK ([Status] IN ('Pending', 'Start', 'InProcess', 'InVerify', 'Done', 'Reject')),
        CONSTRAINT [CHK_PRD_ProductionStep_StepType] CHECK ([StepType] IN ('Printing', 'Lamination', 'UV', 'Letterpress', 'Cutting', 'Packing'))
    );
END

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[PRD].[ProductionStep]') AND name = N'IX_PRD_ProductionStep_ProductionOrderId')
BEGIN
    CREATE NONCLUSTERED INDEX [IX_PRD_ProductionStep_ProductionOrderId] ON [PRD].[ProductionStep] ([ProductionOrderId]);
END

PRINT 'Table [PRD].[ProductionStep] created successfully.';
GO
