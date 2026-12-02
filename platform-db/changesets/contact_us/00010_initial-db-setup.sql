-- liquibase formatted sql

--changeset platform:contact-us-create-tables
CREATE TABLE IF NOT EXISTS support_request (
    request_id       UUID        NOT NULL,
    attachment_ids   UUID[],
    created_at       TIMESTAMP WITH TIME ZONE,
    dek_version      INTEGER,
    encrypted_payload TEXT,
    iv               VARCHAR(255),
    language         VARCHAR(255),
    status           VARCHAR(255),
    wrapped_dek      TEXT,
    CONSTRAINT support_request_pkey PRIMARY KEY (request_id)
);

CREATE TABLE IF NOT EXISTS application_digital_document (
    document_id   VARCHAR(255)             NOT NULL,
    application_id VARCHAR(255),
    created_at    TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    document_metadata JSON,
    CONSTRAINT application_digital_document_pkey PRIMARY KEY (document_id),
    CONSTRAINT application_digital_document__application_id_document_id__uk UNIQUE (application_id, document_id)
);

CREATE TABLE IF NOT EXISTS notification_template (
    id              UUID NOT NULL,
    channel         VARCHAR(255),
    checksum        VARCHAR(255),
    content         VARCHAR(255),
    created_at      TIMESTAMP WITHOUT TIME ZONE,
    ext_published_at TIMESTAMP WITHOUT TIME ZONE,
    ext_template_id VARCHAR(255),
    name            VARCHAR(255),
    title           VARCHAR(255),
    updated_at      TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT notification_template_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS notification_template_attr (
    id          UUID NOT NULL,
    name        VARCHAR(255),
    value       VARCHAR(255),
    template_id UUID,
    CONSTRAINT notification_template_attr_pkey PRIMARY KEY (id),
    CONSTRAINT notification_template_attr__template_id__fk
        FOREIGN KEY (template_id) REFERENCES notification_template (id)
);

CREATE TABLE IF NOT EXISTS inbox_notification (
    id               UUID NOT NULL,
    created_at       TIMESTAMP WITHOUT TIME ZONE,
    is_acknowledged  BOOLEAN NOT NULL,
    message          VARCHAR(255),
    recipient_id     VARCHAR(255),
    subject          VARCHAR(255),
    updated_at       TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT inbox_notification_pkey PRIMARY KEY (id)
);

--changeset platform:contact-us-create-pg-stat-views runOnChange:true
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
