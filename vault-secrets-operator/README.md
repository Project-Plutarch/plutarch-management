# Vault Secrets Operator

Install the pinned HashiCorp chart version 1.6.0 in its own namespace with
restricted Pod Security enforcement. This
operator synchronizes Vault data into Kubernetes Secrets; those copies remain
subject to Kubernetes RBAC and etcd security. The CSI driver is disabled.
Do not configure Vault bootstrap credentials or recovery shares as operator
secrets. Configure individual workloads with their own Vault roles and policies.

    kubectl create namespace vault-secrets-operator
    kubectl label namespace vault-secrets-operator pod-security.kubernetes.io/enforce=restricted pod-security.kubernetes.io/audit=restricted pod-security.kubernetes.io/warn=restricted
    helm upgrade --install vault-secrets-operator vault-secrets-operator --repo https://helm.releases.hashicorp.com --version 1.6.0 --namespace vault-secrets-operator -f values.yaml --wait

The existing Helm release was adopted by the manual-sync Argo CD application
in `../argocd/applications/vault-secrets-operator.yaml`. Argo CD owns ordinary
chart resources; do not run Helm upgrades while Argo CD manages them. The Helm
release record remains and is not updated by Argo CD. The Application embeds
the security values while the corresponding values file is kept for bootstrap;
keep them synchronized. Automatic sync and pruning are disabled.

The chart's CRD upgrade hook is disabled in the Application; review CRD changes
and the upgrade path before changing chart versions. The chart's pre-delete
hook caused Argo CD to add pre-delete finalizers to the Application. Do not
delete the Application or release before investigating that hook, its cleanup
effects and a safe recovery procedure. Private connection details and any test
configuration belong in plutarch-config.
No default Vault connection or authentication is installed; configure those per
workload before syncing any application secret.

## Credential lifecycle

Prefer Vault secret engines that issue short-lived credentials or rotate an
existing account in its target system. Define a narrowly scoped Vault policy,
workload service account, `VaultAuth` and `VaultDynamicSecret` for each consumer.
Use `rolloutRestartTargets` when the consumer cannot reload changed credentials.
Test issuance, renewal or replacement, application access after rotation, and
recovery when Vault or the target service is unavailable. Ensure the target
service and all consumers can tolerate the rotation and restart sequence.

A `VaultStaticSecret` synchronizes a value already stored in Vault; it does not
generate or rotate that value. For credentials controlled by external providers,
automated rotation requires a supported Vault engine or a separate integration
that updates the provider as well as the secret. Do not store literal values in
Git. Keep cert-manager as the owner of existing certificates and retain an
independent Vault and cluster bootstrap recovery path.
