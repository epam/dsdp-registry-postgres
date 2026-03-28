--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-other-roles
--validCheckSum: ANY
-- role ${appRoleName}
create role ${appRoleName} with password '${appRolePass}' login;


--changeset platform:${clusterName}-${environment}-create-admin-role context:"pub"
--validCheckSum: ANY
create role ${admRoleName} with password '${admRolePass}' login;


--changeset platform:${clusterName}-${environment}-create-analytics-admin-role context:"sub"
--validCheckSum: ANY
create role ${anAdmName} with password '${anAdmPass}' login;


--changeset platform:${clusterName}-${environment}-create-historical_data_role context:"sub"
--validCheckSum: ANY
create role ${histRoleName} with password '${histRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-registry-regulation-management_role context:"pub"
--validCheckSum: ANY
create role ${regRegulationRoleName} with password '${regRegulationRolePass}' login;
grant pg_read_all_data to ${regRegulationRoleName};
