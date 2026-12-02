-- liquibase formatted sql

-- One-time migration: transfer ddm_db_changelog ownership from SA to the DB owner role.
-- Skipped automatically on fresh databases where ddm_db_changelog does not yet exist.

--changeset platform:notifications-migrate-ddm-changelog-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='ddm_db_changelog'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${notificationRoleName}'
ALTER TABLE public.ddm_db_changelog      OWNER TO ${notificationRoleName};
ALTER TABLE public.ddm_db_changelog_lock OWNER TO ${notificationRoleName};

--changeset platform:notifications-grant-public-schema-privileges labels:"migrate-changelog-ownership"
GRANT USAGE, CREATE ON SCHEMA public TO ${notificationRoleName};

--changeset platform:notifications-transfer-inbox-notification-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='inbox_notification'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${notificationRoleName}'
ALTER TABLE public.inbox_notification OWNER TO ${notificationRoleName};
