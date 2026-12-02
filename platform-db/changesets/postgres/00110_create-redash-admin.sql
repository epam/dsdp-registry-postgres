--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-redash-admin context:"sub" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${redashAdminRoleName}'
-- role ${redashAdminRoleName}
create role ${redashAdminRoleName} with password '${redashAdminRolePass}' login;


--changeset platform:${clusterName}-${environment}-create-redash_admin-db runInTransaction:false context:"sub" labels:"drdp"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_redash_admin'
create database ${clusterName}_${environment}_redash_admin with owner=${redashAdminRoleName};
