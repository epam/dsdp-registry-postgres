--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-strapi-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${strapiRoleName}'
-- role ${strapiRoleName}
create role ${strapiRoleName} with password '${strapiRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-strapi-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${strapiSvcName}'
create role ${strapiSvcName} with password '${strapiSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-strapi-db runInTransaction:false context:"pub" labels:"shared"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_strapi'
create database ${clusterName}_${environment}_strapi with owner=${strapiRoleName};
