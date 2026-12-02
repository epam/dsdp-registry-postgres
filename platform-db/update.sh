#!/usr/bin/env bash
#
# Run Liquibase migrations for platform databases.
#
# When DRDP_ENABLED=true, postgres create scripts and DB migrations are split
# across shared and dedicated (PostGIS) Postgres instances.

set -euo pipefail

readonly LB_PARAMS=(
  --logLevel=info
  --databaseChangeLogTableName=ddm_db_changelog
  --databaseChangeLogLockTableName=ddm_db_changelog_lock
)
readonly REG_PATH='currentSchema=public,registry'
readonly SHARED_SSL_CERTS_DIR="${SHARED_SSL_CERTS_DIR:-/liquibase/certs}"
readonly DRDP_SSL_CERTS_DIR="${DRDP_SSL_CERTS_DIR:-/liquibase/certs-drdp}"

clusterName="${clusterName//-/_}"
environment="${environment//-/_}"
drdp_enabled="${DRDP_ENABLED:-false}"

#######################################
# Print an error message to stderr.
# Arguments:
#   Message to print.
#######################################
err() {
  echo "[$(date +'%Y-%m-%dT%H:%M:%S%z')]: $*" >&2
}

#######################################
# Build JDBC SSL query prefix (?...) for the given certs directory.
# Arguments:
#   Certs directory path.
# Outputs:
#   SSL query string or empty string.
#######################################
ssl_query_prefix() {
  local certs_dir="${1:-${SHARED_SSL_CERTS_DIR}}"
  if [[ "${DB_SSL_ENABLED:-false}" == 'true' ]]; then
    printf '?sslmode=verify-full&sslrootcert=%s/ca.crt&sslcert=%s/client.crt&sslkey=%s/client.key' \
      "${certs_dir}" "${certs_dir}" "${certs_dir}"
  fi
}

#######################################
# Build JDBC SSL query suffix (&...) for the given certs directory.
# Arguments:
#   Certs directory path.
# Outputs:
#   SSL query string or empty string.
#######################################
ssl_query_suffix() {
  local certs_dir="${1:-${SHARED_SSL_CERTS_DIR}}"
  if [[ "${DB_SSL_ENABLED:-false}" == 'true' ]]; then
    printf '&sslmode=verify-full&sslrootcert=%s/ca.crt&sslcert=%s/client.crt&sslkey=%s/client.key' \
      "${certs_dir}" "${certs_dir}" "${certs_dir}"
  fi
}

#######################################
# Build a JDBC PostgreSQL URL.
# Arguments:
#   Host and port (host:port).
#   Database name.
#   SSL certs directory.
#   Optional query prefix (? or empty).
#######################################
jdbc_url() {
  local host_port="$1"
  local database="$2"
  local certs_dir="$3"
  local prefix="${4:-}"

  if [[ -n "${prefix}" ]]; then
    echo "jdbc:postgresql://${host_port}/${database}${prefix}"
    return
  fi

  echo "jdbc:postgresql://${host_port}/${database}$(ssl_query_prefix "${certs_dir}")"
}

#######################################
# Run liquibase update for a changelog against a database.
# Arguments:
#   Changelog file path.
#   JDBC URL.
#   Database username.
#   Database password.
#   Optional liquibase contexts.
#   Optional liquibase label filter.
#######################################
run_liquibase_update() {
  local changelog="$1"
  local url="$2"
  local username="$3"
  local password="$4"
  local contexts="${5:-}"
  local label_filter="${6:-}"
  local -a cmd=(liquibase "${LB_PARAMS[@]}" update)

  if [[ -n "${contexts}" ]]; then
    cmd+=(--contexts="${contexts}")
  fi
  if [[ -n "${label_filter}" ]]; then
    cmd+=(--label-filter="${label_filter}")
  fi

  cmd+=(
    --changeLogFile="${changelog}"
    --username="${username}"
    --password="${password}"
    --url="${url}"
  )

  "${cmd[@]}"
}

#######################################
# Run platform database changelogs.
# Each database is migrated under its own owner role.
# Owner role credentials are read from env vars injected by the Helm job
# Arguments:
#   Host and port (host:port).
#   SSL certs directory.
#######################################
run_platform_dbs() {
  local host_port="$1"
  local certs_dir="$2"
  local db_prefix="${clusterName}_${environment}"

  run_liquibase_update \
    'changesets/audit-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_audit" "${certs_dir}")" \
    "${anAdmName}" "${anAdmPass}"

  run_liquibase_update \
    'changesets/settings-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_settings" "${certs_dir}")" \
    "${settRoleName}" "${settRolePass}"

  run_liquibase_update \
    'changesets/excerpt-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_excerpt" "${certs_dir}")" \
    "${excerptRoleName}" "${excerptRolePass}"

  run_liquibase_update \
    'changesets/process_history-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_process_history" "${certs_dir}")" \
    "${processHistoryRoleName}" "${processHistoryRolePass}"

  run_liquibase_update \
    'changesets/notifications-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_notifications" "${certs_dir}")" \
    "${notificationRoleName}" "${notificationRolePass}"

  run_liquibase_update \
    'changesets/camunda-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_camunda" "${certs_dir}")" \
    "${camundaRoleName}" "${camundaRolePass}"

  run_liquibase_update \
    'changesets/contact_us-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_contact_us" "${certs_dir}")" \
    "${contactUsRoleName}" "${contactUsRolePass}"

  run_liquibase_update \
    'changesets/digital-document-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_digital_document" "${certs_dir}")" \
    "${digitalDocumentRoleName}" "${digitalDocumentRolePass}"

  run_liquibase_update \
    'changesets/strapi-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_strapi" "${certs_dir}")" \
    "${strapiRoleName}" "${strapiRolePass}"

  run_liquibase_update \
    'changesets/bp_settings-changelog.xml' \
    "$(jdbc_url "${host_port}" "${db_prefix}_bp_settings" "${certs_dir}")" \
    "${bpSettingsRoleName}" "${bpSettingsRolePass}"
}

#######################################
# Run registry database changelogs.
# Arguments:
#   Host and port (host:port).
#   Database username.
#   Database password.
#   SSL certs directory.
#######################################
run_registry_dbs() {
  local host_port="$1"
  local username="$2"
  local password="$3"
  local certs_dir="$4"
  local template_db="${clusterName}_${environment}_registry_template"
  local registry_url
  local template_url

  registry_url="$(jdbc_url \
    "${host_port}" "${dbName}" "${certs_dir}" "?${REG_PATH}")"
  registry_url="${registry_url}$(ssl_query_suffix "${certs_dir}")"

  template_url="$(jdbc_url \
    "${host_port}" "${template_db}" "${certs_dir}" "?${REG_PATH}")"
  template_url="${template_url}$(ssl_query_suffix "${certs_dir}")"

  run_liquibase_update \
    'changesets/registry-changelog.xml' \
    "${registry_url}" \
    "${username}" "${password}" \
    'pub'

  run_liquibase_update \
    'changesets/registry-changelog.xml' \
    "${template_url}" \
    "${username}" "${password}" \
    'pub,template'
}

#######################################
# Run postgres-changelog.xml against the postgres database.
# Arguments:
#   Host and port (host:port).
#   Database username.
#   Database password.
#   SSL certs directory.
#   Liquibase contexts.
#   Optional liquibase label filter.
#######################################
run_postgres_changelog() {
  local host_port="$1"
  local username="$2"
  local password="$3"
  local certs_dir="$4"
  local contexts="$5"
  local label_filter="${6:-}"

  run_liquibase_update \
    'changesets/postgres-changelog.xml' \
    "$(jdbc_url "${host_port}" 'postgres' "${certs_dir}")" \
    "${username}" "${password}" \
    "${contexts}" "${label_filter}"
}

#######################################
# Run migrations on a single shared Postgres instance.
#######################################
run_migrate_changelog_ownership() {
  local host_port="$1"
  local username="$2"
  local password="$3"
  local certs_dir="$4"
  local db_prefix="${clusterName}_${environment}"

  echo '[INFO] Migrating ddm_db_changelog ownership to DB owner roles'

  local entry changelog db_suffix
  for entry in \
    'changesets/audit-changelog.xml:audit' \
    'changesets/settings-changelog.xml:settings' \
    'changesets/excerpt-changelog.xml:excerpt' \
    'changesets/process_history-changelog.xml:process_history' \
    'changesets/notifications-changelog.xml:notifications' \
    'changesets/camunda-changelog.xml:camunda' \
    'changesets/contact_us-changelog.xml:contact_us' \
    'changesets/digital-document-changelog.xml:digital_document' \
    'changesets/strapi-changelog.xml:strapi' \
    'changesets/bp_settings-changelog.xml:bp_settings'
  do
    changelog="${entry%%:*}"
    db_suffix="${entry##*:}"
    run_liquibase_update \
      "${changelog}" \
      "$(jdbc_url "${host_port}" "${db_prefix}_${db_suffix}" "${certs_dir}")" \
      "${username}" "${password}" \
      '' '@migrate-changelog-ownership'
  done
}

#######################################
# Run migrations on a single shared Postgres instance.
# changelog ownership migration runs first under SA before switching to owner roles.
#######################################
run_single_instance() {
  #remove after moving to DBA provisioned postgres instances
  run_postgres_changelog \
    "${masterDBurl}" "${DB_NAME_OP}" "${DB_PASS_OP}" \
    "${SHARED_SSL_CERTS_DIR}" 'pub'
  #end
  #remove provisioning changes to all clusters before moving to DBA provisioned postgres instances
  if [[ -n "${DB_NAME_OP:-}" && -n "${DB_PASS_OP:-}" ]]; then
    run_migrate_changelog_ownership \
      "${masterDBurl}" "${DB_NAME_OP}" "${DB_PASS_OP}" "${SHARED_SSL_CERTS_DIR}"
  fi
  #end
  run_platform_dbs "${masterDBurl}" "${SHARED_SSL_CERTS_DIR}"
}

#######################################
# Run migrations split across shared and dedicated Postgres instances.
#######################################
run_drdp_instances() {
  local required_var
  local -a required_vars=(
    DRDP_MASTER_DB_URL
    DRDP_DB_NAME_OP
    DRDP_DB_PASS_OP
  )

  for required_var in "${required_vars[@]}"; do
    if [[ -z "${!required_var:-}" ]]; then
      err "DRDP_ENABLED=true requires ${required_var} to be set"
      exit 1
    fi
  done

  echo '[INFO] DRDP_ENABLED=true: running shared + dedicated (drdp) Liquibase phases'

  run_postgres_changelog \
    "${masterDBurl}" "${DB_NAME_OP}" "${DB_PASS_OP}" \
    "${SHARED_SSL_CERTS_DIR}" 'pub' 'shared'

  run_migrate_changelog_ownership \
    "${masterDBurl}" "${DB_NAME_OP}" "${DB_PASS_OP}" "${SHARED_SSL_CERTS_DIR}"

  run_platform_dbs "${masterDBurl}" "${SHARED_SSL_CERTS_DIR}"

  run_postgres_changelog \
    "${DRDP_MASTER_DB_URL}" "${DRDP_DB_NAME_OP}" "${DRDP_DB_PASS_OP}" \
    "${DRDP_SSL_CERTS_DIR}" 'pub,sub,drdp' 'drdp'

  run_registry_dbs \
    "${DRDP_MASTER_DB_URL}" "${DRDP_DB_NAME_OP}" "${DRDP_DB_PASS_OP}" \
    "${DRDP_SSL_CERTS_DIR}"
}

#######################################
# Entry point.
#######################################
main() {
  if [[ "${drdp_enabled}" == 'true' ]]; then
    run_drdp_instances
    return
  fi

  run_single_instance
}

main "$@"
