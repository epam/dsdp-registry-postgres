-- liquibase formatted sql

-- One-time migration: transfer ddm_db_changelog ownership from SA to the DB owner role.
-- Skipped automatically on fresh databases where ddm_db_changelog does not yet exist.

--changeset platform:digital-document-migrate-ddm-changelog-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='ddm_db_changelog'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${digitalDocumentRoleName}'
ALTER TABLE public.ddm_db_changelog      OWNER TO ${digitalDocumentRoleName};
ALTER TABLE public.ddm_db_changelog_lock OWNER TO ${digitalDocumentRoleName};

--changeset platform:digital-document-grant-public-schema-privileges labels:"migrate-changelog-ownership"
GRANT USAGE, CREATE ON SCHEMA public TO ${digitalDocumentRoleName};
