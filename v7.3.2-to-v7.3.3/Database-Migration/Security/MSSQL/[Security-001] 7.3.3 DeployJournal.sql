-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Marks the Data Standard 6.1 scripts as applied in 6.2, because they are the same.
-- Without this, the 7.3.3 deployment runs them again and overwrites changes made to the shipped claim sets.

SET NOEXEC OFF;
GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO

PRINT N'Updating the Security database';
GO

IF OBJECT_ID(N'dbo.ClaimSets', N'U') IS NULL
BEGIN
    RAISERROR (N'This is not a Security database. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

IF NOT EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%')
BEGIN
    RAISERROR (N'This Security database does not have the Data Standard 6.1 scripts. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

-- If a statement fails, the transaction is rolled back and the rest of the script is skipped.
BEGIN TRANSACTION;
GO

-- DeployJournal
INSERT INTO [dbo].[DeployJournal] ([ScriptName], [Applied])
SELECT n.ScriptName, GETDATE()
FROM (
    SELECT REPLACE(ScriptName, 'EdFi.Ods.Standard.Standard.6.1.0.', 'EdFi.Ods.Standard.Standard.6.2.0.') AS ScriptName
    FROM [dbo].[DeployJournal]
    WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%'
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
