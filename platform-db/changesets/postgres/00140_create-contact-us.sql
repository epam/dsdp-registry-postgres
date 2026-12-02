--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-contact-us-roles context:"pub"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${contactUsRoleName}'
-- role ${contactUsRoleName}
create role ${contactUsRoleName} with password '${contactUsRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-contact-us-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${contactUsSvcName}'
create role ${contactUsSvcName} with password '${contactUsSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-contact-us-db runInTransaction:false context:"pub"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_contact_us'
create database ${clusterName}_${environment}_contact_us with owner=${contactUsRoleName};
