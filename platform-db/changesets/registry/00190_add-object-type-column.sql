--liquibase formatted sql
--changeset platform:create-type-object
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM pg_type WHERE typname='type_object'
CREATE TYPE type_object AS ENUM ('table','search_condition');

--liquibase formatted sql
--changeset platform:add-object-type-column
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='public' AND table_name='ddm_role_permission' AND column_name='object_type'
ALTER TABLE public.ddm_role_permission ADD COLUMN object_type TYPE_OBJECT NOT NULL DEFAULT 'table';