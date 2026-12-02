-- liquibase formatted sql

-- The {digitalDocumentSvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.

--changeset platform:${clusterName}-${environment}-digital-document-revoke-public
REVOKE CONNECT ON DATABASE ${clusterName}_${environment}_digital_document FROM public;
REVOKE ALL ON application_digital_document FROM public;

--changeset platform:${clusterName}-${environment}-digital-document-grant-app-role runAlways:true
--validCheckSum: ANY
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_digital_document TO ${digitalDocumentSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON application_digital_document TO ${digitalDocumentSvcName};
