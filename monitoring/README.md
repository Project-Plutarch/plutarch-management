# Monitoring

Metrics, alerts and logs: kube-prometheus-stack 96.11.1 (Prometheus, Alertmanager, Grafana),
Loki (grafana-community chart 22.8.1), Alloy 1.17.0 and the blackbox exporter.

Alerts are shown in Grafana and Alertmanager only. Metrics are kept 15 days and logs 30 days.

Install order: `namespace.yaml`, `storage-class.yaml`, the Helm releases `monitoring`
(kube-prometheus-stack), `loki`, `alloy` and `blackbox-exporter` with the matching values files,
then `targets.yaml` and `rules.yaml`. Environment settings for Grafana (address and sign-in) belong
in the private configuration.

Vault audit entries reach Loki only if Vault also has an audit device writing to `stdout`.
Because logs can include audit data, limit Grafana access to administrators.

Talos node service logs are not collected.

## Talos control-plane metrics

`talos-control-plane-metrics.yaml` opens the etcd, controller-manager and scheduler metrics endpoints; with the
Terraform module, pass it in `control_plane_patches`. The etcd setting only takes effect after each node restarts
(restart one at a time; a restarted Vault pod needs unsealing). Set `kubeEtcd.endpoints` to the node addresses
in your private values.
