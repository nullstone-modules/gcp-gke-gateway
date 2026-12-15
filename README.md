# gcp-gke-gateway

Creates a standalone Kubernetes Gateway using GCP Load Balancers.

This does not route traffic to any backends.
Use capabilities and other blocks to route traffic from this Gateway to a backend.

## HTTPS

This module creates a Gateway that is listening via `HTTPS:443` on the public internet through a newly-created static IP address.
In order to support this, this module requires a `certificate-map` connection that contains a GCP Certificate Map.

While the Certificate Map must exist at creation of this Gateway, additional SSL Certificates may be added to the Certificate Map after the Gateway is created.

The Gateway enforces TLS 1.2+ (GCP SSL policy profile `RESTRICTED`); clients on TLS 1.0/1.1 are rejected.

Post-quantum key exchange follows Google Cloud's default, which has been on since October 2026.
Use `var.post_quantum_key_exchange` to set it explicitly (`ENABLED`) or to turn it off until October 2027 (`DEFERRED`).
