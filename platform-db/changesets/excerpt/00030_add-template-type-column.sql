--liquibase formatted sql
--changeset platform:add-template-type-column
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.columns WHERE (table_name='excerpt_template' AND column_name='template_type') OR (table_name='excerpt_record' AND column_name='excerpt_type')
ALTER TABLE excerpt_template ADD COLUMN template_type text not null default 'pdf';
ALTER TABLE excerpt_template ALTER COLUMN template_type drop default;
ALTER TABLE excerpt_record ADD COLUMN excerpt_type text not null default 'pdf';
ALTER TABLE excerpt_record ALTER COLUMN excerpt_type drop default;