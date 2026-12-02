--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-notifications-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${notificationRoleName}'
create role ${notificationRoleName} with password '${notificationRolePass}' login;

--changeset platform:${clusterName}-${environment}-create-notifications-template-publisher-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${notificationTemplatePublisherName}'
create role ${notificationTemplatePublisherName} with password '${notificationTemplatePublisherPass}' login;

--changeset platform:${clusterName}-${environment}-create-notifications-service-role context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_roles where rolname='${notificationServiceName}'
create role ${notificationServiceName} with password '${notificationServicePass}' login;

--changeset platform:${clusterName}-${environment}-create-notifications-db runInTransaction:false context:"pub" labels:"shared"
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='${clusterName}_${environment}_notifications'
create database ${clusterName}_${environment}_notifications with owner=${notificationRoleName};
