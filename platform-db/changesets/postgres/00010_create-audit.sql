--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-audit-roles context:"pub"
--validCheckSum: ANY
-- role ${anAdmName}
create role ${anAdmName} with password '${anAdmPass}' login;
-- role ${anRoleName}
create role ${anRoleName} with password '${anRolePass}' login;
-- role ${anSvcName}
create role ${anSvcName} with password '${anSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-audit-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_audit /*with owner=${anAdmName}*/;
