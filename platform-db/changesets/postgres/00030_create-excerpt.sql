--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-excerpt-roles context:"pub"
--validCheckSum: ANY
-- role ${excerptExporterName}
create role ${excerptExporterName} with password '${excerptExporterPass}' login;
-- role ${excerptSvcName}
create role ${excerptSvcName} with password '${excerptSvcPass}' login;
-- role ${excerptWorkName}
create role ${excerptWorkName} with password '${excerptWorkPass}' login;

--changeset platform:${clusterName}-${environment}-create-excerpt-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_excerpt;
