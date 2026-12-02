--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-digital-document-roles context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${digitalDocumentRoleName}'
-- role ${digitalDocumentRoleName}
create role ${digitalDocumentRoleName} with password '${digitalDocumentRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-digital-document-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${digitalDocumentSvcName}'
create role ${digitalDocumentSvcName} with password '${digitalDocumentSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-digital-document-db runInTransaction:false context:"pub" labels:"shared"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_digital_document'
create database ${clusterName}_${environment}_digital_document with owner=${digitalDocumentRoleName};
