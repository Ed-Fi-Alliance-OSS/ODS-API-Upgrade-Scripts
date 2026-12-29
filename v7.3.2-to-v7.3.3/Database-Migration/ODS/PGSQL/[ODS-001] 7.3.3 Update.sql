-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Upgrades an ODS from Data Standard 6.1 to 6.2.

-- If a statement fails, nothing is changed.
SET client_encoding = 'UTF8';
BEGIN;
SET LOCAL client_min_messages = warning;

DO $$
BEGIN
    IF to_regprocedure('util.getedfistandardversion()') IS NULL THEN
        RAISE EXCEPTION 'This is not an Ed-Fi ODS database. Nothing was changed.';
    END IF;
    IF util.GetEdFiStandardVersion() IS DISTINCT FROM '6.1' THEN
        RAISE EXCEPTION 'This script upgrades an ODS with Data Standard 6.1. The version of this ODS is different. Nothing was changed.';
    END IF;
END
$$;

-- 0020-Tables
CREATE TABLE edfi.ChoiceStatusDescriptor (
    ChoiceStatusDescriptorId INT NOT NULL,
    CONSTRAINT ChoiceStatusDescriptor_PK PRIMARY KEY (ChoiceStatusDescriptorId)
);
CREATE TABLE edfi.ContactResponsibilityDescriptor (
    ContactResponsibilityDescriptorId INT NOT NULL,
    CONSTRAINT ContactResponsibilityDescriptor_PK PRIMARY KEY (ContactResponsibilityDescriptorId)
);
CREATE TABLE edfi.MeetingTypeDescriptor (
    MeetingTypeDescriptorId INT NOT NULL,
    CONSTRAINT MeetingTypeDescriptor_PK PRIMARY KEY (MeetingTypeDescriptorId)
);
CREATE TABLE edfi.ParticipantTypeDescriptor (
    ParticipantTypeDescriptorId INT NOT NULL,
    CONSTRAINT ParticipantTypeDescriptor_PK PRIMARY KEY (ParticipantTypeDescriptorId)
);
CREATE TABLE edfi.ParticipationMethodDescriptor (
    ParticipationMethodDescriptorId INT NOT NULL,
    CONSTRAINT ParticipationMethodDescriptor_PK PRIMARY KEY (ParticipationMethodDescriptorId)
);
CREATE TABLE edfi.PlanChoiceTypeDescriptor (
    PlanChoiceTypeDescriptorId INT NOT NULL,
    CONSTRAINT PlanChoiceTypeDescriptor_PK PRIMARY KEY (PlanChoiceTypeDescriptorId)
);
CREATE TABLE edfi.PlanDesignationDescriptor (
    PlanDesignationDescriptorId INT NOT NULL,
    CONSTRAINT PlanDesignationDescriptor_PK PRIMARY KEY (PlanDesignationDescriptorId)
);
CREATE TABLE edfi.PlanGoalTypeDescriptor (
    PlanGoalTypeDescriptorId INT NOT NULL,
    CONSTRAINT PlanGoalTypeDescriptor_PK PRIMARY KEY (PlanGoalTypeDescriptorId)
);
CREATE TABLE edfi.StudentContactAssociationContactResponsibility (
    ContactUSI INT NOT NULL,
    StudentUSI INT NOT NULL,
    ContactResponsibilityDescriptorId INT NOT NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentContactAssociationContactResponsibility_PK PRIMARY KEY (ContactUSI, StudentUSI, ContactResponsibilityDescriptorId)
);
ALTER TABLE edfi.StudentContactAssociationContactResponsibility ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentGraduationPlan (
    EducationOrganizationId BIGINT NOT NULL,
    GraduationPlanTypeDescriptorId INT NOT NULL,
    GraduationSchoolYear SMALLINT NOT NULL,
    PlanBeginDate DATE NOT NULL,
    SchoolYear SMALLINT NOT NULL,
    StudentUSI INT NOT NULL,
    FinalizedDate DATE NULL,
    PlanDesignationDescriptorId INT NOT NULL,
    PlanEndDate DATE NULL,
    PlanName VARCHAR(120) NOT NULL,
    PlanNarrative VARCHAR(2048) NULL,
    Discriminator VARCHAR(128) NULL,
    CreateDate TIMESTAMP NOT NULL,
    LastModifiedDate TIMESTAMP NOT NULL,
    Id UUID NOT NULL,
    CONSTRAINT StudentGraduationPlan_PK PRIMARY KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
);
ALTER TABLE edfi.StudentGraduationPlan ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
ALTER TABLE edfi.StudentGraduationPlan ALTER COLUMN Id SET DEFAULT gen_random_uuid();
ALTER TABLE edfi.StudentGraduationPlan ALTER COLUMN LastModifiedDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentGraduationPlanChoice (
    EducationOrganizationId BIGINT NOT NULL,
    GraduationPlanTypeDescriptorId INT NOT NULL,
    GraduationSchoolYear SMALLINT NOT NULL,
    PlanBeginDate DATE NOT NULL,
    SchoolYear SMALLINT NOT NULL,
    StudentUSI INT NOT NULL,
    PlanChoiceName VARCHAR(120) NOT NULL,
    PlanChoiceTypeDescriptorId INT NOT NULL,
    ChoiceStatusDescriptorId INT NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentGraduationPlanChoice_PK PRIMARY KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, PlanChoiceName, PlanChoiceTypeDescriptorId)
);
ALTER TABLE edfi.StudentGraduationPlanChoice ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentGraduationPlanGoal (
    EducationOrganizationId BIGINT NOT NULL,
    GraduationPlanTypeDescriptorId INT NOT NULL,
    GraduationSchoolYear SMALLINT NOT NULL,
    PlanBeginDate DATE NOT NULL,
    SchoolYear SMALLINT NOT NULL,
    StudentUSI INT NOT NULL,
    GoalIdentifier VARCHAR(120) NOT NULL,
    GoalDetails VARCHAR(2048) NOT NULL,
    PlanGoalTypeDescriptorId INT NOT NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentGraduationPlanGoal_PK PRIMARY KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, GoalIdentifier)
);
ALTER TABLE edfi.StudentGraduationPlanGoal ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentGraduationPlanGoalAchievementPeriod (
    EducationOrganizationId BIGINT NOT NULL,
    GraduationPlanTypeDescriptorId INT NOT NULL,
    GraduationSchoolYear SMALLINT NOT NULL,
    PlanBeginDate DATE NOT NULL,
    SchoolYear SMALLINT NOT NULL,
    StudentUSI INT NOT NULL,
    GoalIdentifier VARCHAR(120) NOT NULL,
    BeginDate DATE NOT NULL,
    EndDate DATE NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentGraduationPlanGoalAchievementPeriod_PK PRIMARY KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, GoalIdentifier)
);
ALTER TABLE edfi.StudentGraduationPlanGoalAchievementPeriod ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentGraduationPlanMeeting (
    EducationOrganizationId BIGINT NOT NULL,
    GraduationPlanTypeDescriptorId INT NOT NULL,
    GraduationSchoolYear SMALLINT NOT NULL,
    PlanBeginDate DATE NOT NULL,
    SchoolYear SMALLINT NOT NULL,
    StudentUSI INT NOT NULL,
    MeetingDate DATE NOT NULL,
    MeetingTypeDescriptorId INT NOT NULL,
    MeetingNarrative VARCHAR(2048) NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentGraduationPlanMeeting_PK PRIMARY KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, MeetingDate, MeetingTypeDescriptorId)
);
ALTER TABLE edfi.StudentGraduationPlanMeeting ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentGraduationPlanMeetingParticipant (
    EducationOrganizationId BIGINT NOT NULL,
    GraduationPlanTypeDescriptorId INT NOT NULL,
    GraduationSchoolYear SMALLINT NOT NULL,
    PlanBeginDate DATE NOT NULL,
    SchoolYear SMALLINT NOT NULL,
    StudentUSI INT NOT NULL,
    MeetingDate DATE NOT NULL,
    MeetingTypeDescriptorId INT NOT NULL,
    ParticipantTypeDescriptorId INT NOT NULL,
    ContactUSI INT NULL,
    ParticipationMethodDescriptorId INT NULL,
    StaffUSI INT NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentGraduationPlanMeetingParticipant_PK PRIMARY KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, MeetingDate, MeetingTypeDescriptorId, ParticipantTypeDescriptorId)
);
ALTER TABLE edfi.StudentGraduationPlanMeetingParticipant ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentIEPResponsibleContactAssociation (
    ContactResponsibilityBeginDate DATE NOT NULL,
    ContactResponsibilityDescriptorId INT NOT NULL,
    ContactUSI INT NOT NULL,
    EducationOrganizationId BIGINT NOT NULL,
    IEPFinalizedDate DATE NOT NULL,
    StudentIEPIdentifier VARCHAR(120) NOT NULL,
    StudentUSI INT NOT NULL,
    ContactResponsibilityEndDate DATE NULL,
    Discriminator VARCHAR(128) NULL,
    CreateDate TIMESTAMP NOT NULL,
    LastModifiedDate TIMESTAMP NOT NULL,
    Id UUID NOT NULL,
    CONSTRAINT StudentIEPResponsibleContactAssociation_PK PRIMARY KEY (ContactResponsibilityBeginDate, ContactResponsibilityDescriptorId, ContactUSI, EducationOrganizationId, IEPFinalizedDate, StudentIEPIdentifier, StudentUSI)
);
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ALTER COLUMN Id SET DEFAULT gen_random_uuid();
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ALTER COLUMN LastModifiedDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
CREATE TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact (
    BeginDate DATE NOT NULL,
    EducationOrganizationId BIGINT NOT NULL,
    ProgramEducationOrganizationId BIGINT NOT NULL,
    ProgramName VARCHAR(60) NOT NULL,
    ProgramTypeDescriptorId INT NOT NULL,
    StudentUSI INT NOT NULL,
    ContactResponsibilityBeginDate DATE NOT NULL,
    ContactResponsibilityDescriptorId INT NOT NULL,
    ContactUSI INT NOT NULL,
    ContactResponsibilityEndDate DATE NULL,
    CreateDate TIMESTAMP NOT NULL,
    CONSTRAINT StudentSpecialEducationProgramAssociationResponsibleContact_PK PRIMARY KEY (BeginDate, EducationOrganizationId, ProgramEducationOrganizationId, ProgramName, ProgramTypeDescriptorId, StudentUSI, ContactResponsibilityBeginDate, ContactResponsibilityDescriptorId, ContactUSI)
);
ALTER TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact ALTER COLUMN CreateDate SET DEFAULT current_timestamp AT TIME ZONE 'UTC';
ALTER TABLE edfi.SurveyQuestionResponseValue ADD COLUMN DecimalResponse DECIMAL(11, 4) NULL;

-- 0030-ForeignKeys
ALTER TABLE edfi.ChoiceStatusDescriptor ADD CONSTRAINT FK_9d65b3_Descriptor FOREIGN KEY (ChoiceStatusDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.ContactResponsibilityDescriptor ADD CONSTRAINT FK_64806a_Descriptor FOREIGN KEY (ContactResponsibilityDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.MeetingTypeDescriptor ADD CONSTRAINT FK_1fe17c_Descriptor FOREIGN KEY (MeetingTypeDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.ParticipantTypeDescriptor ADD CONSTRAINT FK_369650_Descriptor FOREIGN KEY (ParticipantTypeDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.ParticipationMethodDescriptor ADD CONSTRAINT FK_7cfe10_Descriptor FOREIGN KEY (ParticipationMethodDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.PlanChoiceTypeDescriptor ADD CONSTRAINT FK_508f1d_Descriptor FOREIGN KEY (PlanChoiceTypeDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.PlanDesignationDescriptor ADD CONSTRAINT FK_44b79e_Descriptor FOREIGN KEY (PlanDesignationDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.PlanGoalTypeDescriptor ADD CONSTRAINT FK_54b6de_Descriptor FOREIGN KEY (PlanGoalTypeDescriptorId)
REFERENCES edfi.Descriptor (DescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentContactAssociationContactResponsibility ADD CONSTRAINT FK_ec683a_ContactResponsibilityDescriptor FOREIGN KEY (ContactResponsibilityDescriptorId)
REFERENCES edfi.ContactResponsibilityDescriptor (ContactResponsibilityDescriptorId);
CREATE INDEX FK_ec683a_ContactResponsibilityDescriptor
ON edfi.StudentContactAssociationContactResponsibility (ContactResponsibilityDescriptorId ASC);
ALTER TABLE edfi.StudentContactAssociationContactResponsibility ADD CONSTRAINT FK_ec683a_StudentContactAssociation FOREIGN KEY (ContactUSI, StudentUSI)
REFERENCES edfi.StudentContactAssociation (ContactUSI, StudentUSI)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentGraduationPlan ADD CONSTRAINT FK_198f1e_GraduationPlan FOREIGN KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear)
REFERENCES edfi.GraduationPlan (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear);
CREATE INDEX FK_198f1e_GraduationPlan
ON edfi.StudentGraduationPlan (EducationOrganizationId ASC, GraduationPlanTypeDescriptorId ASC, GraduationSchoolYear ASC);
ALTER TABLE edfi.StudentGraduationPlan ADD CONSTRAINT FK_198f1e_PlanDesignationDescriptor FOREIGN KEY (PlanDesignationDescriptorId)
REFERENCES edfi.PlanDesignationDescriptor (PlanDesignationDescriptorId);
CREATE INDEX FK_198f1e_PlanDesignationDescriptor
ON edfi.StudentGraduationPlan (PlanDesignationDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlan ADD CONSTRAINT FK_198f1e_SchoolYearType FOREIGN KEY (SchoolYear)
REFERENCES edfi.SchoolYearType (SchoolYear);
CREATE INDEX FK_198f1e_SchoolYearType
ON edfi.StudentGraduationPlan (SchoolYear ASC);
ALTER TABLE edfi.StudentGraduationPlan ADD CONSTRAINT FK_198f1e_Student FOREIGN KEY (StudentUSI)
REFERENCES edfi.Student (StudentUSI);
ALTER TABLE edfi.StudentGraduationPlanChoice ADD CONSTRAINT FK_6ff75f_ChoiceStatusDescriptor FOREIGN KEY (ChoiceStatusDescriptorId)
REFERENCES edfi.ChoiceStatusDescriptor (ChoiceStatusDescriptorId);
CREATE INDEX FK_6ff75f_ChoiceStatusDescriptor
ON edfi.StudentGraduationPlanChoice (ChoiceStatusDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlanChoice ADD CONSTRAINT FK_6ff75f_PlanChoiceTypeDescriptor FOREIGN KEY (PlanChoiceTypeDescriptorId)
REFERENCES edfi.PlanChoiceTypeDescriptor (PlanChoiceTypeDescriptorId);
CREATE INDEX FK_6ff75f_PlanChoiceTypeDescriptor
ON edfi.StudentGraduationPlanChoice (PlanChoiceTypeDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlanChoice ADD CONSTRAINT FK_6ff75f_StudentGraduationPlan FOREIGN KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
REFERENCES edfi.StudentGraduationPlan (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentGraduationPlanGoal ADD CONSTRAINT FK_bd56d6_PlanGoalTypeDescriptor FOREIGN KEY (PlanGoalTypeDescriptorId)
REFERENCES edfi.PlanGoalTypeDescriptor (PlanGoalTypeDescriptorId);
CREATE INDEX FK_bd56d6_PlanGoalTypeDescriptor
ON edfi.StudentGraduationPlanGoal (PlanGoalTypeDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlanGoal ADD CONSTRAINT FK_bd56d6_StudentGraduationPlan FOREIGN KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
REFERENCES edfi.StudentGraduationPlan (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentGraduationPlanGoalAchievementPeriod ADD CONSTRAINT FK_dfeb41_StudentGraduationPlanGoal FOREIGN KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, GoalIdentifier)
REFERENCES edfi.StudentGraduationPlanGoal (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, GoalIdentifier)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentGraduationPlanMeeting ADD CONSTRAINT FK_da16c5_MeetingTypeDescriptor FOREIGN KEY (MeetingTypeDescriptorId)
REFERENCES edfi.MeetingTypeDescriptor (MeetingTypeDescriptorId);
CREATE INDEX FK_da16c5_MeetingTypeDescriptor
ON edfi.StudentGraduationPlanMeeting (MeetingTypeDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlanMeeting ADD CONSTRAINT FK_da16c5_StudentGraduationPlan FOREIGN KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
REFERENCES edfi.StudentGraduationPlan (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentGraduationPlanMeetingParticipant ADD CONSTRAINT FK_7bcb04_Contact FOREIGN KEY (ContactUSI)
REFERENCES edfi.Contact (ContactUSI);
CREATE INDEX FK_7bcb04_Contact
ON edfi.StudentGraduationPlanMeetingParticipant (ContactUSI ASC);
ALTER TABLE edfi.StudentGraduationPlanMeetingParticipant ADD CONSTRAINT FK_7bcb04_ParticipantTypeDescriptor FOREIGN KEY (ParticipantTypeDescriptorId)
REFERENCES edfi.ParticipantTypeDescriptor (ParticipantTypeDescriptorId);
CREATE INDEX FK_7bcb04_ParticipantTypeDescriptor
ON edfi.StudentGraduationPlanMeetingParticipant (ParticipantTypeDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlanMeetingParticipant ADD CONSTRAINT FK_7bcb04_ParticipationMethodDescriptor FOREIGN KEY (ParticipationMethodDescriptorId)
REFERENCES edfi.ParticipationMethodDescriptor (ParticipationMethodDescriptorId);
CREATE INDEX FK_7bcb04_ParticipationMethodDescriptor
ON edfi.StudentGraduationPlanMeetingParticipant (ParticipationMethodDescriptorId ASC);
ALTER TABLE edfi.StudentGraduationPlanMeetingParticipant ADD CONSTRAINT FK_7bcb04_Staff FOREIGN KEY (StaffUSI)
REFERENCES edfi.Staff (StaffUSI);
CREATE INDEX FK_7bcb04_Staff
ON edfi.StudentGraduationPlanMeetingParticipant (StaffUSI ASC);
ALTER TABLE edfi.StudentGraduationPlanMeetingParticipant ADD CONSTRAINT FK_7bcb04_StudentGraduationPlanMeeting FOREIGN KEY (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, MeetingDate, MeetingTypeDescriptorId)
REFERENCES edfi.StudentGraduationPlanMeeting (EducationOrganizationId, GraduationPlanTypeDescriptorId, GraduationSchoolYear, PlanBeginDate, SchoolYear, StudentUSI, MeetingDate, MeetingTypeDescriptorId)
ON DELETE CASCADE;
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ADD CONSTRAINT FK_56367c_Contact FOREIGN KEY (ContactUSI)
REFERENCES edfi.Contact (ContactUSI);
CREATE INDEX FK_56367c_Contact
ON edfi.StudentIEPResponsibleContactAssociation (ContactUSI ASC);
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ADD CONSTRAINT FK_56367c_ContactResponsibilityDescriptor FOREIGN KEY (ContactResponsibilityDescriptorId)
REFERENCES edfi.ContactResponsibilityDescriptor (ContactResponsibilityDescriptorId);
CREATE INDEX FK_56367c_ContactResponsibilityDescriptor
ON edfi.StudentIEPResponsibleContactAssociation (ContactResponsibilityDescriptorId ASC);
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ADD CONSTRAINT FK_56367c_StudentIEP FOREIGN KEY (EducationOrganizationId, IEPFinalizedDate, StudentIEPIdentifier, StudentUSI)
REFERENCES edfi.StudentIEP (EducationOrganizationId, IEPFinalizedDate, StudentIEPIdentifier, StudentUSI);
CREATE INDEX FK_56367c_StudentIEP
ON edfi.StudentIEPResponsibleContactAssociation (EducationOrganizationId ASC, IEPFinalizedDate ASC, StudentIEPIdentifier ASC, StudentUSI ASC);
ALTER TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact ADD CONSTRAINT FK_b8d1a7_Contact FOREIGN KEY (ContactUSI)
REFERENCES edfi.Contact (ContactUSI);
CREATE INDEX FK_b8d1a7_Contact
ON edfi.StudentSpecialEducationProgramAssociationResponsibleContact (ContactUSI ASC);
ALTER TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact ADD CONSTRAINT FK_b8d1a7_ContactResponsibilityDescriptor FOREIGN KEY (ContactResponsibilityDescriptorId)
REFERENCES edfi.ContactResponsibilityDescriptor (ContactResponsibilityDescriptorId);
CREATE INDEX FK_b8d1a7_ContactResponsibilityDescriptor
ON edfi.StudentSpecialEducationProgramAssociationResponsibleContact (ContactResponsibilityDescriptorId ASC);
ALTER TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact ADD CONSTRAINT FK_b8d1a7_StudentSpecialEducationProgramAssociation FOREIGN KEY (BeginDate, EducationOrganizationId, ProgramEducationOrganizationId, ProgramName, ProgramTypeDescriptorId, StudentUSI)
REFERENCES edfi.StudentSpecialEducationProgramAssociation (BeginDate, EducationOrganizationId, ProgramEducationOrganizationId, ProgramName, ProgramTypeDescriptorId, StudentUSI)
ON DELETE CASCADE;

-- 0040-IdColumnUniqueIndexes
CREATE UNIQUE INDEX IF NOT EXISTS UX_198f1e_Id ON edfi.StudentGraduationPlan(Id);
CREATE UNIQUE INDEX IF NOT EXISTS UX_56367c_Id ON edfi.StudentIEPResponsibleContactAssociation(Id);

-- 0050-ExtendedProperties
COMMENT ON TABLE edfi.ChoiceStatusDescriptor IS 'The status of a plan choice, such as selected, recommended, or completed.';
COMMENT ON COLUMN edfi.ChoiceStatusDescriptor.ChoiceStatusDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.ContactResponsibilityDescriptor IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON COLUMN edfi.ContactResponsibilityDescriptor.ContactResponsibilityDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.MeetingTypeDescriptor IS 'The purpose of a meeting held about a student graduation plan.';
COMMENT ON COLUMN edfi.MeetingTypeDescriptor.MeetingTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.ParticipantTypeDescriptor IS 'The role of a person who took part in a graduation plan meeting.';
COMMENT ON COLUMN edfi.ParticipantTypeDescriptor.ParticipantTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.ParticipationMethodDescriptor IS 'How a participant took part in a graduation plan meeting.';
COMMENT ON COLUMN edfi.ParticipationMethodDescriptor.ParticipationMethodDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.PlanChoiceTypeDescriptor IS 'The kind of selection recorded in a graduation plan, such as a career cluster, major, or post-secondary plan.';
COMMENT ON COLUMN edfi.PlanChoiceTypeDescriptor.PlanChoiceTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.PlanDesignationDescriptor IS 'Whether a student graduation plan is the student''s primary plan or an alternative plan.';
COMMENT ON COLUMN edfi.PlanDesignationDescriptor.PlanDesignationDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.PlanGoalTypeDescriptor IS 'The category of a goal in a graduation plan.';
COMMENT ON COLUMN edfi.PlanGoalTypeDescriptor.PlanGoalTypeDescriptorId IS 'A unique identifier used as Primary Key, not derived from business logic, when acting as Foreign Key, references the parent table.';
COMMENT ON TABLE edfi.StudentContactAssociationContactResponsibility IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON COLUMN edfi.StudentContactAssociationContactResponsibility.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentContactAssociationContactResponsibility.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentContactAssociationContactResponsibility.ContactResponsibilityDescriptorId IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON TABLE edfi.StudentGraduationPlan IS 'This entity links a student to a GraduationPlan and records the student’s plan for a school year, including its designation, effective dates, finalization, narrative, meetings, choices, and goals.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.FinalizedDate IS 'Date the plan was finalized. A plan without a FinalizedDate is not yet final.Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanDesignationDescriptorId IS 'Whether this is the student''s Primary or an Alternative plan.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanEndDate IS 'Last date on which the plan is active (inclusive). When a plan is amended, the prior record is ended by setting its PlanEndDate to the day before the new record''s PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanName IS 'Human-readable name of the plan.';
COMMENT ON COLUMN edfi.StudentGraduationPlan.PlanNarrative IS 'Free-text narrative for the plan.';
COMMENT ON TABLE edfi.StudentGraduationPlanChoice IS 'Structured selections in the plan; at least one is required.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.PlanChoiceName IS 'The selected or recommended value (e.g., Health Science, Sports Medicine, Four-Year College).';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.PlanChoiceTypeDescriptorId IS 'Kind of choice (Career Cluster, Major, Post-secondary Plan, Academy, …).';
COMMENT ON COLUMN edfi.StudentGraduationPlanChoice.ChoiceStatusDescriptorId IS 'The status of the choice (e.g., selected, recommended, completed).';
COMMENT ON TABLE edfi.StudentGraduationPlanGoal IS 'Student goal statements.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GoalIdentifier IS 'Identifier for the goal within the plan. Allows more than one goal of the same type.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.GoalDetails IS 'The goal statement (e.g., Veterinarian).';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoal.PlanGoalTypeDescriptorId IS 'Career, academic, or post-secondary goal.';
COMMENT ON TABLE edfi.StudentGraduationPlanGoalAchievementPeriod IS 'The time period for which the goal is applicable or effective, with BeginDate (required) and EndDate (optional).';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.GoalIdentifier IS 'Identifier for the goal within the plan. Allows more than one goal of the same type.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.BeginDate IS 'The month, day, and year for the start of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanGoalAchievementPeriod.EndDate IS 'The month, day, and year for the end of the period.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON TABLE edfi.StudentGraduationPlanMeeting IS 'Meetings about the plan.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.MeetingDate IS 'Date the meeting occurred.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.MeetingTypeDescriptorId IS 'Type of meeting (initial planning, review, amendment, finalization).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeeting.MeetingNarrative IS 'Narrative notes about the meeting.';
COMMENT ON TABLE edfi.StudentGraduationPlanMeetingParticipant IS 'Who took part in the meeting.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.GraduationPlanTypeDescriptorId IS 'The type of academic plan the student is following for graduation.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.GraduationSchoolYear IS 'The school year the student is expected to graduate.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.PlanBeginDate IS 'Date the plan becomes active or is identified. Distinguishes revisions within the same school year. When a plan is amended, the amended plan is a new record with a new PlanBeginDate. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.SchoolYear IS 'The school year in which the plan is active.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.MeetingDate IS 'Date the meeting occurred.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.MeetingTypeDescriptorId IS 'Type of meeting (initial planning, review, amendment, finalization).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.ParticipantTypeDescriptorId IS 'Role of the participant (e.g., Parent/Step-Parent/Guardian, Other Representative, Counselor, Student).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.ParticipationMethodDescriptorId IS 'How the participant took part in the meeting (e.g., In Person, Phone, Video Conference).';
COMMENT ON COLUMN edfi.StudentGraduationPlanMeetingParticipant.StaffUSI IS 'A unique alphanumeric code assigned to a staff.';
COMMENT ON TABLE edfi.StudentIEPResponsibleContactAssociation IS 'EARLY ACCESS: This association relates a contact to a student''s Individualized Education Program (IEP) and identifies the responsibility the contact has for the student, effective beginning on a specific date.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactResponsibilityBeginDate IS 'The date on which the specific contact responsibility for the student IEP becomes effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactResponsibilityDescriptorId IS 'Defines the type of responsibility a contact has for a specific student IEP. Examples include: IDEA Parent';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.IEPFinalizedDate IS 'The date the IEP was finalized. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.StudentIEPIdentifier IS 'A unique identifier assigned by the provider or source system of IEP services.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentIEPResponsibleContactAssociation.ContactResponsibilityEndDate IS 'The date on which the specific contact responsibility for the student IEP ends. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON TABLE edfi.StudentSpecialEducationProgramAssociationResponsibleContact IS 'Identifies a contact’s responsibility to the student in the special education program, effective as of the begin date.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.BeginDate IS 'The earliest date the student is involved with the program. Typically, this is the date the student becomes eligible for the program.  Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.EducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ProgramEducationOrganizationId IS 'The identifier assigned to an education organization.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ProgramName IS 'The formal name of the program of instruction, training, services, or benefits available through federal, state, or local agencies.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ProgramTypeDescriptorId IS 'The type of program.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.StudentUSI IS 'A unique alphanumeric code assigned to a student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactResponsibilityBeginDate IS 'The date on which the specific contact responsibility for the student becomes effective. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactResponsibilityDescriptorId IS 'Defines the type of responsibility a contact has for a specific student.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactUSI IS 'A unique alphanumeric code assigned to a contact.';
COMMENT ON COLUMN edfi.StudentSpecialEducationProgramAssociationResponsibleContact.ContactResponsibilityEndDate IS 'The date on which the specific contact responsibility for the student ends. Note: Date interpretation may vary. Ed-Fi recommends inclusive dates, but states may define dates as inclusive or exclusive. For calculations, align with local guidelines.';
COMMENT ON COLUMN edfi.SurveyQuestionResponseValue.DecimalResponse IS 'A decimal response to the question.';

-- 1410-CreateIndex-EdOrgIdsRelationship-AuthPerformance
CREATE INDEX IF NOT EXISTS IX_StudentGraduationPlan_EducationOrganizationId ON edfi.StudentGraduationPlan(EducationOrganizationId) INCLUDE (Id);
CREATE INDEX IF NOT EXISTS IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON edfi.StudentIEPResponsibleContactAssociation(EducationOrganizationId) INCLUDE (Id);

-- 1460-AggregateIdColumns
CREATE SEQUENCE edfi.StudentGraduationPlan_aggseq START WITH -2147483648 INCREMENT BY 1 MINVALUE -2147483648;
ALTER TABLE edfi.StudentGraduationPlan ADD COLUMN AggregateId int NOT NULL DEFAULT nextval('edfi.StudentGraduationPlan_aggseq'), ADD COLUMN AggregateData bytea;
CREATE INDEX ix_StudentGraduationPlan_aggid ON edfi.StudentGraduationPlan (AggregateId);
CREATE SEQUENCE edfi.StudentIEPResponsibleContactAssociation_aggseq START WITH -2147483648 INCREMENT BY 1 MINVALUE -2147483648;
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ADD COLUMN AggregateId int NOT NULL DEFAULT nextval('edfi.StudentIEPResponsibleContactAssociation_aggseq'), ADD COLUMN AggregateData bytea;
CREATE INDEX ix_StudentIEPResponsibleContactAssociation_aggid ON edfi.StudentIEPResponsibleContactAssociation (AggregateId);

-- 1465-UpdateIndex-EdOrgIdsRelationship-AuthPerformance
DROP INDEX IF EXISTS IX_StudentGraduationPlan_EducationOrganizationId;
CREATE INDEX IF NOT EXISTS IX_StudentGraduationPlan_EducationOrganizationId ON edfi.StudentGraduationPlan(EducationOrganizationId) INCLUDE (AggregateId);
CREATE INDEX IF NOT EXISTS IX_StudentGraduationPlan_StudentUSI ON edfi.StudentGraduationPlan(StudentUSI) INCLUDE (AggregateId);
DROP INDEX IF EXISTS IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId;
CREATE INDEX IF NOT EXISTS IX_StudentIEPResponsibleContactAssociation_EducationOrganizationId ON edfi.StudentIEPResponsibleContactAssociation(EducationOrganizationId) INCLUDE (AggregateId);
CREATE INDEX IF NOT EXISTS IX_StudentIEPResponsibleContactAssociation_ContactUSI ON edfi.StudentIEPResponsibleContactAssociation(ContactUSI) INCLUDE (AggregateId);
CREATE INDEX IF NOT EXISTS IX_StudentIEPResponsibleContactAssociation_StudentUSI ON edfi.StudentIEPResponsibleContactAssociation(StudentUSI) INCLUDE (AggregateId);

-- 1540-UpdateEdFiStandardVersionTo62
CREATE OR REPLACE FUNCTION util.GetEdFiStandardVersion()
RETURNS VARCHAR(60) AS $$
BEGIN
   RETURN '6.2';
END;
$$ LANGUAGE plpgsql;

-- DeployJournal
INSERT INTO public."DeployJournal" (scriptname, applied)
SELECT n.scriptname, now()::timestamp
FROM (
    SELECT replace(scriptname, 'EdFi.Ods.Standard.Standard.6.1.0.', 'EdFi.Ods.Standard.Standard.6.2.0.') AS scriptname
    FROM public."DeployJournal"
    WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%'
        AND scriptname NOT LIKE '%.Structure.Ods.Changes.%' AND scriptname NOT LIKE '%.Structure.Ods.RecordOwnership.%'
) n
WHERE NOT EXISTS (SELECT 1 FROM public."DeployJournal" j WHERE j.scriptname = n.scriptname);

INSERT INTO public."DeployJournal" (scriptname, applied)
VALUES ('EdFi.Ods.Standard.Standard.6.2.0.Artifacts.PgSql.Structure.Ods.1540-UpdateEdFiStandardVersionTo62.sql', now()::timestamp);

SET LOCAL client_min_messages = notice;
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.Changes.%') THEN
        RAISE NOTICE 'This ODS has the Change Queries objects. Run [ODS-002] 7.3.3 ChangeQueries.sql next.';
    END IF;
    IF EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.RecordOwnership.%') THEN
        RAISE NOTICE 'This ODS has the Record Ownership objects. Run [ODS-003] 7.3.3 RecordOwnership.sql next.';
    END IF;
END
$$;

COMMIT;
