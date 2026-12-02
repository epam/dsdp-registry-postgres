--liquibase formatted sql
--changeset platform:change-privileges-for-worker
--validCheckSum: ANY
revoke all on excerpt_template from ${excerptWorkName};
revoke all on excerpt_record from ${excerptWorkName};

grant update on excerpt_record to ${excerptSvcName};