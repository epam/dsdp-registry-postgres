-- liquibase formatted sql

-- The ${contactUsSvcName} role is currently created by postgres-changelog.xml; DBA provisioning may be used in the future.

--changeset platform:${clusterName}-${environment}-contact-us-revoke-public
REVOKE CONNECT ON DATABASE ${clusterName}_${environment}_contact_us FROM public;
REVOKE ALL ON support_request FROM public;
REVOKE ALL ON application_digital_document FROM public;
REVOKE ALL ON inbox_notification FROM public;
REVOKE ALL ON notification_template FROM public;
REVOKE ALL ON notification_template_attr FROM public;


--changeset platform:${clusterName}-${environment}-contact-us-grant-app-role runAlways:true
--validCheckSum: ANY
GRANT CONNECT ON DATABASE ${clusterName}_${environment}_contact_us TO ${contactUsSvcName};
GRANT SELECT, INSERT, UPDATE ON support_request TO ${contactUsSvcName};
GRANT SELECT, INSERT, DELETE ON application_digital_document TO ${contactUsSvcName};
GRANT SELECT, INSERT, UPDATE ON inbox_notification TO ${contactUsSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_template TO ${contactUsSvcName};
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_template_attr TO ${contactUsSvcName};
