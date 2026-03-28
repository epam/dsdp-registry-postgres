--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-strapi-role context:"pub"
--validCheckSum: ANY
-- role ${strapiRoleName}
create role ${strapiRoleName} with password '${strapiRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-strapi-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_strapi with owner=${strapiRoleName};
