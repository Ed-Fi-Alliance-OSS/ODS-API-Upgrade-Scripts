-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds Change Queries to the tables that are new in Data Standard 6.2.

SET NOEXEC OFF;
GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO

PRINT N'Updating Change Queries';
GO

IF OBJECT_ID(N'util.GetEdFiStandardVersion', N'FN') IS NULL
BEGIN
    RAISERROR (N'This is not an Ed-Fi ODS database. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

IF ISNULL(util.GetEdFiStandardVersion(), '') <> '6.2'
BEGIN
    RAISERROR (N'Run [ODS-001] 7.3.3 Update.sql first. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.Changes.%')
BEGIN
    RAISERROR (N'This ODS does not have the Change Queries objects. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

IF EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.2.0.%.Structure.Ods.Changes.%')
BEGIN
    RAISERROR (N'This script was already applied. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

-- If a statement fails, the transaction is rolled back and the rest of the script is skipped.
BEGIN TRANSACTION;
GO

-- Changes/0030-AddColumnChangeVersionForTables
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[edfi].[StudentGraduationPlan]') AND name = 'ChangeVersion')
BEGIN
ALTER TABLE [edfi].[StudentGraduationPlan] ADD [ChangeVersion] [BIGINT] CONSTRAINT StudentGraduationPlan_DF_ChangeVersion DEFAULT (0) NOT NULL;
ALTER TABLE [edfi].[StudentGraduationPlan] DROP CONSTRAINT StudentGraduationPlan_DF_ChangeVersion;
ALTER TABLE [edfi].[StudentGraduationPlan] ADD CONSTRAINT StudentGraduationPlan_DF_ChangeVersion DEFAULT (NEXT VALUE FOR [changes].[ChangeVersionSequence]) For [ChangeVersion];
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[edfi].[StudentIEPResponsibleContactAssociation]') AND name = 'ChangeVersion')
BEGIN
ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD [ChangeVersion] [BIGINT] CONSTRAINT StudentIEPResponsibleContactAssociation_DF_ChangeVersion DEFAULT (0) NOT NULL;
ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] DROP CONSTRAINT StudentIEPResponsibleContactAssociation_DF_ChangeVersion;
ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD CONSTRAINT StudentIEPResponsibleContactAssociation_DF_ChangeVersion DEFAULT (NEXT VALUE FOR [changes].[ChangeVersionSequence]) For [ChangeVersion];
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Changes/0070-AddIndexChangeVersionForTables
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'edfi.StudentGraduationPlan') AND name = N'UX_StudentGraduationPlan_ChangeVersion')
CREATE INDEX [UX_StudentGraduationPlan_ChangeVersion] ON [edfi].[StudentGraduationPlan] ([ChangeVersion] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'edfi.StudentIEPResponsibleContactAssociation') AND name = N'UX_StudentIEPResponsibleContactAssociation_ChangeVersion')
CREATE INDEX [UX_StudentIEPResponsibleContactAssociation_ChangeVersion] ON [edfi].[StudentIEPResponsibleContactAssociation] ([ChangeVersion] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Changes/0200-CreateTrackedChangeTables
IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentGraduationPlan]'))
CREATE TABLE [tracked_changes_edfi].[StudentGraduationPlan]
(
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldGraduationPlanTypeDescriptorId [INT] NOT NULL,
       OldGraduationPlanTypeDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldGraduationPlanTypeDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldGraduationSchoolYear [SMALLINT] NOT NULL,
       OldPlanBeginDate [DATE] NOT NULL,
       OldSchoolYear [SMALLINT] NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewGraduationPlanTypeDescriptorId [INT] NULL,
       NewGraduationPlanTypeDescriptorNamespace [NVARCHAR](255) NULL,
       NewGraduationPlanTypeDescriptorCodeValue [NVARCHAR](50) NULL,
       NewGraduationSchoolYear [SMALLINT] NULL,
       NewPlanBeginDate [DATE] NULL,
       NewSchoolYear [SMALLINT] NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentGraduationPlan PRIMARY KEY CLUSTERED (ChangeVersion)
)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE object_id = OBJECT_ID(N'[tracked_changes_edfi].[StudentIEPResponsibleContactAssociation]'))
CREATE TABLE [tracked_changes_edfi].[StudentIEPResponsibleContactAssociation]
(
       OldContactResponsibilityBeginDate [DATE] NOT NULL,
       OldContactResponsibilityDescriptorId [INT] NOT NULL,
       OldContactResponsibilityDescriptorNamespace [NVARCHAR](255) NOT NULL,
       OldContactResponsibilityDescriptorCodeValue [NVARCHAR](50) NOT NULL,
       OldContactUSI [INT] NOT NULL,
       OldContactUniqueId [NVARCHAR](32) NOT NULL,
       OldEducationOrganizationId [BIGINT] NOT NULL,
       OldIEPFinalizedDate [DATE] NOT NULL,
       OldStudentIEPIdentifier [NVARCHAR](120) NOT NULL,
       OldStudentUSI [INT] NOT NULL,
       OldStudentUniqueId [NVARCHAR](32) NOT NULL,
       NewContactResponsibilityBeginDate [DATE] NULL,
       NewContactResponsibilityDescriptorId [INT] NULL,
       NewContactResponsibilityDescriptorNamespace [NVARCHAR](255) NULL,
       NewContactResponsibilityDescriptorCodeValue [NVARCHAR](50) NULL,
       NewContactUSI [INT] NULL,
       NewContactUniqueId [NVARCHAR](32) NULL,
       NewEducationOrganizationId [BIGINT] NULL,
       NewIEPFinalizedDate [DATE] NULL,
       NewStudentIEPIdentifier [NVARCHAR](120) NULL,
       NewStudentUSI [INT] NULL,
       NewStudentUniqueId [NVARCHAR](32) NULL,
       Id uniqueidentifier NOT NULL,
       ChangeVersion bigint NOT NULL,
       Discriminator [NVARCHAR](128) NULL,
       CreateDate DateTime2 NOT NULL DEFAULT (getutcdate()),
       CONSTRAINT PK_StudentIEPResponsibleContactAssociation PRIMARY KEY CLUSTERED (ChangeVersion)
)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Changes/0210-CreateTriggersForChangeVersionAndKeyChanges
DROP TRIGGER IF EXISTS [edfi].[edfi_StudentGraduationPlan_TR_UpdateChangeVersion]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_StudentGraduationPlan_TR_UpdateChangeVersion] ON [edfi].[StudentGraduationPlan] AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE [edfi].[StudentGraduationPlan]
    SET ChangeVersion = (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM [edfi].[StudentGraduationPlan] u
    WHERE EXISTS (SELECT 1 FROM inserted i WHERE i.id = u.id);
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_StudentIEPResponsibleContactAssociation_TR_UpdateChangeVersion]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_StudentIEPResponsibleContactAssociation_TR_UpdateChangeVersion] ON [edfi].[StudentIEPResponsibleContactAssociation] AFTER UPDATE AS
BEGIN
    SET NOCOUNT ON;
    UPDATE [edfi].[StudentIEPResponsibleContactAssociation]
    SET ChangeVersion = (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM [edfi].[StudentIEPResponsibleContactAssociation] u
    WHERE EXISTS (SELECT 1 FROM inserted i WHERE i.id = u.id);
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Changes/0220-CreateTriggersForDeleteTracking
DROP TRIGGER IF EXISTS [edfi].[edfi_ChoiceStatusDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_ChoiceStatusDescriptor_TR_DeleteTracking] ON [edfi].[ChoiceStatusDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.ChoiceStatusDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.ChoiceStatusDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.ChoiceStatusDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ChoiceStatusDescriptor] ENABLE TRIGGER [edfi_ChoiceStatusDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_ContactResponsibilityDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_ContactResponsibilityDescriptor_TR_DeleteTracking] ON [edfi].[ContactResponsibilityDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.ContactResponsibilityDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.ContactResponsibilityDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.ContactResponsibilityDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ContactResponsibilityDescriptor] ENABLE TRIGGER [edfi_ContactResponsibilityDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_MeetingTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_MeetingTypeDescriptor_TR_DeleteTracking] ON [edfi].[MeetingTypeDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.MeetingTypeDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.MeetingTypeDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.MeetingTypeDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[MeetingTypeDescriptor] ENABLE TRIGGER [edfi_MeetingTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_ParticipantTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_ParticipantTypeDescriptor_TR_DeleteTracking] ON [edfi].[ParticipantTypeDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.ParticipantTypeDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.ParticipantTypeDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.ParticipantTypeDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ParticipantTypeDescriptor] ENABLE TRIGGER [edfi_ParticipantTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_ParticipationMethodDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_ParticipationMethodDescriptor_TR_DeleteTracking] ON [edfi].[ParticipationMethodDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.ParticipationMethodDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.ParticipationMethodDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.ParticipationMethodDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ParticipationMethodDescriptor] ENABLE TRIGGER [edfi_ParticipationMethodDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_PlanChoiceTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_PlanChoiceTypeDescriptor_TR_DeleteTracking] ON [edfi].[PlanChoiceTypeDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.PlanChoiceTypeDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.PlanChoiceTypeDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.PlanChoiceTypeDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[PlanChoiceTypeDescriptor] ENABLE TRIGGER [edfi_PlanChoiceTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_PlanDesignationDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_PlanDesignationDescriptor_TR_DeleteTracking] ON [edfi].[PlanDesignationDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.PlanDesignationDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.PlanDesignationDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.PlanDesignationDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[PlanDesignationDescriptor] ENABLE TRIGGER [edfi_PlanDesignationDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_PlanGoalTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_PlanGoalTypeDescriptor_TR_DeleteTracking] ON [edfi].[PlanGoalTypeDescriptor] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[Descriptor](OldDescriptorId, OldCodeValue, OldNamespace, Id, Discriminator, ChangeVersion)
    SELECT  d.PlanGoalTypeDescriptorId, b.CodeValue, b.Namespace, b.Id, 'edfi.PlanGoalTypeDescriptor', (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
            INNER JOIN edfi.Descriptor b ON d.PlanGoalTypeDescriptorId = b.DescriptorId
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[PlanGoalTypeDescriptor] ENABLE TRIGGER [edfi_PlanGoalTypeDescriptor_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_StudentGraduationPlan_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_StudentGraduationPlan_TR_DeleteTracking] ON [edfi].[StudentGraduationPlan] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[StudentGraduationPlan](OldEducationOrganizationId, OldGraduationPlanTypeDescriptorId, OldGraduationPlanTypeDescriptorNamespace, OldGraduationPlanTypeDescriptorCodeValue, OldGraduationSchoolYear, OldPlanBeginDate, OldSchoolYear, OldStudentUSI, OldStudentUniqueId, Id, Discriminator, ChangeVersion)
    SELECT d.EducationOrganizationId, d.GraduationPlanTypeDescriptorId, j0.Namespace, j0.CodeValue, d.GraduationSchoolYear, d.PlanBeginDate, d.SchoolYear, d.StudentUSI, j1.StudentUniqueId, d.Id, d.Discriminator, (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
        INNER JOIN edfi.Descriptor j0
            ON d.GraduationPlanTypeDescriptorId = j0.DescriptorId
        INNER JOIN edfi.Student j1
            ON d.StudentUSI = j1.StudentUSI
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] ENABLE TRIGGER [edfi_StudentGraduationPlan_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP TRIGGER IF EXISTS [edfi].[edfi_StudentIEPResponsibleContactAssociation_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE TRIGGER [edfi].[edfi_StudentIEPResponsibleContactAssociation_TR_DeleteTracking] ON [edfi].[StudentIEPResponsibleContactAssociation] AFTER DELETE AS
BEGIN
    IF @@rowcount = 0
        RETURN

    SET NOCOUNT ON

    INSERT INTO [tracked_changes_edfi].[StudentIEPResponsibleContactAssociation](OldContactResponsibilityBeginDate, OldContactResponsibilityDescriptorId, OldContactResponsibilityDescriptorNamespace, OldContactResponsibilityDescriptorCodeValue, OldContactUSI, OldContactUniqueId, OldEducationOrganizationId, OldIEPFinalizedDate, OldStudentIEPIdentifier, OldStudentUSI, OldStudentUniqueId, Id, Discriminator, ChangeVersion)
    SELECT d.ContactResponsibilityBeginDate, d.ContactResponsibilityDescriptorId, j0.Namespace, j0.CodeValue, d.ContactUSI, j1.ContactUniqueId, d.EducationOrganizationId, d.IEPFinalizedDate, d.StudentIEPIdentifier, d.StudentUSI, j2.StudentUniqueId, d.Id, d.Discriminator, (NEXT VALUE FOR [changes].[ChangeVersionSequence])
    FROM    deleted d
        INNER JOIN edfi.Descriptor j0
            ON d.ContactResponsibilityDescriptorId = j0.DescriptorId
        INNER JOIN edfi.Contact j1
            ON d.ContactUSI = j1.ContactUSI
        INNER JOIN edfi.Student j2
            ON d.StudentUSI = j2.StudentUSI
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ENABLE TRIGGER [edfi_StudentIEPResponsibleContactAssociation_TR_DeleteTracking]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- DeployJournal
INSERT INTO [dbo].[DeployJournal] ([ScriptName], [Applied])
SELECT n.ScriptName, GETDATE()
FROM (
    SELECT REPLACE(ScriptName, 'EdFi.Ods.Standard.Standard.6.1.0.', 'EdFi.Ods.Standard.Standard.6.2.0.') AS ScriptName
    FROM [dbo].[DeployJournal]
    WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%'
        AND ScriptName LIKE '%.Structure.Ods.Changes.%'
) n
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[DeployJournal] j WHERE j.ScriptName = n.ScriptName);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

COMMIT TRANSACTION;
PRINT N'Update complete.';
GO

SET NOEXEC OFF;
GO
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
GO
