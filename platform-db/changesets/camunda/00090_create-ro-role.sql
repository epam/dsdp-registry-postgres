--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-camunda-ro-role
--validCheckSum: ANY
CREATE ROLE ${camundaRoRoleName} WITH PASSWORD '${camundaRoRolePass}' LOGIN;
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_camunda TO ${camundaRoRoleName};
GRANT SELECT ON ALL TABLES IN SCHEMA public TO ${camundaRoRoleName};
