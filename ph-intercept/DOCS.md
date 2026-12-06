# Configuration

All options map 1:1 to ph-intercept's own environment variables (see the
[upstream README](https://github.com/m00grin/ph-intercept#readme) for full
detail). Set these in the add-on's **Options** tab, then **Start**.

| Option | Upstream env var | Required | Description |
|---|---|---|---|
| `blocker_url` | `BLOCKER_URL` | yes | The address you open in a browser to manage your ad-blocker, e.g. `http://192.168.1.2`. |
| `blocker_password` | `BLOCKER_PASSWORD` | Pi-hole, AdGuard Home, Technitium | Pi-hole: an **app password** (Settings → Web interface / API → Configure app password), not your login password. AdGuard Home / Technitium: your login password. Leave blank for Blocky. |
| `blocker_username` | `BLOCKER_USERNAME` | AdGuard Home, Technitium | Login username. |
| `blocker_token` | `BLOCKER_TOKEN` | Technitium (alternative to username/password) | API token from Administration → Sessions → Create Token. |
| `blocker_type` | `BLOCKER_TYPE` | no | `pihole`, `adguard`, `technitium`, or `blocky`. Leave blank to auto-detect. |
| `blocker_verify_ssl` | `BLOCKER_VERIFY_SSL` | no | Set to `false` if your ad-blocker uses HTTPS with a self-signed certificate. |
| `return_url` | `RETURN_URL` | no | Where the Esc key goes, e.g. your Home Assistant dashboard URL. Blank disables it. |
| `bg_mode` | `BG_MODE` | no | `starfield`, `nebula`, `outrun`, or `dark`. |
| `sky_preset` | `SKY_PRESET` | no | Starfield sky region: `summer_triangle`, `orion`, `scorpius`, `southern_cross`. |
| `bg_image` | `BG_IMAGE` | no | A custom background image URL. |
| `read_only` | `READ_ONLY` | no | `true` for a wall display or shared page: disables everything that could change your ad-blocker. |
| `hide_client` | `HIDE_CLIENT` | no | `true` keeps client names/IPs out of the browser. |
| `hide_domain` | `HIDE_DOMAIN` | no | `true` tokenizes domains before they reach the browser. |
| `log_level` | `LOG_LEVEL` | no | `debug`, `info`, `warning`, or `error`. |
| `blocker2_*` | `BLOCKER2_*` | no | 2-player mode: a second ad-blocker, same fields as `blocker_*` above. |

Blocky needs no login, but needs its CSV query log shared with the container
as a read-only volume — not configurable from this add-on's Options tab. If
you run Blocky, add a Home Assistant Supervisor
[bind mount](https://www.home-assistant.io/common-tasks/supervised/#adding-a-custom-bind-mount)
for Blocky's log directory to `/blocky-logs` instead (or run ph-intercept
outside Supervisor via its own [compose.yaml](https://github.com/m00grin/ph-intercept/blob/main/compose.yaml)
for that case).

2-player mode mirrors every `blocker_*` option as `blocker2_*` (`BLOCKER2_URL`,
`BLOCKER2_TOKEN`, etc.) for a second ad-blocker. Per-provider ignore lists and
other less-common upstream env vars aren't exposed as their own Options
field; if you need one that isn't here, open an issue against this repo and
we can add it to `config.yaml`/`run.sh`.

## Web UI

Open the add-on's **Open Web UI** link, or `http://<home-assistant-host>:4653`.
