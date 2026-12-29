-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds the values of the descriptors that are new in Data Standard 6.2. Values that already exist are skipped.

SET NOEXEC OFF;
GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO

PRINT N'Adding 7.3.3 descriptors';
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

-- If a statement fails, the transaction is rolled back and the rest of the script is skipped.
BEGIN TRANSACTION;
GO

-- ChoiceStatusDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/ChoiceStatusDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.ChoiceStatusDescriptor'
FROM (VALUES
    (N'Completed', N'Completed', N'The student has completed the choice.'),
    (N'Declined', N'Declined', N'The student has declined the choice.'),
    (N'Recommended', N'Recommended', N'The choice was recommended to the student but has not been selected.'),
    (N'Selected', N'Selected', N'The student has selected the choice.'),
    (N'Undecided', N'Undecided', N'The student has not yet decided on the choice.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/ChoiceStatusDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[ChoiceStatusDescriptor] ([ChoiceStatusDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/ChoiceStatusDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[ChoiceStatusDescriptor] x WHERE x.[ChoiceStatusDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- ContactResponsibilityDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/ContactResponsibilityDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.ContactResponsibilityDescriptor'
FROM (VALUES
    (N'Attendance', N'Attendance', N'The contact is to be invited to and participate in the student''s attendance and related meetings.'),
    (N'Bus-route responsibilities', N'Bus-route responsibilities', N'The contact is responsible for Bus route information transporting the student to and from school or program services.'),
    (N'IDEA Parent', N'IDEA Parent', N'The contact who acts as the parent under IDEA and is responsible for participating in decisions about the student''s IEP, including consenting to evaluations, services, and placement.'),
    (N'Mailing', N'Mailing', N'The contact responsible for the purposes of sending and receiving correspondence, documents, or other items requiring a mailing address.'),
    (N'Nurse-Related Contact', N'Nurse-Related Contact', N'The contact is to be notified in the event of a medical emergency involving the student.'),
    (N'Texting', N'Texting', N'The contact responsible for the purposes of sending and receiving text messages related to the student.'),
    (N'Transportation', N'Transportation', N'The contact is authorized to pick up the student from school or program activities.'),
    (N'Other program-specific responsibilities', N'Other program-specific responsibilities', N'Other')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/ContactResponsibilityDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[ContactResponsibilityDescriptor] ([ContactResponsibilityDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/ContactResponsibilityDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[ContactResponsibilityDescriptor] x WHERE x.[ContactResponsibilityDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- MeetingTypeDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/MeetingTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.MeetingTypeDescriptor'
FROM (VALUES
    (N'Initial Planning Meeting', N'Initial Planning Meeting', N'A meeting held to develop the student''s graduation plan for the first time.'),
    (N'Plan Amendment Meeting', N'Plan Amendment Meeting', N'A meeting held to change an existing graduation plan.'),
    (N'Plan Finalization Meeting', N'Plan Finalization Meeting', N'A meeting held to finalize the student''s graduation plan.'),
    (N'Plan Review Meeting', N'Plan Review Meeting', N'A meeting held to review the student''s graduation plan and progress toward it.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/MeetingTypeDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[MeetingTypeDescriptor] ([MeetingTypeDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/MeetingTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[MeetingTypeDescriptor] x WHERE x.[MeetingTypeDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- ParticipantTypeDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/ParticipantTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.ParticipantTypeDescriptor'
FROM (VALUES
    (N'Administrator', N'Administrator', N'A school or district administrator who took part in the meeting.'),
    (N'Counselor', N'Counselor', N'A school counselor who took part in the meeting.'),
    (N'Father', N'Father', N'The student''s father, who took part in the meeting.'),
    (N'Mother', N'Mother', N'The student''s mother, who took part in the meeting.'),
    (N'Other Representative', N'Other Representative', N'A person other than a parent or guardian who represented the student in the meeting.'),
    (N'Parent/Step-Parent/Guardian', N'Parent/Step-Parent/Guardian', N'A parent, step-parent, or legal guardian of the student who took part in the meeting.'),
    (N'Student', N'Student', N'The student the graduation plan is for.'),
    (N'Teacher', N'Teacher', N'A teacher who took part in the meeting.'),
    (N'Other', N'Other', N'Other')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/ParticipantTypeDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[ParticipantTypeDescriptor] ([ParticipantTypeDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/ParticipantTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[ParticipantTypeDescriptor] x WHERE x.[ParticipantTypeDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- ParticipationMethodDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/ParticipationMethodDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.ParticipationMethodDescriptor'
FROM (VALUES
    (N'Email', N'Email', N'The participant took part by email.'),
    (N'In Person', N'In Person', N'The participant attended the meeting in person.'),
    (N'Online', N'Online', N'The participant took part online, without a live video connection.'),
    (N'Telephone', N'Telephone', N'The participant took part by telephone.'),
    (N'Video Conference', N'Video Conference', N'The participant took part by live video conference.'),
    (N'Other', N'Other', N'Other')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/ParticipationMethodDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[ParticipationMethodDescriptor] ([ParticipationMethodDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/ParticipationMethodDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[ParticipationMethodDescriptor] x WHERE x.[ParticipationMethodDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- PlanChoiceTypeDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/PlanChoiceTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.PlanChoiceTypeDescriptor'
FROM (VALUES
    (N'Academy', N'Academy', N'A school academy or small learning community the student chose.'),
    (N'Career Cluster', N'Career Cluster', N'A broad group of related occupations and industries, such as Health Science.'),
    (N'CTE Plan', N'CTE Plan', N'A career and technical education program of study.'),
    (N'Local Opportunity', N'Local Opportunity', N'A program or opportunity offered by the local school or district.'),
    (N'Major', N'Major', N'A focused area of study within a career cluster, such as Sports Medicine.'),
    (N'Postsecondary Plan', N'Postsecondary Plan', N'What the student plans to do after high school, such as attend a four-year college.'),
    (N'Scholarship', N'Scholarship', N'A scholarship the student plans to pursue.'),
    (N'Seal', N'Seal', N'A diploma seal or endorsement the student plans to earn.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/PlanChoiceTypeDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[PlanChoiceTypeDescriptor] ([PlanChoiceTypeDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/PlanChoiceTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[PlanChoiceTypeDescriptor] x WHERE x.[PlanChoiceTypeDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- PlanDesignationDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/PlanDesignationDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.PlanDesignationDescriptor'
FROM (VALUES
    (N'Alternative', N'Alternative', N'An alternative graduation plan that the student may follow instead of the primary plan.'),
    (N'Primary', N'Primary', N'The graduation plan the student is primarily following.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/PlanDesignationDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[PlanDesignationDescriptor] ([PlanDesignationDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/PlanDesignationDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[PlanDesignationDescriptor] x WHERE x.[PlanDesignationDescriptorId] = d.[DescriptorId]);
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

-- PlanGoalTypeDescriptor
INSERT INTO [edfi].[Descriptor] ([Namespace], [CodeValue], [ShortDescription], [Description], [Discriminator])
SELECT N'uri://ed-fi.org/PlanGoalTypeDescriptor', v.CodeValue, v.ShortDescription, v.Description, N'edfi.PlanGoalTypeDescriptor'
FROM (VALUES
    (N'Academic Goal', N'Academic Goal', N'A goal related to the student''s academic achievement.'),
    (N'Career Goal', N'Career Goal', N'A goal related to the student''s future career, such as Veterinarian.'),
    (N'Postsecondary Goal', N'Postsecondary Goal', N'A goal related to what the student plans to do after high school.')
) v (CodeValue, ShortDescription, Description)
WHERE NOT EXISTS (SELECT 1 FROM [edfi].[Descriptor] d WHERE d.[Namespace] = N'uri://ed-fi.org/PlanGoalTypeDescriptor' AND d.[CodeValue] = v.CodeValue);

INSERT INTO [edfi].[PlanGoalTypeDescriptor] ([PlanGoalTypeDescriptorId])
SELECT d.[DescriptorId]
FROM [edfi].[Descriptor] d
WHERE d.[Namespace] = N'uri://ed-fi.org/PlanGoalTypeDescriptor'
    AND NOT EXISTS (SELECT 1 FROM [edfi].[PlanGoalTypeDescriptor] x WHERE x.[PlanGoalTypeDescriptorId] = d.[DescriptorId]);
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
