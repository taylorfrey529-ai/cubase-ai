# Host egress request

Expose either:
1. direct DNS UDP/TCP 53 plus outbound TCP 443 for the approved hostname/SNI allowlist; or
2. an approved HTTP(S) CONNECT or SOCKS proxy reachable from the guest.

Minimum Steinberg: *.steinberg.net.
Expanded downloads: github.com, api.github.com, raw.githubusercontent.com, release-assets.githubusercontent.com, objects.githubusercontent.com, archive.ubuntu.com, security.ubuntu.com.

The guest lacks CAP_NET_ADMIN and cannot open host-level egress itself.
