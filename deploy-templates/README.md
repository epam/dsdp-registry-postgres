# registry-postgres

![Version: 0.3.2](https://img.shields.io/badge/Version-0.3.2-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 5.1.0](https://img.shields.io/badge/AppVersion-5.1.0-informational?style=flat-square)

Helm chart with custom resources for Postgres clusters deploying using the open source Postgres Operator from Crunchy Data

**Homepage:** <https://github.com/epam/dsdp-registry-postgres>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| DEV Team |  |  |

## Source Code

* <https://github.com/epam/dsdp-registry-postgres>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| auditDbName | string | `nil` |  |
| certificate.issuerName | string | `""` |  |
| certificate.postgres.enabled | bool | `false` |  |
| clusterName | string | `"dev"` |  |
| container.resources.requests.cpu | string | `"100m"` |  |
| container.resources.requests.memory | string | `"1Gi"` |  |
| container.securityContext.runAsGroup | int | `999` |  |
| container.securityContext.runAsNonRoot | bool | `true` |  |
| container.securityContext.runAsUser | int | `999` |  |
| dbchecker.enabled | bool | `true` |  |
| dbchecker.image.pullPolicy | string | `"IfNotPresent"` |  |
| dbchecker.image.repository | string | `"busybox"` |  |
| dbchecker.image.tag | float | `1.32` |  |
| dbchecker.resources.limits.cpu | string | `"20m"` |  |
| dbchecker.resources.limits.memory | string | `"32Mi"` |  |
| dbchecker.resources.requests.cpu | string | `"20m"` |  |
| dbchecker.resources.requests.memory | string | `"32Mi"` |  |
| dbchecker.securityContext.allowPrivilegeEscalation | bool | `false` |  |
| dbchecker.securityContext.runAsGroup | int | `1000` |  |
| dbchecker.securityContext.runAsNonRoot | bool | `true` |  |
| dbchecker.securityContext.runAsUser | int | `1000` |  |
| eso.clusterSecretStore | string | `"vault"` |  |
| eso.enabled | bool | `true` |  |
| eso.postgresSecretPath | string | `"postgres/sa-creds"` |  |
| global.imagePullSecrets | list | `[]` |  |
| global.imageRegistry | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.pullSecrets[0] | string | `"regcred"` |  |
| name | string | `"registry-postgres"` |  |
| podSecurityContext.fsGroup | int | `999` |  |
| postgresCluster.analyticalClusterSecret.name | string | `"postgresql-connection-details"` |  |
| postgresCluster.appsSecretName | string | `"postgresql-apps-secrets"` |  |
| postgresCluster.archiveSchema | string | `"archive"` |  |
| postgresCluster.cronJob.image.repository | string | `"postgres"` |  |
| postgresCluster.cronJob.image.tag | float | `18.4` |  |
| postgresCluster.cronJob.interval | int | `3` |  |
| postgresCluster.cronJob.name | string | `"operational-audit-clean"` |  |
| postgresCluster.cronJob.schedule | string | `"30 0 * * *"` |  |
| postgresCluster.dbName | string | `"registry"` |  |
| postgresCluster.jobName | string | `"run-db-scripts-job"` |  |
| postgresCluster.operationalClusterSecret.name | string | `"postgresql-connection-details"` |  |
| postgresCluster.port | int | `5432` |  |
| postgresCluster.postgresVersion | float | `18.4` |  |
| postgresCluster.pubHost | string | `"operational-primary"` |  |
| postgresCluster.pubPort | int | `5432` |  |
| postgresCluster.pubUser | string | `"postgres"` |  |
| postgresCluster.secrets.appRolesSecrets.admRole | string | `"admin_role"` |  |
| postgresCluster.secrets.appRolesSecrets.anAdm | string | `"analytics_admin"` |  |
| postgresCluster.secrets.appRolesSecrets.anRole | string | `"analytics_auditor"` |  |
| postgresCluster.secrets.appRolesSecrets.anSvc | string | `"audit_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.appRole | string | `"application_role"` |  |
| postgresCluster.secrets.appRolesSecrets.bpSettingsRole | string | `"bp_settings_role"` |  |
| postgresCluster.secrets.appRolesSecrets.bpSettingsSvc | string | `"bp_settings_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.camundaRoRole | string | `"camunda_ro_role"` |  |
| postgresCluster.secrets.appRolesSecrets.camundaRole | string | `"camunda_role"` |  |
| postgresCluster.secrets.appRolesSecrets.camundaSvc | string | `"camunda_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.contactUsRole | string | `"contact_us_role"` |  |
| postgresCluster.secrets.appRolesSecrets.contactUsSvc | string | `"contact_us_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.digitalDocumentRole | string | `"digital_document_role"` |  |
| postgresCluster.secrets.appRolesSecrets.digitalDocumentSvc | string | `"digital_document_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.excerptExporter | string | `"excerpt_exporter"` |  |
| postgresCluster.secrets.appRolesSecrets.excerptRole | string | `"excerpt_role"` |  |
| postgresCluster.secrets.appRolesSecrets.excerptSvc | string | `"excerpt_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.excerptWork | string | `"excerpt_worker_user"` |  |
| postgresCluster.secrets.appRolesSecrets.geoserverRole | string | `"geoserver_role"` |  |
| postgresCluster.secrets.appRolesSecrets.histRole | string | `"historical_data_role"` |  |
| postgresCluster.secrets.appRolesSecrets.notificationRole | string | `"notification_role"` |  |
| postgresCluster.secrets.appRolesSecrets.notificationService | string | `"notification_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.notificationTemplatePublisher | string | `"notification_template_publisher_user"` |  |
| postgresCluster.secrets.appRolesSecrets.processHistoryRole | string | `"process_history_role"` |  |
| postgresCluster.secrets.appRolesSecrets.processHistorySvc | string | `"process_history_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.redashAdminRole | string | `"redash_admin_role"` |  |
| postgresCluster.secrets.appRolesSecrets.regOwner | string | `"registry_owner_role"` |  |
| postgresCluster.secrets.appRolesSecrets.regRegulationRole | string | `"registry_regulation_management_role"` |  |
| postgresCluster.secrets.appRolesSecrets.regTemplateOwner | string | `"registry_template_owner_role"` |  |
| postgresCluster.secrets.appRolesSecrets.settRole | string | `"settings_role"` |  |
| postgresCluster.secrets.appRolesSecrets.settingsSvc | string | `"settings_service_user"` |  |
| postgresCluster.secrets.appRolesSecrets.strapiRole | string | `"strapi_role"` |  |
| postgresCluster.secrets.appRolesSecrets.strapiSvc | string | `"strapi_service_user"` |  |
| postgresCluster.ssl.defaultMode | int | `384` |  |
| postgresCluster.ssl.enabled | bool | `false` |  |