--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-other-roles labels:"shared,drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${appRoleName}'
-- role ${appRoleName}
create role ${appRoleName} with password '${appRolePass}' login;


--changeset platform:${clusterName}-${environment}-create-admin-role context:"pub" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${admRoleName}'
create role ${admRoleName} with password '${admRolePass}' login;


--changeset platform:${clusterName}-${environment}-create-analytics-admin-role context:"sub" labels:"replica"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${anAdmName}'
create role ${anAdmName} with password '${anAdmPass}' login;


--changeset platform:${clusterName}-${environment}-create-historical_data_role context:"sub" labels:"replica"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${histRoleName}'
create role ${histRoleName} with password '${histRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-registry-regulation-management_role context:"pub" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${regRegulationRoleName}'
create role ${regRegulationRoleName} with password '${regRegulationRolePass}' login;
grant pg_read_all_data to ${regRegulationRoleName};
