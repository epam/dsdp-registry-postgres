-- liquibase formatted sql

-- One-time migration: transfer ddm_db_changelog ownership from SA to the DB owner role.
-- Skipped automatically on fresh databases where ddm_db_changelog does not yet exist.

--changeset platform:camunda-migrate-ddm-changelog-ownership labels:"migrate-changelog-ownership"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public' AND table_name='ddm_db_changelog'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM pg_roles WHERE rolname='${camundaRoleName}'
ALTER TABLE public.ddm_db_changelog      OWNER TO ${camundaRoleName};
ALTER TABLE public.ddm_db_changelog_lock OWNER TO ${camundaRoleName};

--changeset platform:camunda-migrate-application-table-ownership labels:"migrate-changelog-ownership" splitStatements:false
DO $$ DECLARE app_table record; BEGIN
  FOR app_table IN SELECT tablename FROM pg_tables WHERE schemaname = 'public'
  LOOP EXECUTE format('ALTER TABLE public.%I OWNER TO %I', app_table.tablename, '${camundaRoleName}'); END LOOP;
END $$;

--changeset platform:camunda-grant-public-schema-privileges labels:"migrate-changelog-ownership"
GRANT USAGE, CREATE ON SCHEMA public TO ${camundaRoleName};
