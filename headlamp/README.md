# Headlamp cluster dashboard

Headlamp is a free, open-source Kubernetes dashboard. Until OIDC is configured,
it uses the server's shared read-only service account without a login. Anyone
who can reach the dashboard can inspect workloads and logs. The account cannot
change resources or read Kubernetes Secrets.

Create the namespace from `namespace.yaml`, provision the private TLS Secret,
and apply `read-only-rbac.yaml`. Install Headlamp chart version `0.47.0` from
`https://kubernetes-sigs.github.io/headlamp/` with `values.yaml`. The private
configuration supplies its gateway route and DNS name.
Keep the dashboard behind the router's private network rules, and do not expose
it to the internet.

When OIDC is ready, disable `unsafeUseServiceAccountToken`, remove the server
account from the viewer role bindings, and configure individual identities.
The separate viewer account and token script remain available for a later
return to token-based login.

The dashboard displays resource status without a metrics server. Live CPU and
memory graphs require a separate metrics service. Renew the dashboard's TLS
certificate before it expires and restart the Headlamp deployment afterwards.
