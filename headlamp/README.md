# Headlamp cluster dashboard

Headlamp is a free, open-source Kubernetes dashboard. Users sign in
through Authentik (OIDC) and get read-only access. The settings in `values.yaml` alone
use a shared read-only service account without a login; the Argo CD Application and
private configuration replace that with individual sign-in.

Create the namespace from `namespace.yaml`, provision the private TLS Secret,
and apply `read-only-rbac.yaml`. Install Headlamp chart version `0.47.0` from
`https://kubernetes-sigs.github.io/headlamp/` with `values.yaml`. The private
configuration supplies its gateway route and DNS name.
Keep the dashboard behind the router's private network rules, and do not expose
it to the internet.

For a new installation, disable `unsafeUseServiceAccountToken`, remove the server
account from the viewer role bindings, and configure individual identities before
sharing the address. The separate viewer account and token script remain available for a later
return to token-based login.

The dashboard displays resource status without a metrics server. Live CPU and
memory graphs require a separate metrics service. Its environment-specific
cert-manager issuer uses Vault to sign its TLS certificate. Certificate renewal
updates the Kubernetes Secret; restart Headlamp after renewal to load it, and
verify the certificate served by the endpoint. Automated reload is not set up.
