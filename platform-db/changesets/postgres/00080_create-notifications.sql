--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-notifications-roles context:"pub"
--validCheckSum: ANY
-- role ${notificationTemplatePublisherName}
create role ${notificationTemplatePublisherName} with password '${notificationTemplatePublisherPass}' login;
-- role${notificationServiceName}
create role ${notificationServiceName} with password '${notificationServicePass}' login;

--changeset platform:${clusterName}-${environment}-create-notifications-db runInTransaction:false context:"pub"
create database ${clusterName}_${environment}_notifications;
