--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-settings-roles context:"pub"
--validCheckSum: ANY
-- role ${settRoleName}
create role ${settRoleName} with password '${settRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-settings-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_settings with owner=${settRoleName};
