--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-strapi-redesign-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${strapiRedesignRoleName}'
-- role ${strapiRedesignRoleName}
create role ${strapiRedesignRoleName} with password '${strapiRedesignRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-strapi-redesign-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_strapi_redesign'
create database ${clusterName}_${environment}_strapi_redesign with owner=${strapiRedesignRoleName};
