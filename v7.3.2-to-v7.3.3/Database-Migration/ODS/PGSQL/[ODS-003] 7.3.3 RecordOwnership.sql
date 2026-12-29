-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds Record Ownership to the tables that are new in Data Standard 6.2.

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
    IF NOT EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.RecordOwnership.%') THEN
        RAISE EXCEPTION 'This ODS does not have the Record Ownership objects. Nothing was changed.';
    END IF;
    IF EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.2.0.%.Structure.Ods.RecordOwnership.%') THEN
        RAISE EXCEPTION 'This script was already applied. Nothing was changed.';
    END IF;
END
$$;

-- RecordOwnership/0010-AddColumnOwnershipTokenForTable
ALTER TABLE edfi.StudentGraduationPlan ADD CreatedByOwnershipTokenId SMALLINT NULL;
ALTER TABLE edfi.StudentIEPResponsibleContactAssociation ADD CreatedByOwnershipTokenId SMALLINT NULL;

-- DeployJournal
INSERT INTO public."DeployJournal" (scriptname, applied)
SELECT n.scriptname, now()::timestamp
FROM (
    SELECT replace(scriptname, 'EdFi.Ods.Standard.Standard.6.1.0.', 'EdFi.Ods.Standard.Standard.6.2.0.') AS scriptname
    FROM public."DeployJournal"
    WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%'
        AND scriptname LIKE '%.Structure.Ods.RecordOwnership.%'
) n
WHERE NOT EXISTS (SELECT 1 FROM public."DeployJournal" j WHERE j.scriptname = n.scriptname);

COMMIT;
