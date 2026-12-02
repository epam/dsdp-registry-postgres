-- liquibase formatted sql

-- One-time migration: transfer ddm_db_changelog ownership from SA to the DB owner role.
-- Skipped automatically on fresh databases where ddm_db_changelog does not yet exist.

--changeset platform:excerpt-migrate-ddm-changelog-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='ddm_db_changelog'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${excerptRoleName}'
ALTER TABLE public.ddm_db_changelog      OWNER TO ${excerptRoleName};
ALTER TABLE public.ddm_db_changelog_lock OWNER TO ${excerptRoleName};

--changeset platform:excerpt-migrate-application-table-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:2 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name IN ('excerpt_template', 'excerpt_record')
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${excerptRoleName}'
ALTER TABLE public.excerpt_template OWNER TO ${excerptRoleName};
ALTER TABLE public.excerpt_record   OWNER TO ${excerptRoleName};

--changeset platform:excerpt-grant-public-schema-privileges labels:"migrate-changelog-ownership"
GRANT USAGE, CREATE ON SCHEMA public TO ${excerptRoleName};
