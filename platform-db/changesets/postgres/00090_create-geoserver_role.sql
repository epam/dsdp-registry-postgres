--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-geoserver-role context:"pub"
--validCheckSum: ANY
-- role ${geoserverRoleName}
create role ${geoserverRoleName} with password '${geoserverRolePass}' login;

--changeset platform:${clusterName}-${environment}-geoserver_role-grant context:"pub"
grant connect on database ${dbName} to ${geoserverRoleName};
grant ${appRoleName} to ${geoserverRoleName};
