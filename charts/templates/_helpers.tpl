{{/* Common labels for wrapper-owned objects, separate from upstream helpers. */}}
{{- define "oauth2-proxy-wrapper.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{- end -}}

{{/* Shared spec for the two independently enabled secret mappings. */}}
{{- define "oauth2-proxy-wrapper.secret" -}}
{{- $root := .root -}}
{{- $secret := .secret -}}
{{- $feature := .feature -}}
apiVersion: secrets.infisical.com/v1beta1
kind: InfisicalStaticSecret
metadata:
  name: {{ $secret.secretName }}
  namespace: {{ $root.Release.Namespace }}
  labels:
    {{- include "oauth2-proxy-wrapper.labels" $root | nindent 4 }}
spec:
  infisicalAuthRef:
    name: {{ required (printf "infisical.authRef.name is required when %s is enabled" $feature) $root.Values.infisical.authRef.name | quote }}
    namespace: {{ required (printf "infisical.authRef.namespace is required when %s is enabled" $feature) $root.Values.infisical.authRef.namespace | quote }}
  syncOptions:
    refreshInterval: {{ $secret.refreshInterval | quote }}
  sources:
    - projectSlug: {{ required (printf "infisical.projectSlug is required when %s is enabled" $feature) $root.Values.infisical.projectSlug | quote }}
      environmentSlug: {{ required (printf "infisical.environmentSlug is required when %s is enabled" $feature) $root.Values.infisical.environmentSlug | quote }}
      secretPath: {{ $secret.secretPath | quote }}
      recursive: {{ $secret.recursive }}
  targets:
    - name: {{ $secret.secretName }}
      namespace: {{ $root.Release.Namespace }}
      kind: Secret
      secretType: Opaque
      creationPolicy: Orphan
      metadata:
        labels: {}
        annotations: {}
      template:
        engineVersion: v1
        data:
          {{- range $key, $source := $secret.keys }}
          {{ $key }}: {{ printf "{{ .%s.Value }}" $source | quote }}
          {{- end }}
{{- end -}}

{{/* Active profile: global.activeProfile wins over activeProfile. */}}
{{- define "oauth2-proxy-wrapper.activeProfile" -}}
{{- dig "activeProfile" "" (.Values.global | default dict) | default .Values.activeProfile -}}
{{- end -}}
