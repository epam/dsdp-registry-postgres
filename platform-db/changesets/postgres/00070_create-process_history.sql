--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-process_history-roles context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${processHistoryRoleName}'
-- role ${processHistoryRoleName}
create role ${processHistoryRoleName} with password '${processHistoryRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-process-history-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${processHistorySvcName}'
create role ${processHistorySvcName} with password '${processHistorySvcPass}' login;

--changeset platform:${clusterName}-${environment}-create-process_history-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_process_history'
create database ${clusterName}_${environment}_process_history /*with owner=${processHistoryRoleName}*/;

-- Ensure existing process_history databases use the process history role as owner.
--changeset platform:${clusterName}-${environment}-ensure-process_history-db-owner runInTransaction:false context:"pub" labels:"shared"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_database d JOIN pg_roles r ON d.datdba = r.oid WHERE d.datname='${clusterName}_${environment}_process_history' AND r.rolname <> '${processHistoryRoleName}'
ALTER DATABASE ${clusterName}_${environment}_process_history OWNER TO ${processHistoryRoleName};

--changeset platform:${clusterName}-${environment}-grant-process_history-connect context:"pub" labels:"shared"
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_process_history TO ${processHistorySvcName};
