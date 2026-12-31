# Cilium Gateway API

Install the pinned Gateway API v1.3.0 standard CRDs with server-side apply
before enabling Gateway support in the existing Cilium 1.18.0 installation.
TLS passthrough also requires the matching experimental TLSRoute CRD in this
folder. Check API compatibility when upgrading either Gateway API or Cilium.
The Cilium bootstrap script renders the controller configuration and preserves
existing Cilium certificate Secrets during ordinary updates. Cilium agents and
the operator need a controlled rollout when this setting changes.

Environment-specific Gateway, GatewayClass parameters, address allocation, DNS,
routes and certificate configuration live in plutarch-config. The Gateway
permits routes in its own namespace; cross-namespace backend references require
an explicit ReferenceGrant. TLS passthrough can route encrypted services by
hostname without terminating their TLS, so each backend continues to manage its
own certificate. Those backends see the proxy address rather than the original
client IP. The HTTPS listener remains available for applications that terminate
TLS at the gateway.

The pinned standard CRDs are in gateway-api-standard-v1.3.0.yaml; the
additional passthrough CRD is gateway-api-tlsroute-v1.3.0.yaml. Private Gateway
and GatewayClass settings live in plutarch-config/platform/management/cilium/gateway/.
The Vault and Headlamp route files live under their own private application
directories. Apply the route's ReferenceGrant and TLSRoute together.
