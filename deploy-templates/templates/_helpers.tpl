{{- define "registry-postgres.auditDatabaseName" }}
{{- if .Values.auditDbName }}
{{- printf "%s" .Values.auditDbName }}
{{- else }}
{{- $normalizeClusterName := replace "-" "_" .Values.clusterName }}
{{- $normalizeNamespace := replace "-" "_" .Release.Namespace }}
{{- printf "%s_%s_%s" $normalizeClusterName $normalizeNamespace "audit" }}
{{- end }}

{{- end }}

{{- define "registry-postgres.certificate.postgresSecretName" -}}
{{- printf "%s-client-tls-postgres" (default .Chart.Name .Values.name) | trunc 63 | trimSuffix "-" -}}
{{- end }}
