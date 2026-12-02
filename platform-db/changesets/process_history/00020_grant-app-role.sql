-- liquibase formatted sql

-- The ${processHistorySvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.

--changeset platform:${clusterName}-${environment}-process-history-grant-app-role runAlways:true
--validCheckSum: ANY
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_process_history TO ${processHistorySvcName};
GRANT SELECT, INSERT, UPDATE ON bpm_history_process TO ${processHistorySvcName};
GRANT SELECT, INSERT, UPDATE ON bpm_history_task TO ${processHistorySvcName};
