-- liquibase formatted sql

--changeset platform:${clusterName}-${environment}-bp-settings-create-delegation
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'delegation'
CREATE TABLE IF NOT EXISTS delegation (
    id            UUID                        NOT NULL,
    created_at    TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    updated_at    TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    company_voen  VARCHAR(255)                NOT NULL,
    version       BIGINT                      NOT NULL,
    director_id   UUID                        NOT NULL,
    employee_id   UUID                        NOT NULL,
    CONSTRAINT delegation_pkey PRIMARY KEY (id)
);

--changeset platform:${clusterName}-${environment}-bp-settings-create-delegation-service
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'delegation_service'
CREATE TABLE IF NOT EXISTS delegation_service (
    id            UUID         NOT NULL,
    end_date      TIMESTAMP WITHOUT TIME ZONE,
    service_id    VARCHAR(255) NOT NULL,
    start_date    TIMESTAMP WITHOUT TIME ZONE,
    delegation_id UUID         NOT NULL,
    CONSTRAINT delegation_service_pkey PRIMARY KEY (id)
);

--changeset platform:${clusterName}-${environment}-bp-settings-create-employee
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'employee'
CREATE TABLE IF NOT EXISTS employee (
    id                UUID         NOT NULL,
    created_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    updated_at        TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    dek_version       INTEGER,
    encrypted_payload TEXT         NOT NULL,
    index             UUID,
    iv                VARCHAR(255),
    wrapped_dek       TEXT,
    CONSTRAINT employee_pkey PRIMARY KEY (id)
);

--changeset platform:${clusterName}-${environment}-bp-settings-idx-delegation-employee
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_delegation_employee'
CREATE INDEX idx_delegation_employee ON delegation (employee_id);

--changeset platform:${clusterName}-${environment}-bp-settings-uc-delegation-voen-employee runOnChange:true
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.table_constraints WHERE constraint_schema = 'public' AND constraint_name = 'uc_delegation_voen_employee'
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'delegation' AND column_name = 'company_voen'
ALTER TABLE delegation ADD CONSTRAINT uc_delegation_voen_employee UNIQUE (company_voen, employee_id);

--changeset platform:${clusterName}-${environment}-bp-settings-idx-delegation-service-delegation
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_indexes WHERE schemaname = 'public' AND indexname = 'idx_delegation_service_delegation'
CREATE INDEX idx_delegation_service_delegation ON delegation_service (delegation_id);

--changeset platform:${clusterName}-${environment}-bp-settings-uc-delegation-service
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.table_constraints WHERE constraint_schema = 'public' AND constraint_name = 'uc_delegation_service_delegation_service'
ALTER TABLE delegation_service ADD CONSTRAINT uc_delegation_service_delegation_service UNIQUE (delegation_id, service_id);

--changeset platform:${clusterName}-${environment}-bp-settings-uc-employee-index
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.table_constraints WHERE constraint_schema = 'public' AND constraint_name = 'uc_employee_index'
ALTER TABLE employee ADD CONSTRAINT uc_employee_index UNIQUE (index);

--changeset platform:${clusterName}-${environment}-bp-settings-fk-delegation-service-delegation
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.table_constraints WHERE constraint_schema = 'public' AND constraint_name = 'fk_delegation_service_delegation'
ALTER TABLE delegation_service ADD CONSTRAINT fk_delegation_service_delegation
    FOREIGN KEY (delegation_id) REFERENCES delegation (id) ON UPDATE NO ACTION ON DELETE NO ACTION;

--changeset platform:${clusterName}-${environment}-bp-settings-fk-delegation-director
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.table_constraints WHERE constraint_schema = 'public' AND constraint_name = 'fk_delegation_director'
ALTER TABLE delegation ADD CONSTRAINT fk_delegation_director
    FOREIGN KEY (director_id) REFERENCES employee (id) ON UPDATE NO ACTION ON DELETE NO ACTION;

--changeset platform:${clusterName}-${environment}-bp-settings-fk-delegation-employee
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.table_constraints WHERE constraint_schema = 'public' AND constraint_name = 'fk_delegation_employee'
ALTER TABLE delegation ADD CONSTRAINT fk_delegation_employee
    FOREIGN KEY (employee_id) REFERENCES employee (id) ON UPDATE NO ACTION ON DELETE NO ACTION;

--changeset platform:${clusterName}-${environment}-bp-settings-create-pg-stat-views runOnChange:true
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_extension WHERE extname='pg_stat_statements'
CREATE OR REPLACE VIEW pg_stat_statements AS
    SELECT userid, dbid, toplevel, queryid, query, plans,
           total_plan_time, min_plan_time, max_plan_time, mean_plan_time, stddev_plan_time,
           calls, total_exec_time, min_exec_time, max_exec_time, mean_exec_time, stddev_exec_time,
           rows, shared_blks_hit, shared_blks_read, shared_blks_dirtied, shared_blks_written,
           local_blks_hit, local_blks_read, local_blks_dirtied, local_blks_written,
           temp_blks_read, temp_blks_written,
           shared_blk_read_time, shared_blk_write_time, local_blk_read_time, local_blk_write_time,
           temp_blk_read_time, temp_blk_write_time,
           wal_records, wal_fpi, wal_bytes, wal_buffers_full,
           jit_functions, jit_generation_time, jit_inlining_count, jit_inlining_time,
           jit_optimization_count, jit_optimization_time, jit_emission_count, jit_emission_time,
           jit_deform_count, jit_deform_time,
           parallel_workers_to_launch, parallel_workers_launched,
           stats_since, minmax_stats_since
    FROM pg_stat_statements(true)
         pg_stat_statements(userid, dbid, toplevel, queryid, query, plans,
           total_plan_time, min_plan_time, max_plan_time, mean_plan_time, stddev_plan_time,
           calls, total_exec_time, min_exec_time, max_exec_time, mean_exec_time, stddev_exec_time,
           rows, shared_blks_hit, shared_blks_read, shared_blks_dirtied, shared_blks_written,
           local_blks_hit, local_blks_read, local_blks_dirtied, local_blks_written,
           temp_blks_read, temp_blks_written,
           shared_blk_read_time, shared_blk_write_time, local_blk_read_time, local_blk_write_time,
           temp_blk_read_time, temp_blk_write_time,
           wal_records, wal_fpi, wal_bytes, wal_buffers_full,
           jit_functions, jit_generation_time, jit_inlining_count, jit_inlining_time,
           jit_optimization_count, jit_optimization_time, jit_emission_count, jit_emission_time,
           jit_deform_count, jit_deform_time,
           parallel_workers_to_launch, parallel_workers_launched,
           stats_since, minmax_stats_since);

CREATE OR REPLACE VIEW pg_stat_statements_info AS
    SELECT dealloc, stats_reset
    FROM pg_stat_statements_info() pg_stat_statements_info(dealloc, stats_reset);
