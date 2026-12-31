# Argo CD

Argo CD provides a GitOps interface for deploying Kubernetes applications. This
installation uses Helm chart `argo-cd` version `10.20.14` (Argo CD `v3.6.7`)
from `https://argoproj.github.io/argo-helm` in the `argocd` namespace.

`namespace.yaml` and `values.yaml` contain reusable configuration. Local domain,
Vault certificate issuer, gateway route and repository registration live in the
ignored sibling `plutarch-config/platform/management/argocd/` directory. The server uses
its own cert-manager-managed TLS Secret through Cilium TLS passthrough.

## Install or update

From this directory, first create the namespace and set up the private Vault
issuer and certificate as described in the local Argo CD README. Wait until the
certificate is ready, then install or update the pinned chart:

    kubectl apply -f namespace.yaml
    helm upgrade --install argocd argo-cd --repo https://argoproj.github.io/argo-helm --version 10.20.14 --namespace argocd -f values.yaml -f ../../plutarch-config/platform/management/argocd/values.yaml --wait

The chart manages its CRDs; retain the version and check upstream upgrade notes
before changing it. Dex and notifications are disabled for now. The built-in
admin account is enabled; it has administrative power over Argo CD and the
cluster. Use the private values overlay for individual OIDC login and reserve
the local account for recovery.

Registering a Git repository does not make Argo CD manage its resources. Create
applications deliberately, review their first diff and ownership, and do not
enable automatic sync or prune without an explicit migration decision. Existing Helm releases require a deliberate adoption process.

## Existing Helm releases

The manifests in `applications/` define cert-manager, Headlamp, Longhorn,
Metrics Server and Vault for manual review. They pin the deployed chart versions
and the platform Git revision supplying their values. Apply them with
`kubectl apply -f applications/` after Argo CD is installed. They have no automated sync or pruning; creating them does not itself adopt the releases or change their workloads. Argo CD may add hook finalizers. Helm remains a separate release
manager, and Argo CD renders charts rather than updating Helm release history.

Each application initially reports OutOfSync. Inspect the full diff and live
ownership before syncing, including Helm hooks, CRDs, generated Secrets and
resources not represented by the chart. In particular, review Headlamp's OIDC
Secret and the consequences for Vault and Longhorn data and availability. Migrate
one service at a time; only sync after validating the intended changes and
choosing which tool owns future updates. Do not enable pruning as part of the
initial migration. Update and review the pinned Git revision deliberately when
values change.

These definitions cover chart resources only. Private routes, certificates,
DNS, node settings and separately applied resources are not included. Argo CD
itself also requires private values, and Cilium is bootstrapped separately; they
need their own migration designs and recovery plans. The kubelet
certificate approver is installed with `kubectl apply` and is not managed by Argo CD.

The Vault Secrets Operator Application was adopted separately with chart 1.6.0,
manual sync and no automatic pruning. Its first sync succeeded after comparison
showed only Argo CD tracking annotations on existing resources. Its chart has
a pre-delete hook and Argo CD has added pre-delete finalizers: do not delete the
Application until the hook and its cleanup effects are understood and a recovery
procedure has been tested. The chart's CRD upgrade hook is disabled; review CRD
upgrades explicitly before updating the chart. Its values are embedded in the
Application and must remain aligned with the operator's bootstrap values file.

## Adoption status and safeguards

CloudNativePG and authentik chart resources are also managed by separate
manual-sync Applications. The CloudNativePG CRDs remain outside Argo CD because
their size exceeds the default apply annotation limit; review their lifecycle
before an operator upgrade. The authentik Application's embedded values must
stay aligned with the platform values and the private override. Its database,
Vault, certificate, storage and network prerequisites are managed separately.
The CloudNativePG Application definition is maintained alongside Authentik at
`../authentik/cloudnative-pg/argocd-application.yaml`; it is not included in
`kubectl apply -f applications/` and must be applied separately when needed.

Metrics Server, Headlamp, cert-manager, Vault and Longhorn were synced individually after
comparing a server-side dry run against live resources. Their chart resources
are now managed by Argo CD; continue to manage their separate private resources
through the existing workflows. Avoid Helm upgrades to these releases while
Argo CD owns their chart resources, because Helm's release history is not updated
by Argo CD. All five remain manual-sync applications without automatic pruning.

Longhorn's Application disables `preUpgradeChecker.jobEnabled` as recommended
by Longhorn for Argo CD. This disables the pre-upgrade job, so assess upgrade
paths deliberately before changing the chart version. The post-upgrade hook is
run as a PostSync check; it succeeded during adoption. Its chart also has an
unconditional pre-delete job that runs `longhorn-manager uninstall --force`.
Argo CD maps this to a PreDelete hook and has added pre-delete finalizers. Do
not delete the Longhorn Application, even non-cascading, until its deletion
behaviour is made safe and checked. Establish and test a recovery path for
stored data. Its ordinary chart resources matched the live server-side dry run
before adoption.

The chart versions and Git revision are pinned, so new commits do not deploy
until the Application definitions are deliberately updated. Automatic sync is
not enabled during adoption; any later change should be decided per application,
with pruning and self-healing reviewed separately.
