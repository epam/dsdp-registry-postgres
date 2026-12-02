--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-excerpt-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${excerptRoleName}'
create role ${excerptRoleName} with password '${excerptRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-excerpt-exporter-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${excerptExporterName}'
create role ${excerptExporterName} with password '${excerptExporterPass}' login;

--changeset platform:${clusterName}-${environment}-create-excerpt-svc-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${excerptSvcName}'
create role ${excerptSvcName} with password '${excerptSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-excerpt-work-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${excerptWorkName}'
create role ${excerptWorkName} with password '${excerptWorkPass}' login;

--changeset platform:${clusterName}-${environment}-create-excerpt-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_excerpt'
create database ${clusterName}_${environment}_excerpt with owner=${excerptRoleName};
