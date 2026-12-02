--liquibase formatted sql
--changeset platform:drop-user-drfo-column
drop view if exists audit_event_security_event_v;
drop view if exists audit_event_system_event_v;
drop view if exists audit_event_user_action_v;
alter table audit_event drop column if exists user_drfo;
