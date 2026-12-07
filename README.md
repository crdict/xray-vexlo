# xray-vexlo

Minimal Xray container for PaaS deployment: VLESS + WebSocket, TLS terminated by the platform edge.

- The container listens on `$PORT` (default 8080) with a WebSocket inbound on path `/vless`.
- The client UUID comes from the `UUID` environment variable set in the platform console. No secret is stored in this repo.
- Xray core is downloaded at build time from the official XTLS/Xray-core release with SHA-256 verification.
