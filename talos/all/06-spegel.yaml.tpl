---
# yaml-language-server: $schema=https://raw.githubusercontent.com/siderolabs/talos/v1.15.0/website/content/v1.15/schemas/config.schema.json
# Keep unpacked layers so Spegel can serve images to other nodes.
apiVersion: v1alpha1
kind: CRICustomizationConfig
name: spegel
content: |
  [plugins."io.containerd.cri.v1.images"]
    discard_unpacked_layers = false
---
# Pull through the node's own Spegel first. Talos deletes mirror config it
# didn't create, so Spegel can't add this itself.
# https://github.com/spegel-org/spegel/issues/1652
apiVersion: v1alpha1
kind: RegistryMirrorConfig
name: "*"
endpoints:
  - url: http://{{ .Node.IP }}:30020
