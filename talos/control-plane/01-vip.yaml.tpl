---
# yaml-language-server: $schema=https://raw.githubusercontent.com/siderolabs/talos/v1.15.0/website/content/v1.15/schemas/config.schema.json
apiVersion: v1alpha1
kind: Layer2VIPConfig
name: {{ .Data.vip }}
link: {{ .Node.Data.link }}
