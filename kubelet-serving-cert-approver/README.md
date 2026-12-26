# Kubelet serving certificate approver

`standalone-install-v0.12.1.yaml` is the pinned upstream manifest retained for
review. It is not installed. It grants a controller cluster-wide permission to
approve kubelet serving certificate requests, so assess and explicitly approve
that change before installation. The current kubelet certificates are checked
and approved individually. See `../metrics-server/README.md` for context.
