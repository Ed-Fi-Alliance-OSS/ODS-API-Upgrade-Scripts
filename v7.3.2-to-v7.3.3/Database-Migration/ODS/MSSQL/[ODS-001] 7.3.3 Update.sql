-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Upgrades an ODS from Data Standard 6.1 to 6.2.

SET NOEXEC OFF;
GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO

PRINT N'Updating the ODS database to 7.3.3';
GO

IF OBJECT_ID(N'util.GetEdFiStandardVersion', N'FN') IS NULL
BEGIN
    RAISERROR (N'This is not an Ed-Fi ODS database. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

IF ISNULL(util.GetEdFiStandardVersion(), '') <> '6.1'
BEGIN
    RAISERROR (N'This script upgrades an ODS with Data Standard 6.1. The version of this ODS is different. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

-- If a statement fails, the transaction is rolled back and the rest of the script is skipped.
BEGIN TRANSACTION;
GO

-- 0020-Tables
-- Table [edfi].[ChoiceStatusDescriptor] --
CREATE TABLE [edfi].[ChoiceStatusDescriptor] (
    [ChoiceStatusDescriptorId] [INT] NOT NULL,
    CONSTRAINT [ChoiceStatusDescriptor_PK] PRIMARY KEY CLUSTERED (
        [ChoiceStatusDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[ContactResponsibilityDescriptor] --
CREATE TABLE [edfi].[ContactResponsibilityDescriptor] (
    [ContactResponsibilityDescriptorId] [INT] NOT NULL,
    CONSTRAINT [ContactResponsibilityDescriptor_PK] PRIMARY KEY CLUSTERED (
        [ContactResponsibilityDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[MeetingTypeDescriptor] --
CREATE TABLE [edfi].[MeetingTypeDescriptor] (
    [MeetingTypeDescriptorId] [INT] NOT NULL,
    CONSTRAINT [MeetingTypeDescriptor_PK] PRIMARY KEY CLUSTERED (
        [MeetingTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[ParticipantTypeDescriptor] --
CREATE TABLE [edfi].[ParticipantTypeDescriptor] (
    [ParticipantTypeDescriptorId] [INT] NOT NULL,
    CONSTRAINT [ParticipantTypeDescriptor_PK] PRIMARY KEY CLUSTERED (
        [ParticipantTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[ParticipationMethodDescriptor] --
CREATE TABLE [edfi].[ParticipationMethodDescriptor] (
    [ParticipationMethodDescriptorId] [INT] NOT NULL,
    CONSTRAINT [ParticipationMethodDescriptor_PK] PRIMARY KEY CLUSTERED (
        [ParticipationMethodDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[PlanChoiceTypeDescriptor] --
CREATE TABLE [edfi].[PlanChoiceTypeDescriptor] (
    [PlanChoiceTypeDescriptorId] [INT] NOT NULL,
    CONSTRAINT [PlanChoiceTypeDescriptor_PK] PRIMARY KEY CLUSTERED (
        [PlanChoiceTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[PlanDesignationDescriptor] --
CREATE TABLE [edfi].[PlanDesignationDescriptor] (
    [PlanDesignationDescriptorId] [INT] NOT NULL,
    CONSTRAINT [PlanDesignationDescriptor_PK] PRIMARY KEY CLUSTERED (
        [PlanDesignationDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[PlanGoalTypeDescriptor] --
CREATE TABLE [edfi].[PlanGoalTypeDescriptor] (
    [PlanGoalTypeDescriptorId] [INT] NOT NULL,
    CONSTRAINT [PlanGoalTypeDescriptor_PK] PRIMARY KEY CLUSTERED (
        [PlanGoalTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentContactAssociationContactResponsibility] --
CREATE TABLE [edfi].[StudentContactAssociationContactResponsibility] (
    [ContactUSI] [INT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [ContactResponsibilityDescriptorId] [INT] NOT NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentContactAssociationContactResponsibility_PK] PRIMARY KEY CLUSTERED (
        [ContactUSI] ASC,
        [StudentUSI] ASC,
        [ContactResponsibilityDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentContactAssociationContactResponsibility] ADD CONSTRAINT [StudentContactAssociationContactResponsibility_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentGraduationPlan] --
CREATE TABLE [edfi].[StudentGraduationPlan] (
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [GraduationPlanTypeDescriptorId] [INT] NOT NULL,
    [GraduationSchoolYear] [SMALLINT] NOT NULL,
    [PlanBeginDate] [DATE] NOT NULL,
    [SchoolYear] [SMALLINT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [FinalizedDate] [DATE] NULL,
    [PlanDesignationDescriptorId] [INT] NOT NULL,
    [PlanEndDate] [DATE] NULL,
    [PlanName] [NVARCHAR](120) NOT NULL,
    [PlanNarrative] [NVARCHAR](2048) NULL,
    [Discriminator] [NVARCHAR](128) NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    [LastModifiedDate] [DATETIME2] NOT NULL,
    [Id] [UNIQUEIDENTIFIER] NOT NULL,
    CONSTRAINT [StudentGraduationPlan_PK] PRIMARY KEY CLUSTERED (
        [EducationOrganizationId] ASC,
        [GraduationPlanTypeDescriptorId] ASC,
        [GraduationSchoolYear] ASC,
        [PlanBeginDate] ASC,
        [SchoolYear] ASC,
        [StudentUSI] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] ADD CONSTRAINT [StudentGraduationPlan_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] ADD CONSTRAINT [StudentGraduationPlan_DF_Id] DEFAULT (newid()) FOR [Id]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] ADD CONSTRAINT [StudentGraduationPlan_DF_LastModifiedDate] DEFAULT (getutcdate()) FOR [LastModifiedDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentGraduationPlanChoice] --
CREATE TABLE [edfi].[StudentGraduationPlanChoice] (
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [GraduationPlanTypeDescriptorId] [INT] NOT NULL,
    [GraduationSchoolYear] [SMALLINT] NOT NULL,
    [PlanBeginDate] [DATE] NOT NULL,
    [SchoolYear] [SMALLINT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [PlanChoiceName] [NVARCHAR](120) NOT NULL,
    [PlanChoiceTypeDescriptorId] [INT] NOT NULL,
    [ChoiceStatusDescriptorId] [INT] NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentGraduationPlanChoice_PK] PRIMARY KEY CLUSTERED (
        [EducationOrganizationId] ASC,
        [GraduationPlanTypeDescriptorId] ASC,
        [GraduationSchoolYear] ASC,
        [PlanBeginDate] ASC,
        [SchoolYear] ASC,
        [StudentUSI] ASC,
        [PlanChoiceName] ASC,
        [PlanChoiceTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanChoice] ADD CONSTRAINT [StudentGraduationPlanChoice_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentGraduationPlanGoal] --
CREATE TABLE [edfi].[StudentGraduationPlanGoal] (
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [GraduationPlanTypeDescriptorId] [INT] NOT NULL,
    [GraduationSchoolYear] [SMALLINT] NOT NULL,
    [PlanBeginDate] [DATE] NOT NULL,
    [SchoolYear] [SMALLINT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [GoalIdentifier] [NVARCHAR](120) NOT NULL,
    [GoalDetails] [NVARCHAR](2048) NOT NULL,
    [PlanGoalTypeDescriptorId] [INT] NOT NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentGraduationPlanGoal_PK] PRIMARY KEY CLUSTERED (
        [EducationOrganizationId] ASC,
        [GraduationPlanTypeDescriptorId] ASC,
        [GraduationSchoolYear] ASC,
        [PlanBeginDate] ASC,
        [SchoolYear] ASC,
        [StudentUSI] ASC,
        [GoalIdentifier] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanGoal] ADD CONSTRAINT [StudentGraduationPlanGoal_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentGraduationPlanGoalAchievementPeriod] --
CREATE TABLE [edfi].[StudentGraduationPlanGoalAchievementPeriod] (
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [GraduationPlanTypeDescriptorId] [INT] NOT NULL,
    [GraduationSchoolYear] [SMALLINT] NOT NULL,
    [PlanBeginDate] [DATE] NOT NULL,
    [SchoolYear] [SMALLINT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [GoalIdentifier] [NVARCHAR](120) NOT NULL,
    [BeginDate] [DATE] NOT NULL,
    [EndDate] [DATE] NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentGraduationPlanGoalAchievementPeriod_PK] PRIMARY KEY CLUSTERED (
        [EducationOrganizationId] ASC,
        [GraduationPlanTypeDescriptorId] ASC,
        [GraduationSchoolYear] ASC,
        [PlanBeginDate] ASC,
        [SchoolYear] ASC,
        [StudentUSI] ASC,
        [GoalIdentifier] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanGoalAchievementPeriod] ADD CONSTRAINT [StudentGraduationPlanGoalAchievementPeriod_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentGraduationPlanMeeting] --
CREATE TABLE [edfi].[StudentGraduationPlanMeeting] (
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [GraduationPlanTypeDescriptorId] [INT] NOT NULL,
    [GraduationSchoolYear] [SMALLINT] NOT NULL,
    [PlanBeginDate] [DATE] NOT NULL,
    [SchoolYear] [SMALLINT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [MeetingDate] [DATE] NOT NULL,
    [MeetingTypeDescriptorId] [INT] NOT NULL,
    [MeetingNarrative] [NVARCHAR](2048) NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentGraduationPlanMeeting_PK] PRIMARY KEY CLUSTERED (
        [EducationOrganizationId] ASC,
        [GraduationPlanTypeDescriptorId] ASC,
        [GraduationSchoolYear] ASC,
        [PlanBeginDate] ASC,
        [SchoolYear] ASC,
        [StudentUSI] ASC,
        [MeetingDate] ASC,
        [MeetingTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeeting] ADD CONSTRAINT [StudentGraduationPlanMeeting_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentGraduationPlanMeetingParticipant] --
CREATE TABLE [edfi].[StudentGraduationPlanMeetingParticipant] (
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [GraduationPlanTypeDescriptorId] [INT] NOT NULL,
    [GraduationSchoolYear] [SMALLINT] NOT NULL,
    [PlanBeginDate] [DATE] NOT NULL,
    [SchoolYear] [SMALLINT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [MeetingDate] [DATE] NOT NULL,
    [MeetingTypeDescriptorId] [INT] NOT NULL,
    [ParticipantTypeDescriptorId] [INT] NOT NULL,
    [ContactUSI] [INT] NULL,
    [ParticipationMethodDescriptorId] [INT] NULL,
    [StaffUSI] [INT] NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentGraduationPlanMeetingParticipant_PK] PRIMARY KEY CLUSTERED (
        [EducationOrganizationId] ASC,
        [GraduationPlanTypeDescriptorId] ASC,
        [GraduationSchoolYear] ASC,
        [PlanBeginDate] ASC,
        [SchoolYear] ASC,
        [StudentUSI] ASC,
        [MeetingDate] ASC,
        [MeetingTypeDescriptorId] ASC,
        [ParticipantTypeDescriptorId] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeetingParticipant] ADD CONSTRAINT [StudentGraduationPlanMeetingParticipant_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentIEPResponsibleContactAssociation] --
CREATE TABLE [edfi].[StudentIEPResponsibleContactAssociation] (
    [ContactResponsibilityBeginDate] [DATE] NOT NULL,
    [ContactResponsibilityDescriptorId] [INT] NOT NULL,
    [ContactUSI] [INT] NOT NULL,
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [IEPFinalizedDate] [DATE] NOT NULL,
    [StudentIEPIdentifier] [NVARCHAR](120) NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [ContactResponsibilityEndDate] [DATE] NULL,
    [Discriminator] [NVARCHAR](128) NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    [LastModifiedDate] [DATETIME2] NOT NULL,
    [Id] [UNIQUEIDENTIFIER] NOT NULL,
    CONSTRAINT [StudentIEPResponsibleContactAssociation_PK] PRIMARY KEY CLUSTERED (
        [ContactResponsibilityBeginDate] ASC,
        [ContactResponsibilityDescriptorId] ASC,
        [ContactUSI] ASC,
        [EducationOrganizationId] ASC,
        [IEPFinalizedDate] ASC,
        [StudentIEPIdentifier] ASC,
        [StudentUSI] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD CONSTRAINT [StudentIEPResponsibleContactAssociation_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD CONSTRAINT [StudentIEPResponsibleContactAssociation_DF_Id] DEFAULT (newid()) FOR [Id]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD CONSTRAINT [StudentIEPResponsibleContactAssociation_DF_LastModifiedDate] DEFAULT (getutcdate()) FOR [LastModifiedDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Table [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] --
CREATE TABLE [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] (
    [BeginDate] [DATE] NOT NULL,
    [EducationOrganizationId] [BIGINT] NOT NULL,
    [ProgramEducationOrganizationId] [BIGINT] NOT NULL,
    [ProgramName] [NVARCHAR](60) NOT NULL,
    [ProgramTypeDescriptorId] [INT] NOT NULL,
    [StudentUSI] [INT] NOT NULL,
    [ContactResponsibilityBeginDate] [DATE] NOT NULL,
    [ContactResponsibilityDescriptorId] [INT] NOT NULL,
    [ContactUSI] [INT] NOT NULL,
    [ContactResponsibilityEndDate] [DATE] NULL,
    [CreateDate] [DATETIME2] NOT NULL,
    CONSTRAINT [StudentSpecialEducationProgramAssociationResponsibleContact_PK] PRIMARY KEY CLUSTERED (
        [BeginDate] ASC,
        [EducationOrganizationId] ASC,
        [ProgramEducationOrganizationId] ASC,
        [ProgramName] ASC,
        [ProgramTypeDescriptorId] ASC,
        [StudentUSI] ASC,
        [ContactResponsibilityBeginDate] ASC,
        [ContactResponsibilityDescriptorId] ASC,
        [ContactUSI] ASC
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] ADD CONSTRAINT [StudentSpecialEducationProgramAssociationResponsibleContact_DF_CreateDate] DEFAULT (getutcdate()) FOR [CreateDate]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[SurveyQuestionResponseValue] ADD [DecimalResponse] [DECIMAL](11, 4) NULL
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 0030-ForeignKeys
ALTER TABLE [edfi].[ChoiceStatusDescriptor] WITH CHECK ADD CONSTRAINT [FK_ChoiceStatusDescriptor_Descriptor] FOREIGN KEY ([ChoiceStatusDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ContactResponsibilityDescriptor] WITH CHECK ADD CONSTRAINT [FK_ContactResponsibilityDescriptor_Descriptor] FOREIGN KEY ([ContactResponsibilityDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[MeetingTypeDescriptor] WITH CHECK ADD CONSTRAINT [FK_MeetingTypeDescriptor_Descriptor] FOREIGN KEY ([MeetingTypeDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ParticipantTypeDescriptor] WITH CHECK ADD CONSTRAINT [FK_ParticipantTypeDescriptor_Descriptor] FOREIGN KEY ([ParticipantTypeDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[ParticipationMethodDescriptor] WITH CHECK ADD CONSTRAINT [FK_ParticipationMethodDescriptor_Descriptor] FOREIGN KEY ([ParticipationMethodDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[PlanChoiceTypeDescriptor] WITH CHECK ADD CONSTRAINT [FK_PlanChoiceTypeDescriptor_Descriptor] FOREIGN KEY ([PlanChoiceTypeDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[PlanDesignationDescriptor] WITH CHECK ADD CONSTRAINT [FK_PlanDesignationDescriptor_Descriptor] FOREIGN KEY ([PlanDesignationDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[PlanGoalTypeDescriptor] WITH CHECK ADD CONSTRAINT [FK_PlanGoalTypeDescriptor_Descriptor] FOREIGN KEY ([PlanGoalTypeDescriptorId])
REFERENCES [edfi].[Descriptor] ([DescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentContactAssociationContactResponsibility] WITH CHECK ADD CONSTRAINT [FK_StudentContactAssociationContactResponsibility_ContactResponsibilityDescriptor] FOREIGN KEY ([ContactResponsibilityDescriptorId])
REFERENCES [edfi].[ContactResponsibilityDescriptor] ([ContactResponsibilityDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentContactAssociationContactResponsibility_ContactResponsibilityDescriptor]
ON [edfi].[StudentContactAssociationContactResponsibility] ([ContactResponsibilityDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentContactAssociationContactResponsibility] WITH CHECK ADD CONSTRAINT [FK_StudentContactAssociationContactResponsibility_StudentContactAssociation] FOREIGN KEY ([ContactUSI], [StudentUSI])
REFERENCES [edfi].[StudentContactAssociation] ([ContactUSI], [StudentUSI])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlan_GraduationPlan] FOREIGN KEY ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear])
REFERENCES [edfi].[GraduationPlan] ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlan_GraduationPlan]
ON [edfi].[StudentGraduationPlan] ([EducationOrganizationId] ASC, [GraduationPlanTypeDescriptorId] ASC, [GraduationSchoolYear] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlan_PlanDesignationDescriptor] FOREIGN KEY ([PlanDesignationDescriptorId])
REFERENCES [edfi].[PlanDesignationDescriptor] ([PlanDesignationDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlan_PlanDesignationDescriptor]
ON [edfi].[StudentGraduationPlan] ([PlanDesignationDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlan_SchoolYearType] FOREIGN KEY ([SchoolYear])
REFERENCES [edfi].[SchoolYearType] ([SchoolYear])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlan_SchoolYearType]
ON [edfi].[StudentGraduationPlan] ([SchoolYear] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlan_Student] FOREIGN KEY ([StudentUSI])
REFERENCES [edfi].[Student] ([StudentUSI])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanChoice] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanChoice_ChoiceStatusDescriptor] FOREIGN KEY ([ChoiceStatusDescriptorId])
REFERENCES [edfi].[ChoiceStatusDescriptor] ([ChoiceStatusDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanChoice_ChoiceStatusDescriptor]
ON [edfi].[StudentGraduationPlanChoice] ([ChoiceStatusDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanChoice] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanChoice_PlanChoiceTypeDescriptor] FOREIGN KEY ([PlanChoiceTypeDescriptorId])
REFERENCES [edfi].[PlanChoiceTypeDescriptor] ([PlanChoiceTypeDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanChoice_PlanChoiceTypeDescriptor]
ON [edfi].[StudentGraduationPlanChoice] ([PlanChoiceTypeDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanChoice] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanChoice_StudentGraduationPlan] FOREIGN KEY ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI])
REFERENCES [edfi].[StudentGraduationPlan] ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanGoal] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanGoal_PlanGoalTypeDescriptor] FOREIGN KEY ([PlanGoalTypeDescriptorId])
REFERENCES [edfi].[PlanGoalTypeDescriptor] ([PlanGoalTypeDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanGoal_PlanGoalTypeDescriptor]
ON [edfi].[StudentGraduationPlanGoal] ([PlanGoalTypeDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanGoal] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanGoal_StudentGraduationPlan] FOREIGN KEY ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI])
REFERENCES [edfi].[StudentGraduationPlan] ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanGoalAchievementPeriod] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanGoalAchievementPeriod_StudentGraduationPlanGoal] FOREIGN KEY ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI], [GoalIdentifier])
REFERENCES [edfi].[StudentGraduationPlanGoal] ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI], [GoalIdentifier])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeeting] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeeting_MeetingTypeDescriptor] FOREIGN KEY ([MeetingTypeDescriptorId])
REFERENCES [edfi].[MeetingTypeDescriptor] ([MeetingTypeDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanMeeting_MeetingTypeDescriptor]
ON [edfi].[StudentGraduationPlanMeeting] ([MeetingTypeDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeeting] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeeting_StudentGraduationPlan] FOREIGN KEY ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI])
REFERENCES [edfi].[StudentGraduationPlan] ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeetingParticipant] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeetingParticipant_Contact] FOREIGN KEY ([ContactUSI])
REFERENCES [edfi].[Contact] ([ContactUSI])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanMeetingParticipant_Contact]
ON [edfi].[StudentGraduationPlanMeetingParticipant] ([ContactUSI] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeetingParticipant] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeetingParticipant_ParticipantTypeDescriptor] FOREIGN KEY ([ParticipantTypeDescriptorId])
REFERENCES [edfi].[ParticipantTypeDescriptor] ([ParticipantTypeDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanMeetingParticipant_ParticipantTypeDescriptor]
ON [edfi].[StudentGraduationPlanMeetingParticipant] ([ParticipantTypeDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeetingParticipant] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeetingParticipant_ParticipationMethodDescriptor] FOREIGN KEY ([ParticipationMethodDescriptorId])
REFERENCES [edfi].[ParticipationMethodDescriptor] ([ParticipationMethodDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanMeetingParticipant_ParticipationMethodDescriptor]
ON [edfi].[StudentGraduationPlanMeetingParticipant] ([ParticipationMethodDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeetingParticipant] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeetingParticipant_Staff] FOREIGN KEY ([StaffUSI])
REFERENCES [edfi].[Staff] ([StaffUSI])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentGraduationPlanMeetingParticipant_Staff]
ON [edfi].[StudentGraduationPlanMeetingParticipant] ([StaffUSI] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlanMeetingParticipant] WITH CHECK ADD CONSTRAINT [FK_StudentGraduationPlanMeetingParticipant_StudentGraduationPlanMeeting] FOREIGN KEY ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI], [MeetingDate], [MeetingTypeDescriptorId])
REFERENCES [edfi].[StudentGraduationPlanMeeting] ([EducationOrganizationId], [GraduationPlanTypeDescriptorId], [GraduationSchoolYear], [PlanBeginDate], [SchoolYear], [StudentUSI], [MeetingDate], [MeetingTypeDescriptorId])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] WITH CHECK ADD CONSTRAINT [FK_StudentIEPResponsibleContactAssociation_Contact] FOREIGN KEY ([ContactUSI])
REFERENCES [edfi].[Contact] ([ContactUSI])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentIEPResponsibleContactAssociation_Contact]
ON [edfi].[StudentIEPResponsibleContactAssociation] ([ContactUSI] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] WITH CHECK ADD CONSTRAINT [FK_StudentIEPResponsibleContactAssociation_ContactResponsibilityDescriptor] FOREIGN KEY ([ContactResponsibilityDescriptorId])
REFERENCES [edfi].[ContactResponsibilityDescriptor] ([ContactResponsibilityDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentIEPResponsibleContactAssociation_ContactResponsibilityDescriptor]
ON [edfi].[StudentIEPResponsibleContactAssociation] ([ContactResponsibilityDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] WITH CHECK ADD CONSTRAINT [FK_StudentIEPResponsibleContactAssociation_StudentIEP] FOREIGN KEY ([EducationOrganizationId], [IEPFinalizedDate], [StudentIEPIdentifier], [StudentUSI])
REFERENCES [edfi].[StudentIEP] ([EducationOrganizationId], [IEPFinalizedDate], [StudentIEPIdentifier], [StudentUSI])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentIEPResponsibleContactAssociation_StudentIEP]
ON [edfi].[StudentIEPResponsibleContactAssociation] ([EducationOrganizationId] ASC, [IEPFinalizedDate] ASC, [StudentIEPIdentifier] ASC, [StudentUSI] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] WITH CHECK ADD CONSTRAINT [FK_StudentSpecialEducationProgramAssociationResponsibleContact_Contact] FOREIGN KEY ([ContactUSI])
REFERENCES [edfi].[Contact] ([ContactUSI])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentSpecialEducationProgramAssociationResponsibleContact_Contact]
ON [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] ([ContactUSI] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] WITH CHECK ADD CONSTRAINT [FK_StudentSpecialEducationProgramAssociationResponsibleContact_ContactResponsibilityDescriptor] FOREIGN KEY ([ContactResponsibilityDescriptorId])
REFERENCES [edfi].[ContactResponsibilityDescriptor] ([ContactResponsibilityDescriptorId])
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE NONCLUSTERED INDEX [FK_StudentSpecialEducationProgramAssociationResponsibleContact_ContactResponsibilityDescriptor]
ON [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] ([ContactResponsibilityDescriptorId] ASC)
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] WITH CHECK ADD CONSTRAINT [FK_StudentSpecialEducationProgramAssociationResponsibleContact_StudentSpecialEducationProgramAssociation] FOREIGN KEY ([BeginDate], [EducationOrganizationId], [ProgramEducationOrganizationId], [ProgramName], [ProgramTypeDescriptorId], [StudentUSI])
REFERENCES [edfi].[StudentSpecialEducationProgramAssociation] ([BeginDate], [EducationOrganizationId], [ProgramEducationOrganizationId], [ProgramName], [ProgramTypeDescriptorId], [StudentUSI])
ON DELETE CASCADE
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 0040-IdColumnUniqueIndexes
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'edfi.StudentGraduationPlan') AND name = N'UX_StudentGraduationPlan_Id')
CREATE UNIQUE NONCLUSTERED INDEX UX_StudentGraduationPlan_Id ON [edfi].[StudentGraduationPlan]
(Id) WITH (PAD_INDEX = ON, FILLFACTOR = 75, STATISTICS_NORECOMPUTE = OFF) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'edfi.StudentIEPResponsibleContactAssociation') AND name = N'UX_StudentIEPResponsibleContactAssociation_Id')
CREATE UNIQUE NONCLUSTERED INDEX UX_StudentIEPResponsibleContactAssociation_Id ON [edfi].[StudentIEPResponsibleContactAssociation]
(Id) WITH (PAD_INDEX = ON, FILLFACTOR = 75, STATISTICS_NORECOMPUTE = OFF) ON [PRIMARY]
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 0050-ExtendedProperties
-- Extended Properties [edfi].[ChoiceStatusDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The status of a plan choice, such as selected, recommended, or completed.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ChoiceStatusDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ChoiceStatusDescriptor', @level2type=N'COLUMN', @level2name=N'ChoiceStatusDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[ContactResponsibilityDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Defines the type of responsibility a contact has for a specific student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ContactResponsibilityDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ContactResponsibilityDescriptor', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[MeetingTypeDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The purpose of a meeting held about a student graduation plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'MeetingTypeDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'MeetingTypeDescriptor', @level2type=N'COLUMN', @level2name=N'MeetingTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[ParticipantTypeDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The role of a person who took part in a graduation plan meeting.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ParticipantTypeDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ParticipantTypeDescriptor', @level2type=N'COLUMN', @level2name=N'ParticipantTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[ParticipationMethodDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'How a participant took part in a graduation plan meeting.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ParticipationMethodDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'ParticipationMethodDescriptor', @level2type=N'COLUMN', @level2name=N'ParticipationMethodDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[PlanChoiceTypeDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The kind of selection recorded in a graduation plan, such as a career cluster, major, or post-secondary plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'PlanChoiceTypeDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'PlanChoiceTypeDescriptor', @level2type=N'COLUMN', @level2name=N'PlanChoiceTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[PlanDesignationDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Whether a student graduation plan is the student''s primary plan or an alternative plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'PlanDesignationDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'PlanDesignationDescriptor', @level2type=N'COLUMN', @level2name=N'PlanDesignationDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[PlanGoalTypeDescriptor] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The category of a goal in a graduation plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'PlanGoalTypeDescriptor'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'PlanGoalTypeDescriptor', @level2type=N'COLUMN', @level2name=N'PlanGoalTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentContactAssociationContactResponsibility] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Defines the type of responsibility a contact has for a specific student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentContactAssociationContactResponsibility'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a contact.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentContactAssociationContactResponsibility', @level2type=N'COLUMN', @level2name=N'ContactUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentContactAssociationContactResponsibility', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Defines the type of responsibility a contact has for a specific student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentContactAssociationContactResponsibility', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentGraduationPlan] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'This entity links a student to a GraduationPlan and records the student’s plan for a school year, including its designation, effective dates, finalization, narrative, meetings, choices, and goals.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of academic plan the student is following for graduation.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'GraduationPlanTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year the student is expected to graduate.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'GraduationSchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'PlanBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year in which the plan is active.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'SchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan was finalized. A plan without a FinalizedDate is not yet final.Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'FinalizedDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Whether this is the student''s Primary or an Alternative plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'PlanDesignationDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Last date on which the plan is active (inclusive). When a plan is amended, the prior record is ended by setting its PlanEndDate to the day before the new record''s PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'PlanEndDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Human-readable name of the plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'PlanName'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Free-text narrative for the plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlan', @level2type=N'COLUMN', @level2name=N'PlanNarrative'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentGraduationPlanChoice] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Structured selections in the plan; at least one is required.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of academic plan the student is following for graduation.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'GraduationPlanTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year the student is expected to graduate.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'GraduationSchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'PlanBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year in which the plan is active.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'SchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The selected or recommended value (e.g., Health Science, Sports Medicine, Four-Year College).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'PlanChoiceName'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Kind of choice (Career Cluster, Major, Post-secondary Plan, Academy, …).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'PlanChoiceTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The status of the choice (e.g., selected, recommended, completed).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanChoice', @level2type=N'COLUMN', @level2name=N'ChoiceStatusDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentGraduationPlanGoal] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Student goal statements.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of academic plan the student is following for graduation.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'GraduationPlanTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year the student is expected to graduate.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'GraduationSchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'PlanBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year in which the plan is active.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'SchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Identifier for the goal within the plan. Allows more than one goal of the same type.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'GoalIdentifier'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The goal statement (e.g., Veterinarian).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'GoalDetails'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Career, academic, or post-secondary goal.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoal', @level2type=N'COLUMN', @level2name=N'PlanGoalTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentGraduationPlanGoalAchievementPeriod] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The time period for which the goal is applicable or effective, with BeginDate (required) and EndDate (optional).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of academic plan the student is following for graduation.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'GraduationPlanTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year the student is expected to graduate.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'GraduationSchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'PlanBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year in which the plan is active.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'SchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Identifier for the goal within the plan. Allows more than one goal of the same type.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'GoalIdentifier'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'BeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanGoalAchievementPeriod', @level2type=N'COLUMN', @level2name=N'EndDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentGraduationPlanMeeting] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Meetings about the plan.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of academic plan the student is following for graduation.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'GraduationPlanTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year the student is expected to graduate.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'GraduationSchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'PlanBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year in which the plan is active.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'SchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the meeting occurred.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'MeetingDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Type of meeting (initial planning, review, amendment, finalization).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'MeetingTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Narrative notes about the meeting.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeeting', @level2type=N'COLUMN', @level2name=N'MeetingNarrative'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentGraduationPlanMeetingParticipant] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Who took part in the meeting.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of academic plan the student is following for graduation.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'GraduationPlanTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year the student is expected to graduate.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'GraduationSchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'PlanBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The school year in which the plan is active.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'SchoolYear'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Date the meeting occurred.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'MeetingDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Type of meeting (initial planning, review, amendment, finalization).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'MeetingTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Role of the participant (e.g., Parent/Step-Parent/Guardian, Other Representative, Counselor, Student).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'ParticipantTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a contact.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'ContactUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'How the participant took part in the meeting (e.g., In Person, Phone, Video Conference).', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'ParticipationMethodDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a staff.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentGraduationPlanMeetingParticipant', @level2type=N'COLUMN', @level2name=N'StaffUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentIEPResponsibleContactAssociation] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'EARLY ACCESS: This association relates a contact to a student''s Individualized Education Program (IEP) and identifies the responsibility the contact has for the student, effective beginning on a specific date.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The date on which the specific contact responsibility for the student IEP becomes effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Defines the type of responsibility a contact has for a specific student IEP. Examples include: IDEA Parent', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a contact.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'ContactUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'IEPFinalizedDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique identifier assigned by the provider or source system of IEP services.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'StudentIEPIdentifier'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The date on which the specific contact responsibility for the student IEP ends. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentIEPResponsibleContactAssociation', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityEndDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- Extended Properties [edfi].[StudentSpecialEducationProgramAssociationResponsibleContact] --
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Identifies a contact’s responsibility to the student in the special education program, effective as of the begin date.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'BeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'EducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The identifier assigned to an education organization.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ProgramEducationOrganizationId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ProgramName'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The type of program.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ProgramTypeDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'StudentUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The date on which the specific contact responsibility for the student becomes effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityBeginDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Defines the type of responsibility a contact has for a specific student.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityDescriptorId'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A unique alphanumeric code assigned to a contact.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ContactUSI'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'The date on which the specific contact responsibility for the student ends. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'StudentSpecialEducationProgramAssociationResponsibleContact', @level2type=N'COLUMN', @level2name=N'ContactResponsibilityEndDate'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'A decimal response to the question.', @level0type=N'SCHEMA', @level0name=N'edfi', @level1type=N'TABLE', @level1name=N'SurveyQuestionResponseValue', @level2type=N'COLUMN', @level2name=N'DecimalResponse'
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 1410-CreateIndex-EdOrgIdsRelationship-AuthPerformance
IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentGraduationPlan_EducationOrganizationId' AND object_id = OBJECT_ID('edfi.StudentGraduationPlan'))
BEGIN
    CREATE INDEX IX_StudentGraduationPlan_EducationOrganizationId ON [edfi].[StudentGraduationPlan](EducationOrganizationId) INCLUDE (Id)
END;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId' AND object_id = OBJECT_ID('edfi.StudentIEPResponsibleContactAssociation'))
BEGIN
    CREATE INDEX IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON [edfi].[StudentIEPResponsibleContactAssociation](EducationOrganizationId) INCLUDE (Id)
END;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 1460-AggregateIdColumns
CREATE SEQUENCE [edfi].[StudentGraduationPlan_AggSeq] START WITH -2147483648 INCREMENT BY 1;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentGraduationPlan] ADD AggregateId int NOT NULL DEFAULT NEXT VALUE FOR [edfi].[StudentGraduationPlan_AggSeq], AggregateData varbinary(8000);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE INDEX [IX_StudentGraduationPlan_AggregateId] ON [edfi].[StudentGraduationPlan] (AggregateId);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE SEQUENCE [edfi].[StudentIEPResponsibleContactAssociation_AggSeq] START WITH -2147483648 INCREMENT BY 1;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD AggregateId int NOT NULL DEFAULT NEXT VALUE FOR [edfi].[StudentIEPResponsibleContactAssociation_AggSeq], AggregateData varbinary(8000);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE INDEX [IX_StudentIEPResponsibleContactAssociation_AggregateId] ON [edfi].[StudentIEPResponsibleContactAssociation] (AggregateId);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 1465-UpdateIndex-EdOrgIdsRelationship-AuthPerformance
DROP INDEX IF EXISTS IX_StudentGraduationPlan_EducationOrganizationId ON [edfi].[StudentGraduationPlan];
CREATE INDEX IX_StudentGraduationPlan_EducationOrganizationId ON [edfi].[StudentGraduationPlan](EducationOrganizationId) INCLUDE (AggregateId);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentGraduationPlan_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentGraduationPlan'))
BEGIN
    CREATE INDEX IX_StudentGraduationPlan_StudentUSI ON [edfi].[StudentGraduationPlan](StudentUSI) INCLUDE (AggregateId)
END;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

DROP INDEX IF EXISTS IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON [edfi].[StudentIEPResponsibleContactAssociation];
CREATE INDEX IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON [edfi].[StudentIEPResponsibleContactAssociation](EducationOrganizationId) INCLUDE (AggregateId);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPResponsibleContactAssociation_ContactUSI' AND object_id = OBJECT_ID('edfi.StudentIEPResponsibleContactAssociation'))
BEGIN
    CREATE INDEX IX_StudentIEPResponsibleContactAssociation_ContactUSI ON [edfi].[StudentIEPResponsibleContactAssociation](ContactUSI) INCLUDE (AggregateId)
END;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

IF NOT EXISTS(SELECT * FROM sys.indexes WHERE name='IX_StudentIEPResponsibleContactAssociation_StudentUSI' AND object_id = OBJECT_ID('edfi.StudentIEPResponsibleContactAssociation'))
BEGIN
    CREATE INDEX IX_StudentIEPResponsibleContactAssociation_StudentUSI ON [edfi].[StudentIEPResponsibleContactAssociation](StudentUSI) INCLUDE (AggregateId)
END;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- 1540-UpdateEdFiStandardVersionTo62
IF object_id('util.GetEdFiStandardVersion', 'FN') IS NOT NULL
BEGIN
    DROP FUNCTION util.GetEdFiStandardVersion;
END
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

CREATE FUNCTION util.GetEdFiStandardVersion()
RETURNS VARCHAR(60)
AS
BEGIN
    RETURN '6.2'
END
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
        AND ScriptName NOT LIKE '%.Structure.Ods.Changes.%' AND ScriptName NOT LIKE '%.Structure.Ods.RecordOwnership.%'
) n
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[DeployJournal] j WHERE j.ScriptName = n.ScriptName);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

INSERT INTO [dbo].[DeployJournal] ([ScriptName], [Applied])
VALUES (N'EdFi.Ods.Standard.Standard.6.2.0.Artifacts.MsSql.Structure.Ods.1540-UpdateEdFiStandardVersionTo62.sql', GETDATE());
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

COMMIT TRANSACTION;
PRINT N'Update complete.';
GO

IF EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.Changes.%')
    PRINT N'This ODS has the Change Queries objects. Run [ODS-002] 7.3.3 ChangeQueries.sql next.';
GO

IF EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.RecordOwnership.%')
    PRINT N'This ODS has the Record Ownership objects. Run [ODS-003] 7.3.3 RecordOwnership.sql next.';
GO

SET NOEXEC OFF;
GO
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
GO
