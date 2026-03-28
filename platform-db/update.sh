#!/bin/bash -ev
lb_params="--logLevel=info --databaseChangeLogTableName=ddm_db_changelog --databaseChangeLogLockTableName=ddm_db_changelog_lock"
reg_path="currentSchema=public,registry"
clusterName="${clusterName//-/_}"
environment="${environment//-/_}"

#Master platform
liquibase \
  --contexts="pub" \
  $lb_params \
  --changeLogFile=changesets/postgres-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/postgres$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

liquibase \
  $lb_params \
  --changeLogFile=changesets/audit-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_audit$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

liquibase \
  $lb_params \
  --changeLogFile=changesets/settings-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_settings$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

liquibase \
  $lb_params \
  --changeLogFile=changesets/excerpt-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_excerpt$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

liquibase \
  $lb_params \
  --changeLogFile=changesets/process_history-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_process_history$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

liquibase \
  $lb_params \
  --changeLogFile=changesets/notifications-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_notifications$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

liquibase \
  $lb_params \
  --changeLogFile=changesets/camunda-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_camunda$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '?sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

# #Replica platform (commented until we use analitics db)
# liquibase --contexts="sub" $lb_params --changeLogFile=changesets/postgres-changelog.xml \
#     --username=$DB_NAME_AN --password=$DB_PASS_AN --url=$replicaDBurl/postgres update

#Master Registry
liquibase \
  --contexts="pub" \
  $lb_params \
  --changeLogFile=changesets/registry-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${dbName}?${reg_path}$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '&sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update

# #Replica Registry (commented until we use analitics db)
# liquibase --contexts="sub" $lb_params --changeLogFile=changesets/registry-changelog.xml \
#     --username=$DB_NAME_AN --password=$DB_PASS_AN --url=$replicaDBurl/${dbName}?${reg_path} update

#Master registry-template
liquibase \
  --contexts="pub,template" \
  $lb_params \
  --changeLogFile=changesets/registry-changelog.xml \
  --username="${DB_NAME_OP}" \
  --password="${DB_PASS_OP}" \
  --url="jdbc:postgresql://${masterDBurl}/${clusterName}_${environment}_registry_template?${reg_path}$([[ "${DB_SSL_ENABLED:-false}" == "true" ]] && echo '&sslmode=verify-full&sslrootcert=/liquibase/certs/ca.crt&sslcert=/liquibase/certs/client.crt&sslkey=/liquibase/certs/client.key')" \
  update
