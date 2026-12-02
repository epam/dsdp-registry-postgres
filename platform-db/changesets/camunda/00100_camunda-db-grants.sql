--liquibase formatted sql
--changeset platform:${clusterName}-${environment}-grant-camunda-privileges runInTransaction:false context:"pub"
--validCheckSum: ANY
GRANT USAGE ON SCHEMA public TO ${camundaRoleName};
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ${camundaRoleName};
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO ${camundaRoleName};

ALTER DEFAULT PRIVILEGES FOR ROLE admin IN SCHEMA public
GRANT ALL ON TABLES TO ${camundaRoleName};

ALTER DEFAULT PRIVILEGES FOR ROLE admin IN SCHEMA public
GRANT ALL ON SEQUENCES TO ${camundaRoleName};
