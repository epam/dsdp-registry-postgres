--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-bp-settings-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${bpSettingsRoleName}'
-- role ${bpSettingsRoleName}
create role ${bpSettingsRoleName} with password '${bpSettingsRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-bp-settings-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${bpSettingsSvcName}'
create role ${bpSettingsSvcName} with password '${bpSettingsSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-bp-settings-role-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_bp_settings'
create database ${clusterName}_${environment}_bp_settings with owner=${bpSettingsRoleName};
