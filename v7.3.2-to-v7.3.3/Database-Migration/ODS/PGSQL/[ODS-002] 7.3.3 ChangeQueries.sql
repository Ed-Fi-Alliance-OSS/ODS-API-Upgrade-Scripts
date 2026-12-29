-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds Change Queries to the tables that are new in Data Standard 6.2.

-- If a statement fails, nothing is changed.
BEGIN;

DO $$
BEGIN
    IF to_regprocedure('util.getedfistandardversion()') IS NULL THEN
        RAISE EXCEPTION 'This is not an Ed-Fi ODS database. Nothing was changed.';
    END IF;
    IF util.GetEdFiStandardVersion() IS DISTINCT FROM '6.2' THEN
        RAISE EXCEPTION 'Run [ODS-001] 7.3.3 Update.sql first. Nothing was changed.';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.Changes.%') THEN
        RAISE EXCEPTION 'This ODS does not have the Change Queries objects. Nothing was changed.';
    END IF;
    IF EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.2.0.%.Structure.Ods.Changes.%') THEN
        RAISE EXCEPTION 'This script was already applied. Nothing was changed.';
    END IF;
END
$$;

-- Changes/0030-AddColumnChangeVersionForTables
DO $do$
BEGIN

IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema='edfi' AND table_name='studentgraduationplan' AND column_name='changeversion') THEN
ALTER TABLE edfi.StudentGraduationPlan ADD ChangeVersion BIGINT DEFAULT (0) NOT NULL;
ALTER TABLE edfi.StudentGraduationPlan ALTER ChangeVersion SET DEFAULT nextval('changes.ChangeVersionSequence');
END IF;

IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema='edfi' AND table_name='studentiepresponsiblecontactassociation' AND column_name='changeversion') THEN
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ADD ChangeVersion BIGINT DEFAULT (0) NOT NULL;
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ALTER ChangeVersion SET DEFAULT nextval('changes.ChangeVersionSequence');
END IF;

END
$do$;

-- Changes/0070-AddIndexChangeVersionForTables
CREATE INDEX IF NOT EXISTS UX_198f1e_ChangeVersion ON edfi.StudentGraduationPlan(ChangeVersion);
CREATE INDEX IF NOT EXISTS UX_56367c_ChangeVersion ON edfi.StudentIEPResponsibleContactAssociation(ChangeVersion);

-- Changes/0200-CreateTrackedChangeTables
DO $do$
BEGIN

IF NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = 'tracked_changes_edfi' AND table_name = 'studentgraduationplan') THEN
CREATE TABLE tracked_changes_edfi.studentgraduationplan
(
       oldeducationorganizationid BIGINT NOT NULL,
       oldgraduationplantypedescriptorid INT NOT NULL,
       oldgraduationplantypedescriptornamespace VARCHAR(255) NOT NULL,
       oldgraduationplantypedescriptorcodevalue VARCHAR(50) NOT NULL,
       oldgraduationschoolyear SMALLINT NOT NULL,
       oldplanbegindate DATE NOT NULL,
       oldschoolyear SMALLINT NOT NULL,
       oldstudentusi INT NOT NULL,
       oldstudentuniqueid VARCHAR(32) NOT NULL,
       neweducationorganizationid BIGINT NULL,
       newgraduationplantypedescriptorid INT NULL,
       newgraduationplantypedescriptornamespace VARCHAR(255) NULL,
       newgraduationplantypedescriptorcodevalue VARCHAR(50) NULL,
       newgraduationschoolyear SMALLINT NULL,
       newplanbegindate DATE NULL,
       newschoolyear SMALLINT NULL,
       newstudentusi INT NULL,
       newstudentuniqueid VARCHAR(32) NULL,
       id uuid NOT NULL,
       changeversion bigint NOT NULL,
       discriminator varchar(128) NULL,
       createdate timestamp NOT NULL DEFAULT (now()),
       CONSTRAINT studentgraduationplan_pk PRIMARY KEY (ChangeVersion)
);
END IF;

IF NOT EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = 'tracked_changes_edfi' AND table_name = 'studentiepresponsiblecontactassociation') THEN
CREATE TABLE tracked_changes_edfi.studentiepresponsiblecontactassociation
(
       oldcontactresponsibilitybegindate DATE NOT NULL,
       oldcontactresponsibilitydescriptorid INT NOT NULL,
       oldcontactresponsibilitydescriptornamespace VARCHAR(255) NOT NULL,
       oldcontactresponsibilitydescriptorcodevalue VARCHAR(50) NOT NULL,
       oldcontactusi INT NOT NULL,
       oldcontactuniqueid VARCHAR(32) NOT NULL,
       oldeducationorganizationid BIGINT NOT NULL,
       oldiepfinalizeddate DATE NOT NULL,
       oldstudentiepidentifier VARCHAR(120) NOT NULL,
       oldstudentusi INT NOT NULL,
       oldstudentuniqueid VARCHAR(32) NOT NULL,
       newcontactresponsibilitybegindate DATE NULL,
       newcontactresponsibilitydescriptorid INT NULL,
       newcontactresponsibilitydescriptornamespace VARCHAR(255) NULL,
       newcontactresponsibilitydescriptorcodevalue VARCHAR(50) NULL,
       newcontactusi INT NULL,
       newcontactuniqueid VARCHAR(32) NULL,
       neweducationorganizationid BIGINT NULL,
       newiepfinalizeddate DATE NULL,
       newstudentiepidentifier VARCHAR(120) NULL,
       newstudentusi INT NULL,
       newstudentuniqueid VARCHAR(32) NULL,
       id uuid NOT NULL,
       changeversion bigint NOT NULL,
       discriminator varchar(128) NULL,
       createdate timestamp NOT NULL DEFAULT (now()),
       CONSTRAINT studentiepresponsiblecontactassociation_pk PRIMARY KEY (ChangeVersion)
);
END IF;

END
$do$;

-- Changes/0210-CreateTriggersForChangeVersionAndKeyChanges
DO $do$
BEGIN

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'updatechangeversion' AND event_object_schema = 'edfi' AND event_object_table = 'studentgraduationplan') THEN
CREATE TRIGGER UpdateChangeVersion BEFORE UPDATE ON edfi.studentgraduationplan
    FOR EACH ROW EXECUTE PROCEDURE changes.UpdateChangeVersion();
END IF;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'updatechangeversion' AND event_object_schema = 'edfi' AND event_object_table = 'studentiepresponsiblecontactassociation') THEN
CREATE TRIGGER UpdateChangeVersion BEFORE UPDATE ON edfi.studentiepresponsiblecontactassociation
    FOR EACH ROW EXECUTE PROCEDURE changes.UpdateChangeVersion();
END IF;

END
$do$;

-- Changes/0220-CreateTriggersForDeleteTracking
DO $do$
BEGIN

CREATE OR REPLACE FUNCTION tracked_changes_edfi.choicestatusdescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.ChoiceStatusDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.ChoiceStatusDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.ChoiceStatusDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'choicestatusdescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.choicestatusdescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.choicestatusdescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.contactresponsibilitydescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.ContactResponsibilityDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.ContactResponsibilityDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.ContactResponsibilityDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'contactresponsibilitydescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.contactresponsibilitydescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.contactresponsibilitydescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.meetingtypedescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.MeetingTypeDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.MeetingTypeDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.MeetingTypeDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'meetingtypedescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.meetingtypedescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.meetingtypedescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.participanttypedescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.ParticipantTypeDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.ParticipantTypeDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.ParticipantTypeDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'participanttypedescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.participanttypedescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.participanttypedescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.participationmethoddescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.ParticipationMethodDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.ParticipationMethodDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.ParticipationMethodDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'participationmethoddescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.participationmethoddescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.participationmethoddescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.planchoicetypedescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.PlanChoiceTypeDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.PlanChoiceTypeDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.PlanChoiceTypeDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'planchoicetypedescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.planchoicetypedescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.planchoicetypedescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.plandesignationdescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.PlanDesignationDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.PlanDesignationDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.PlanDesignationDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'plandesignationdescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.plandesignationdescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.plandesignationdescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.plangoaltypedescriptor_deleted()
    RETURNS trigger AS
$BODY$
BEGIN
    INSERT INTO tracked_changes_edfi.descriptor(olddescriptorid, oldcodevalue, oldnamespace, id, discriminator, changeversion)
    SELECT OLD.PlanGoalTypeDescriptorId, b.codevalue, b.namespace, b.id, 'edfi.PlanGoalTypeDescriptor', nextval('changes.ChangeVersionSequence')
    FROM edfi.descriptor b WHERE old.PlanGoalTypeDescriptorId = b.descriptorid ;

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'plangoaltypedescriptor') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.plangoaltypedescriptor
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.plangoaltypedescriptor_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.studentgraduationplan_deleted()
    RETURNS trigger AS
$BODY$
DECLARE
    dj0 edfi.descriptor%ROWTYPE;
    dj1 edfi.student%ROWTYPE;
BEGIN
    SELECT INTO dj0 * FROM edfi.descriptor j0 WHERE descriptorid = old.graduationplantypedescriptorid;

    SELECT INTO dj1 * FROM edfi.student j1 WHERE studentusi = old.studentusi;

    INSERT INTO tracked_changes_edfi.studentgraduationplan(
        oldeducationorganizationid, oldgraduationplantypedescriptorid, oldgraduationplantypedescriptornamespace, oldgraduationplantypedescriptorcodevalue, oldgraduationschoolyear, oldplanbegindate, oldschoolyear, oldstudentusi, oldstudentuniqueid,
        id, discriminator, changeversion)
    VALUES (
        OLD.educationorganizationid, OLD.graduationplantypedescriptorid, dj0.namespace, dj0.codevalue, OLD.graduationschoolyear, OLD.planbegindate, OLD.schoolyear, OLD.studentusi, dj1.studentuniqueid,
        OLD.id, OLD.discriminator, nextval('changes.changeversionsequence'));

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'studentgraduationplan') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.studentgraduationplan
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.studentgraduationplan_deleted();
END IF;

CREATE OR REPLACE FUNCTION tracked_changes_edfi.studentiepresponsiblecontactassociation_deleted()
    RETURNS trigger AS
$BODY$
DECLARE
    dj0 edfi.descriptor%ROWTYPE;
    dj1 edfi.contact%ROWTYPE;
    dj2 edfi.student%ROWTYPE;
BEGIN
    SELECT INTO dj0 * FROM edfi.descriptor j0 WHERE descriptorid = old.contactresponsibilitydescriptorid;

    SELECT INTO dj1 * FROM edfi.contact j1 WHERE contactusi = old.contactusi;

    SELECT INTO dj2 * FROM edfi.student j2 WHERE studentusi = old.studentusi;

    INSERT INTO tracked_changes_edfi.studentiepresponsiblecontactassociation(
        oldcontactresponsibilitybegindate, oldcontactresponsibilitydescriptorid, oldcontactresponsibilitydescriptornamespace, oldcontactresponsibilitydescriptorcodevalue, oldcontactusi, oldcontactuniqueid, oldeducationorganizationid, oldiepfinalizeddate, oldstudentiepidentifier, oldstudentusi, oldstudentuniqueid,
        id, discriminator, changeversion)
    VALUES (
        OLD.contactresponsibilitybegindate, OLD.contactresponsibilitydescriptorid, dj0.namespace, dj0.codevalue, OLD.contactusi, dj1.contactuniqueid, OLD.educationorganizationid, OLD.iepfinalizeddate, OLD.studentiepidentifier, OLD.studentusi, dj2.studentuniqueid,
        OLD.id, OLD.discriminator, nextval('changes.changeversionsequence'));

    RETURN NULL;
END;
$BODY$ LANGUAGE plpgsql;

IF NOT EXISTS(SELECT 1 FROM information_schema.triggers WHERE trigger_name = 'trackdeletes' AND event_object_schema = 'edfi' AND event_object_table = 'studentiepresponsiblecontactassociation') THEN
CREATE TRIGGER TrackDeletes AFTER DELETE ON edfi.studentiepresponsiblecontactassociation
    FOR EACH ROW EXECUTE PROCEDURE tracked_changes_edfi.studentiepresponsiblecontactassociation_deleted();
END IF;

END
$do$;

-- DeployJournal
INSERT INTO public."DeployJournal" (scriptname, applied)
SELECT n.scriptname, now()::timestamp
FROM (
    SELECT replace(scriptname, 'EdFi.Ods.Standard.Standard.6.1.0.', 'EdFi.Ods.Standard.Standard.6.2.0.') AS scriptname
    FROM public."DeployJournal"
    WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%'
        AND scriptname LIKE '%.Structure.Ods.Changes.%'
) n
WHERE NOT EXISTS (SELECT 1 FROM public."DeployJournal" j WHERE j.scriptname = n.scriptname);

COMMIT;
