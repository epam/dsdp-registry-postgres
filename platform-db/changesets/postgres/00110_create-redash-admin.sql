--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-redash-admin context:"sub"
--validCheckSum: ANY
-- role ${redashAdminRoleName}
create role ${redashAdminRoleName} with password '${redashAdminRolePass}' login;


--changeset platform:${clusterName}-${environment}-create-redash_admin-db runInTransaction:false context:"sub"
create database ${clusterName}_${environment}_redash_admin with owner=${redashAdminRoleName};
