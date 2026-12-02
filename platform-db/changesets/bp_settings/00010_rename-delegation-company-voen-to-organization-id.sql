--liquibase formatted sql
--changeset platform:rename-delegation-company-voen-to-organization-id
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:1 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = 'public' AND table_name = 'delegation' AND column_name = 'company_voen'
alter table public.delegation rename column company_voen to organization_id;
alter table public.delegation rename constraint uc_delegation_voen_employee to uc_delegation_organization_id_employee;
--rollback alter table public.delegation rename constraint uc_delegation_organization_id_employee to uc_delegation_voen_employee;
--rollback alter table public.delegation rename column organization_id to company_voen;
