--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-process_history-roles context:"pub"
--validCheckSum: ANY
-- role ${processHistoryRoleName}
create role ${processHistoryRoleName} with password '${processHistoryRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-process_history-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_process_history /*with owner=${processHistoryRoleName}*/;
