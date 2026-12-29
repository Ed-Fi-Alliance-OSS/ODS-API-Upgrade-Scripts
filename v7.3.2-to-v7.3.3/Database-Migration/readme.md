# Ed-Fi ODS / API v7.3.2 to v7.3.3 Database Migration Guide

These scripts upgrade an ODS from Data Standard v6.1 to v6.2. The changes only add tables and one optional column, and existing data is not modified.

## Preparation

1. Stop the Web API, so there are no writes during the upgrade.
2. Copy the Admin, Security, and ODS databases; for example, by backing them up and restoring them.
3. Execute the steps below on the copied databases, in this order.

>[!IMPORTANT]
>Run the ODS and Security scripts before the v7.3.3 database deployment. If the deployment runs first, it stops at the ODS with the message "Upgrades are not supported at this time for database type ODS". Before it stops, it also runs all the Security scripts again, which can undo changes you made to the security metadata that ships with the product, such as a permission you removed.

Each script checks the database before it starts, and changes nothing if the check or any statement fails. On SQL Server, run the scripts with SQL Server Management Studio or `sqlcmd`. On PostgreSQL, run them with `psql -v ON_ERROR_STOP=1 -f`.

## ODS Database Migration Steps

>[!NOTE]
>For ODS context/multi-tenant environments, apply the scripts to all of the ODS databases.

### 1. Apply the following script
- `[ODS-001] 7.3.3 Update.sql` Upgrades the database to Data Standard v6.2 and updates the `DeployJournal` table. At the end, it tells you if you need steps 2 and 3:
  - [SQL Server](./ODS/MSSQL/[ODS-001]%207.3.3%20Update.sql)
  - [PostgreSQL](./ODS/PGSQL/[ODS-001]%207.3.3%20Update.sql)

>[!NOTE]
>An ODS created from the Ed-Fi templates has the Change Queries objects, even if the feature is turned off in the Web API.

### 2. If the ODS has the Change Queries objects, apply the following script
- `[ODS-002] 7.3.3 ChangeQueries.sql` Adds Change Queries to the new tables and updates the `DeployJournal` table:
  - [SQL Server](./ODS/MSSQL/[ODS-002]%207.3.3%20ChangeQueries.sql)
  - [PostgreSQL](./ODS/PGSQL/[ODS-002]%207.3.3%20ChangeQueries.sql)

### 3. If the ODS has the Record Ownership objects, apply the following script
- `[ODS-003] 7.3.3 RecordOwnership.sql` Adds Record Ownership to the new tables and updates the `DeployJournal` table:
  - [SQL Server](./ODS/MSSQL/[ODS-003]%207.3.3%20RecordOwnership.sql)
  - [PostgreSQL](./ODS/PGSQL/[ODS-003]%207.3.3%20RecordOwnership.sql)

### 4. Apply the following script
- `[ODS-004] 7.3.3 Descriptors.sql` Adds the values of the new v6.2 descriptors:
  - [SQL Server](./ODS/MSSQL/[ODS-004]%207.3.3%20Descriptors.sql)
  - [PostgreSQL](./ODS/PGSQL/[ODS-004]%207.3.3%20Descriptors.sql)

## Security Database Migration Steps

### 1. Apply the following script
- `[Security-001] 7.3.3 DeployJournal.sql` Marks the Data Standard v6.1 scripts as applied in v6.2, so the deployment doesn't run them again:
  - [SQL Server](./Security/MSSQL/[Security-001]%207.3.3%20DeployJournal.sql)
  - [PostgreSQL](./Security/PGSQL/[Security-001]%207.3.3%20DeployJournal.sql)

## Migrate your extensions

If you have extensions, complete [this guide](../../Extension-migration-guide.md) before the next step. It explains how to generate the migration scripts for your extension.

>[!IMPORTANT]
>In step 9 of that guide, add the scripts of your extension to the `DeployJournal` table of the ODS databases and also of the Security database. Without these rows, the deployment tries to run the scripts again and fails.

## Run the v7.3.3 Database Deployment

Deploy the databases with the v7.3.3 installer, with the same features that your v7.3.2 environment has. The deployment upgrades the Admin database and adds the new v7.3.3 security metadata. There is no separate script for the Admin database.

## Verify the Upgrade

- The deployment finishes with no errors.
- `util.GetEdFiStandardVersion()` returns `6.2` in every ODS database.
- After you install the v7.3.3 Web API, your existing clients can get a token and read and update existing records.
