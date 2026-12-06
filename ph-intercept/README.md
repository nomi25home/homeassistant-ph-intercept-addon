# ph-intercept

Home Assistant Supervisor add-on for [ph-intercept](https://github.com/m00grin/ph-intercept)
by [m00grin](https://github.com/m00grin) — a real-time pixel-art visualizer and
dashboard for Pi-hole v6, AdGuard Home, Technitium DNS, and Blocky. Blocked
queries get shot down by an interceptor ship; allowed queries fly past as
friendlies.

This add-on just runs the upstream `ghcr.io/m00grin/ph-intercept` image under
Supervisor, wiring its Options tab to the container's environment variables.
See [DOCS.md](DOCS.md) for configuration, and the
[upstream README](https://github.com/m00grin/ph-intercept#readme) for what
each DNS blocker needs.

All credit for ph-intercept belongs to m00grin — see [../NOTICE.md](../NOTICE.md).
