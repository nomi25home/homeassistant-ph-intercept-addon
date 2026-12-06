# Changelog

## 1.7.2

- Enabled Ingress, with a sidebar panel entry. The direct port-4653 webui
  stays available too (e.g. for a wall-mounted display without HA login).

## 1.7.1

- Initial add-on release, wrapping upstream ph-intercept `1.7.1`.
- Added `blocker2_*` options for 2-player mode.
- Fixed the build: the final upstream image has no `apk` (so `su-exec`
  couldn't be installed) and buildx was dropping the inherited `CMD`.
  Privilege drop now uses `python3`; `CMD` is pinned explicitly.
