--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-registry_owner-roles
--validCheckSum: ANY
-- role ${regOwnerName}
create role ${regOwnerName} with password '${regOwnerPass}' login;


--changeset platform:${clusterName}-${environment}-create-registry-db runInTransaction:false
create database ${dbName} with owner=${regOwnerName};
