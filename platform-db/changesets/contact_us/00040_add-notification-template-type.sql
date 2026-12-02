-- liquibase formatted sql

--changeset platform:contact-us-add-notification-template-type context:"pub" labels:"shared"
ALTER TABLE notification_template ADD COLUMN IF NOT EXISTS type VARCHAR(255);
