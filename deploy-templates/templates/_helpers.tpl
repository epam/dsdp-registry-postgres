{{- define "registry-postgres.auditDatabaseName" }}
{{- if .Values.auditDbName }}
{{- printf "%s" .Values.auditDbName }}
{{- else }}
{{- $normalizeClusterName := replace "-" "_" .Values.clusterName }}
{{- $normalizeNamespace := replace "-" "_" .Release.Namespace }}
{{- printf "%s_%s_%s" $normalizeClusterName $normalizeNamespace "audit" }}
{{- end }}
{{- end }}
