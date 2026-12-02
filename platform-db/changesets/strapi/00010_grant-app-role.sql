-- liquibase formatted sql

-- The ${strapiSvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.
-- Sets default privileges so all tables the strapi app creates are automatically
-- accessible to the runtime service role.

--changeset platform:${clusterName}-${environment}-strapi-grant-app-role runAlways:true
--validCheckSum: ANY
ALTER DEFAULT PRIVILEGES FOR ROLE ${strapiRoleName} IN SCHEMA public
  GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO ${strapiSvcName};
ALTER DEFAULT PRIVILEGES FOR ROLE ${strapiRoleName} IN SCHEMA public
  GRANT USAGE, SELECT ON SEQUENCES TO ${strapiSvcName};
