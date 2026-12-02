--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-settings-roles context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${settRoleName}'
-- role ${settRoleName}
create role ${settRoleName} with password '${settRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-settings-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${settingsSvcName}'
create role ${settingsSvcName} with password '${settingsSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-settings-db runInTransaction:false context:"pub" labels:"shared"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_settings'
create database ${clusterName}_${environment}_settings with owner=${settRoleName};
