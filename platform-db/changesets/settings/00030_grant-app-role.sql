-- liquibase formatted sql

-- The ${settingsSvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.

--changeset platform:${clusterName}-${environment}-settings-grant-app-role runAlways:true
--validCheckSum: ANY
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_settings TO ${settingsSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON settings TO ${settingsSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_channel TO ${settingsSvcName};
