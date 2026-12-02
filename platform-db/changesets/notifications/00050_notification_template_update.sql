--liquibase formatted sql

--changeset platform:add-notification_template-column
--comment: Add type column to notification_template
alter table notification_template add column type text;