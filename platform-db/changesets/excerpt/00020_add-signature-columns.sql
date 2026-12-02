--liquibase formatted sql
--changeset platform:add-signature-columns
--validCheckSum: ANY
--preconditions onFail:MARK_RAN
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.columns WHERE table_name='excerpt_record' AND column_name='x_digital_signature'
ALTER TABLE excerpt_record
    ADD COLUMN x_digital_signature text null,
    ADD COLUMN x_digital_signature_derived text null;