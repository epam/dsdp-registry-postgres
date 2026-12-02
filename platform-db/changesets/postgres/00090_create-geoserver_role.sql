--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-geoserver-role context:"drdp" labels:"drdp"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${geoserverRoleName}'
-- role ${geoserverRoleName}
create role ${geoserverRoleName} with password '${geoserverRolePass}' login;

--changeset platform:${clusterName}-${environment}-geoserver_role-grant context:"drdp" labels:"drdp"
grant connect on database ${dbName} to ${geoserverRoleName};
grant ${appRoleName} to ${geoserverRoleName};
