-- liquibase formatted sql

-- One-time migration: transfer ddm_db_changelog ownership from SA to the DB owner role.
-- Skipped automatically on fresh databases where ddm_db_changelog does not yet exist.

--changeset platform:process-history-migrate-ddm-changelog-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='ddm_db_changelog'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${processHistoryRoleName}'
ALTER TABLE public.ddm_db_changelog      OWNER TO ${processHistoryRoleName};
ALTER TABLE public.ddm_db_changelog_lock OWNER TO ${processHistoryRoleName};

--changeset platform:process-history-grant-public-schema-privileges labels:"migrate-changelog-ownership"
GRANT USAGE, CREATE ON SCHEMA public TO ${processHistoryRoleName};

--changeset platform:process-history-grant-service-table-privileges labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:2 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name IN ('bpm_history_process', 'bpm_history_task')
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${processHistorySvcName}'
GRANT SELECT, INSERT, UPDATE ON public.bpm_history_process, public.bpm_history_task TO ${processHistorySvcName};
