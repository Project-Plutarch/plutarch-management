# Kubelet serving certificate approver

`standalone-install-v0.12.1.yaml` is the pinned upstream manifest. It is
installed on the management and production clusters with `kubectl apply -f`;
Argo CD does not manage it. It grants a controller cluster-wide permission to
approve kubelet serving certificate requests. See `../metrics-server/README.md`
for context.
