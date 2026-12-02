--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-registry_owner-roles context:"drdp" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${regOwnerName}'
-- role ${regOwnerName}
create role ${regOwnerName} with password '${regOwnerPass}' login;


--changeset platform:${clusterName}-${environment}-create-registry-db runInTransaction:false context:"drdp" labels:"drdp"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${dbName}'
create database ${dbName} with owner=${regOwnerName};
