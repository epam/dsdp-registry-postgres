--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-registry_template_owner-roles context:"drdp" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${regTemplateOwnerName}'
-- role ${regTemplateOwnerName}
create role ${regTemplateOwnerName} with password '${regTemplateOwnerPass}' login createdb;


--changeset platform:${clusterName}-${environment}-create-registry-template-db runInTransaction:false context:"drdp" labels:"drdp"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_registry_template'
create database ${clusterName}_${environment}_registry_template with owner=${regTemplateOwnerName};
grant ${regOwnerName} to ${regTemplateOwnerName};
