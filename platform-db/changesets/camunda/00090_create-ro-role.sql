--liquibase formatted sql

-- The ${camundaRoRoleName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.
-- vault_key: camundaRoRole.
--changeset platform:${clusterName}-${environment}-grant-camunda-ro-role
--validCheckSum: ANY
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_camunda TO ${camundaRoRoleName};
GRANT SELECT ON ALL TABLES IN SCHEMA public TO ${camundaRoRoleName};
