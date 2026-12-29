-- SPDX-License-Identifier: Apache-2.0
-- Licensed to the Ed-Fi Alliance under one or more agreements.
-- The Ed-Fi Alliance licenses this file to you under the Apache License, Version 2.0.
-- See the LICENSE and NOTICES files in the project root for more information.

-- Adds Record Ownership to the tables that are new in Data Standard 6.2.

SET NOEXEC OFF;
GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
SET NOCOUNT ON;
GO

PRINT N'Updating Record Ownership';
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

IF NOT EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.1.0.%.Structure.Ods.RecordOwnership.%')
BEGIN
    RAISERROR (N'This ODS does not have the Record Ownership objects. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

IF EXISTS (SELECT 1 FROM [dbo].[DeployJournal] WHERE ScriptName LIKE 'EdFi.Ods.Standard.Standard.6.2.0.%.Structure.Ods.RecordOwnership.%')
BEGIN
    RAISERROR (N'This script was already applied. Nothing was changed.', 16, 1);
    SET NOEXEC ON;
END
GO

-- If a statement fails, the transaction is rolled back and the rest of the script is skipped.
BEGIN TRANSACTION;
GO

-- RecordOwnership/0010-AddColumnOwnershipTokenForTable
ALTER TABLE [edfi].[StudentGraduationPlan] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;
GO
IF @@TRANCOUNT = 0 SET NOEXEC ON;
GO

ALTER TABLE [edfi].[StudentIEPResponsibleContactAssociation] ADD [CreatedByOwnershipTokenId] SMALLINT NULL;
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
        AND ScriptName LIKE '%.Structure.Ods.RecordOwnership.%'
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
