-- liquibase formatted sql

--changeset platform:contact-us-add-inbox-notification-columns context:"pub" labels:"shared"
ALTER TABLE inbox_notification ADD COLUMN IF NOT EXISTS category VARCHAR(255);
ALTER TABLE inbox_notification ADD COLUMN IF NOT EXISTS status   VARCHAR(255);
ALTER TABLE inbox_notification ADD COLUMN IF NOT EXISTS type     VARCHAR(255);
ALTER TABLE inbox_notification ADD COLUMN IF NOT EXISTS data     JSONB;
