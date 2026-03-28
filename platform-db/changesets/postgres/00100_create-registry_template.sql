--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-registry_template_owner-roles context:"pub"
--validCheckSum: ANY
-- role ${regTemplateOwnerName}
create role ${regTemplateOwnerName} with password '${regTemplateOwnerPass}' login createdb;


--changeset platform:${clusterName}-${environment}-create-registry-template-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_registry_template with owner=${regTemplateOwnerName};
grant ${regOwnerName} to ${regTemplateOwnerName};
