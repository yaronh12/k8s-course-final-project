{{/*
Chart fullname
*/}}
{{- define "todolist.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "todolist.labels" -}}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Frontend labels
*/}}
{{- define "todolist.frontend.labels" -}}
{{ include "todolist.labels" . }}
app.kubernetes.io/name: {{ .Chart.Name }}-frontend
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Frontend selector labels
*/}}
{{- define "todolist.frontend.selectorLabels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}-frontend
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
API labels
*/}}
{{- define "todolist.api.labels" -}}
{{ include "todolist.labels" . }}
app.kubernetes.io/name: {{ .Chart.Name }}-api
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
API selector labels
*/}}
{{- define "todolist.api.selectorLabels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}-api
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
MariaDB labels
*/}}
{{- define "todolist.mariadb.labels" -}}
{{ include "todolist.labels" . }}
app.kubernetes.io/name: {{ .Chart.Name }}-mariadb
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
MariaDB selector labels
*/}}
{{- define "todolist.mariadb.selectorLabels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}-mariadb
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Service names
*/}}
{{- define "todolist.mariadb.serviceName" -}}
{{- printf "%s-mariadb" (include "todolist.fullname" .) }}
{{- end }}

{{- define "todolist.api.serviceName" -}}
{{- printf "%s-api" (include "todolist.fullname" .) }}
{{- end }}

{{- define "todolist.frontend.serviceName" -}}
{{- printf "%s-frontend" (include "todolist.fullname" .) }}
{{- end }}
