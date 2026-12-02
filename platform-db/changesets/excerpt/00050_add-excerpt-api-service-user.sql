-- liquibase formatted sql

--changeset platform:excerpt-add-service-user
GRANT SELECT, INSERT, UPDATE, DELETE ON excerpt_template TO ${excerptSvcName};
GRANT SELECT, INSERT, UPDATE ON excerpt_record TO ${excerptSvcName};
