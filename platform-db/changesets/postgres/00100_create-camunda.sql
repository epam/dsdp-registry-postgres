--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-create-camunda-db runInTransaction:false context:"pub"
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_database where datname='camunda'
create database ${clusterName}_${environment}_camunda with owner=${pubUser};
