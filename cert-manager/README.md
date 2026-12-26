# cert-manager

Install the cert-manager Helm chart version v1.22.0 from https://charts.jetstack.io
in the cert-manager namespace with values.yaml. Issuer configuration is managed
separately. Kubernetes custom resource definitions are retained on uninstall.

The private environment configuration connects a namespace-scoped Issuer to
Vault using short-lived service-account tokens and a signing-only Vault policy.
Do not store the Vault root token in Kubernetes. The private gateway certificate
renews through this Issuer. Applications that need a separate issuer should be
scoped and configured explicitly.
