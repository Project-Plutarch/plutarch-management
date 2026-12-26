# Vault intermediate CA

The chart runs three Vault servers with integrated Raft storage and separate
audit volumes. A private TLS Secret must be available before the servers start.
The UI runs on the active Vault server. Its internal Service is vault-ui.
The private gateway routes encrypted connections to the active Vault Service. The Vault API shares the UI listener, so restrict access upstream
and configure separate authentication for operators.

## Dependencies

- A Kubernetes cluster with the longhorn-ssd StorageClass. The three Vault
  replicas need separate nodes.
- A private root CA outside Kubernetes and a separate transport issuer.
- A TLS certificate chain with the Vault Service names, the individual pod
  DNS names and the loopback address used by the CLI.
- A Secret named vault-tls with tls.crt, tls.key and ca.crt. The last entry
  holds the trusted root. Keep all private material outside the repository.

## Installation

Create the vault namespace with restricted Pod Security enforcement and
provision the TLS Secret using a secure local workflow.
Render the chart for review before installing.

    helm template vault vault --repo https://helm.releases.hashicorp.com --version 0.35.0 -n vault -f values.yaml
    helm install vault vault --repo https://helm.releases.hashicorp.com --version 0.35.0 -n vault -f values.yaml

Vault starts sealed. Initialise once, safeguard the unseal shares independently
and unseal the leader before the other servers. Verify Raft membership and
enable the file audit device at /vault/audit/audit.log. Keep an encrypted
snapshot outside the cluster and test a restore before relying on the service.

## Intermediate issuer

Use the PKI engine at pki_int. Generate the intermediate key inside Vault and
take only the CSR to the root CA. Sign with a path length of zero and import
the signed chain. Verify the default issuer and revoke the bootstrap token.
Create narrowly scoped issuance roles only for approved DNS names and clients.

The transport certificate needs renewal independently of this issuer. Track
expiry and roll the servers one at a time, checking quorum after each restart.
