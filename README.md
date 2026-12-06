# ph-intercept Home Assistant Add-on Repository

Home Assistant Supervisor add-on repository that runs
[ph-intercept](https://github.com/m00grin/ph-intercept) — a real-time
pixel-art visualizer and dashboard for Pi-hole v6, AdGuard Home, Technitium
DNS, and Blocky — created and maintained by
[m00grin](https://github.com/m00grin). See [NOTICE.md](NOTICE.md) for full
credit and upstream licensing.

## Add-ons

### ph-intercept

Runs ph-intercept inside Home Assistant OS/Supervised, exposing its web UI on
port `4653`. See [ph-intercept/DOCS.md](ph-intercept/DOCS.md) for the
configuration options.

## Installation

1. Open Home Assistant.
2. Go to **Settings → Add-ons → Add-on Store**.
3. Open the three-dot menu.
4. Choose **Repositories**.
5. Add this repository's URL:
   `https://github.com/nomi25home/homeassistant-ph-intercept-addon`
6. Install the **ph-intercept** add-on.
7. Configure the add-on's **Options** (at minimum `blocker_url` and, for
   Pi-hole/AdGuard Home/Technitium, `blocker_password` or `blocker_token`).
8. Start the add-on, then open its Web UI.

This "add a repository URL" flow is Home Assistant's add-on marketplace
mechanism for third-party add-ons — there's no separate submission needed
unless you want it listed in the official default Add-on Store, which
requires a PR against
[home-assistant/addons](https://github.com/home-assistant/addons) and that
project's own review process.

## License

This wrapper repository is MIT licensed — see [LICENSE](LICENSE). ph-intercept
itself is also MIT licensed, copyright m00grin — see [NOTICE.md](NOTICE.md).
