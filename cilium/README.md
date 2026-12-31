# Cilium platform networking

`l2-announcement.yaml` configures the permissions and L2 announcement policy
for selected private Services. The matching environment-specific address pool is
`plutarch-config/platform/management/cilium/load-balancer-address-pool.yaml`.

Cilium installation and agent configuration are in `plutarch-bootstrap/cilium`.
For existing clusters, activate changes with a controlled rollout and verify the
agents, operator, service addresses and leases. `gateway/README.md` describes
Gateway API resources and cross-namespace application routes. CoreDNS resources
are in `../coredns/`.
