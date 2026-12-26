# Plutarch platform

Reusable definitions are grouped by application: cert-manager, Cilium,
CoreDNS, Headlamp, the kubelet certificate approver, Longhorn, Metrics Server
and Vault. The Cilium gateway
subdirectory contains shared gateway resources and pinned Gateway API CRDs.
Application-specific private routes and environment settings are kept with the
corresponding applications in the sibling `plutarch-config` repository.

See each component's README and `AGENTS.md` for the organisation convention.
