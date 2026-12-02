--liquibase formatted sql

--changeset platform:add-inbox-notification-metadata-columns
--comment: Add category, status, type and data columns to inbox_notification
alter table inbox_notification add column category text;
alter table inbox_notification add column status   text;
alter table inbox_notification add column type     text;
alter table inbox_notification add column data     jsonb;