# CloudNativePG

CloudNativePG is used to manage Authentik's PostgreSQL cluster. Its operator is
cluster-scoped and remains a separate Argo CD Application, defined in
`argocd-application.yaml` in this directory. The Authentik database definition
is in `../postgres.yaml`.

The operator uses chart 0.30.0 and is managed by a manual-sync Argo CD Application. Its installed CRDs are intentionally excluded from the Application using `crds.create: false`: their size exceeds the annotation limit with Argo CD's default client-side apply. They were installed with the chart and must be upgraded separately using a reviewed, tested procedure before changing the operator version. Do not prune or delete them: database resources depend on them.

Argo CD owns the operator chart resources, but Helm's release history does not reflect subsequent Argo CD syncs. Avoid independent Helm upgrades, and compare the Application values with the bootstrap values before making changes.
