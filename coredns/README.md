# Private CoreDNS service

`private-dns.yaml` provides the reusable deployment for the private DNS service.
The private zone and Service configuration are in the sibling configuration
repository at `platform/management/coredns/dns-zone-and-service.yaml`. Keep that file private.

Cilium provides the address pool and L2 announcements. Follow
`../cilium/README.md` before deploying DNS. Test private and forwarded queries
using both UDP and TCP from each intended client network before changing client
DNS settings. Maintain the zone serial when changing records.

The router controls which networks can reach DNS. Install the private public CA
certificate on clients that need to verify certificates for private services.
