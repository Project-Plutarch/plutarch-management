# Plutarch management

Shared services for Plutarch, running on the management cluster. Each folder is one component.

| Folder | Purpose |
|---|---|
| `argocd` | Deploys applications from Git; `applications/` holds the definitions |
| `authentik` | Sign-in, with its PostgreSQL operator in `cloudnative-pg/` |
| `cert-manager` | Issues and renews certificates |
| `cilium` | Service addresses and the shared gateway |
| `coredns` | Private DNS |
| `headlamp` | Kubernetes dashboard |
| `kubelet-serving-cert-approver` | Approves node certificates |
| `longhorn` | Storage |
| `metrics-server` | Live CPU and memory figures |
| `monitoring` | Metrics, alerts and logs |
| `vault` | Secrets and certificate authority |
| `vault-secrets-operator` | Copies Vault secrets into Kubernetes |

Application-specific private routes and environment settings are kept with the
corresponding applications in the sibling `plutarch-config` repository.

See each component's README and `AGENTS.md` for the organisation convention.
