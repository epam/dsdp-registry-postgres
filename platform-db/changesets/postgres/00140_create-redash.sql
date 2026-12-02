--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-redash-role context:"drdp" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${redashRoleName}'
-- role ${redashRoleName}
create role ${redashRoleName} with password '${redashRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-redash-db runInTransaction:false context:"drdp" labels:"drdp"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_redash'
create database ${clusterName}_${environment}_redash with owner=${redashRoleName};
