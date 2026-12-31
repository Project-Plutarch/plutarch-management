# Longhorn storage

`values.yaml` contains the reusable Longhorn chart settings and
`storage-class.yaml` defines the storage class. Environment-specific node
settings live in `plutarch-config/platform/management/longhorn/`.

Review node disk capacity, replica placement and the private settings before
applying changes. Check volume health and storage class behaviour afterwards.
