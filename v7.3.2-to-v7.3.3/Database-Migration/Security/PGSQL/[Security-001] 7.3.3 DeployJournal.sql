-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Marks the Data Standard 6.1 scripts as applied in 6.2, because they are the same.
-- Without this, the 7.3.3 deployment runs them again and overwrites changes made to the shipped claim sets.

-- If a statement fails, nothing is changed.
BEGIN;

DO $$
BEGIN
    IF to_regclass('dbo.claimsets') IS NULL THEN
        RAISE EXCEPTION 'This is not a Security database. Nothing was changed.';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM public."DeployJournal" WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%') THEN
        RAISE EXCEPTION 'This Security database does not have the Data Standard 6.1 scripts. Nothing was changed.';
    END IF;
END
$$;

-- DeployJournal
INSERT INTO public."DeployJournal" (scriptname, applied)
SELECT n.scriptname, now()::timestamp
FROM (
    SELECT replace(scriptname, 'EdFi.Ods.Standard.Standard.6.1.0.', 'EdFi.Ods.Standard.Standard.6.2.0.') AS scriptname
    FROM public."DeployJournal"
    WHERE scriptname LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%'
) n
WHERE NOT EXISTS (SELECT 1 FROM public."DeployJournal" j WHERE j.scriptname = n.scriptname);

COMMIT;
