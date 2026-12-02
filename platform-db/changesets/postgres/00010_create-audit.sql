--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-audit-analytics-admin-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${anAdmName}'
create role ${anAdmName} with password '${anAdmPass}' login;

--changeset platform:${clusterName}-${environment}-create-audit-analytics-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${anRoleName}'
create role ${anRoleName} with password '${anRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-audit-analytics-svc-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${anSvcName}'
create role ${anSvcName} with password '${anSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-audit-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_audit'
create database ${clusterName}_${environment}_audit /*with owner=${anAdmName}*/;

-- Ensure existing audit databases use the analytics admin role as owner.
--changeset platform:${clusterName}-${environment}-ensure-audit-db-owner runInTransaction:false context:"pub" labels:"shared"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_database d JOIN pg_roles r ON d.datdba = r.oid WHERE d.datname='${clusterName}_${environment}_audit' AND r.rolname <> '${anAdmName}'
ALTER DATABASE ${clusterName}_${environment}_audit OWNER TO ${anAdmName};
