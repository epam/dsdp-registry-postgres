--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-camunda-role context:"pub" labels:"shared" runAlways:true
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${camundaRoleName}'
-- role ${camundaRoleName}
create role ${camundaRoleName} with password '${camundaRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-camunda-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${camundaSvcName}'
create role ${camundaSvcName} with password '${camundaSvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-camunda-ro-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${camundaRoRoleName}'
create role ${camundaRoRoleName} with password '${camundaRoRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-camunda-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_camunda'
create database ${clusterName}_${environment}_camunda with owner=${camundaRoleName};

--changeset platform:${clusterName}-${environment}-grant-camunda-db-owner runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database d JOIN pg_roles r ON d.datdba = r.oid WHERE d.datname='${clusterName}_${environment}_camunda' AND r.rolname='${camundaRoleName}'
alter database ${clusterName}_${environment}_camunda owner to ${camundaRoleName};
