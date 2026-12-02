--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-other-extensions labels:"shared,drdp"
-- extension pg_stat_statements
create extension if not exists pg_stat_statements;
