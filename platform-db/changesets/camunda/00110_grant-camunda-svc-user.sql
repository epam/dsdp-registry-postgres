--liquibase formatted sql

-- The ${camundaSvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.
--changeset platform:${clusterName}-${environment}-grant-camunda-svc-user runInTransaction:false context:"pub"
--validCheckSum: ANY
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_camunda TO ${camundaSvcName};
GRANT USAGE ON SCHEMA public TO ${camundaSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO ${camundaSvcName};
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO ${camundaSvcName};

ALTER DEFAULT PRIVILEGES FOR ROLE ${camundaRoleName} IN SCHEMA public
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO ${camundaSvcName};

ALTER DEFAULT PRIVILEGES FOR ROLE ${camundaRoleName} IN SCHEMA public
GRANT USAGE ON SEQUENCES TO ${camundaSvcName};
