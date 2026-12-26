# Changelog

## 1.7.6

- Bumped the pinned base image to upstream ph-intercept 1.7.3 (verified: this wrapper's build still succeeds against the new image).

## 1.7.5

- Bumped the pinned base image to upstream ph-intercept 1.7.2 (verified: this wrapper's build still succeeds against the new image).

## 1.7.4

- Fixed the Ingress panel loading as a black screen: ph-intercept's own
  frontend requested `/static/...` and `/api/...` from the site root,
  which Home Assistant answers with 404 under Ingress. A build-time
  script now rewrites those to relative paths, which still work
  unchanged on the direct port. Contributed by upstream maintainer
  m00grin (nomi25home/homeassistant-ph-intercept-addon#1).

## 1.7.3

- Removed the unused `addon_config` host directory map — nothing in this
  add-on reads or writes `/config`, so the grant only widened the
  container's access to the Home Assistant host filesystem for no reason.
- Pinned the base image by digest instead of a mutable tag, so Supervisor
  can't silently rebuild from a swapped `1.7.1` tag.

## 1.7.2

- Enabled Ingress, with a sidebar panel entry. The direct port-4653 webui
  stays available too (e.g. for a wall-mounted display without HA login).

## 1.7.1

- Initial add-on release, wrapping upstream ph-intercept `1.7.1`.
- Added `blocker2_*` options for 2-player mode.
- Fixed the build: the final upstream image has no `apk` (so `su-exec`
  couldn't be installed) and buildx was dropping the inherited `CMD`.
  Privilege drop now uses `python3`; `CMD` is pinned explicitly.
