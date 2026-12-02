-- liquibase formatted sql

-- The ${bpSettingsSvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.

--changeset platform:${clusterName}-${environment}-bp-settings-grant-app-role runAlways:true
--validCheckSum: ANY
-- Explicit grants on tables defined in 00010_initial-db-setup.sql
GRANT SELECT, INSERT, UPDATE, DELETE ON delegation         TO ${bpSettingsSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON delegation_service TO ${bpSettingsSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON employee           TO ${bpSettingsSvcName};
-- Default privileges for any future tables created by the owner role
ALTER DEFAULT PRIVILEGES FOR ROLE ${bpSettingsRoleName} IN SCHEMA public
  GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO ${bpSettingsSvcName};
ALTER DEFAULT PRIVILEGES FOR ROLE ${bpSettingsRoleName} IN SCHEMA public
  GRANT USAGE, SELECT ON SEQUENCES TO ${bpSettingsSvcName};
