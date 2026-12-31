# Metrics Server

Metrics Server collects recent node and pod resource usage for Kubernetes and
dashboards. It is not a historical monitoring or alerting system.

Install the `metrics-server` chart version `3.14.0` from
`https://kubernetes-sigs.github.io/metrics-server/` in `kube-system` using
`values.yaml`. Check `kubectl top nodes` and `kubectl top pods -A` after the
service starts.

Talos nodes request signed kubelet serving certificates using the bootstrap
machine configuration patch. Certificates are checked against each node identity
and address before approval. The initial certificates were issued manually. The pinned approver in
`../kubelet-serving-cert-approver/` is installed and approves these requests. Metrics Server
uses normal TLS verification; it does not use --kubelet-insecure-tls.

The initial kubelet certificates expire in December 2027. Before then, confirm with
`kubectl get csr` that renewals are being approved.
See https://docs.siderolabs.com/kubernetes-guides/monitoring-and-observability/deploy-metrics-server.
