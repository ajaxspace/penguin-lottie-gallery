# 🐧 Penguice Lottie gallery

**Live: https://ajaxspace.github.io/penguin-lottie-gallery/**

Standalone mini-project rendering ALL Penguice penguin animations —
**61 penguins** (grid of posters → click to play; search included).

Local run: `./start.sh` (serves http://localhost:8123/).

Zero dependencies to install: `lottie-web` is vendored, images are local.

## Run

```bash
./start.sh        # serves http://localhost:8123/ and opens the browser
./start.sh 9000   # custom port
```

(A tiny http server is required — `file://` blocks the JSON/image fetches.)

## What's inside

| path | what |
|---|---|
| `assets/<key>/animation.json` | Lottie compositions (both 512×512, 30 fps, 180 frames) |
| `assets/<key>/images/*` | layer pngs (nova has 8: base, foreground, eyelids, capes, armor+tints) |
| `vendor/lottie.min.js` | lottie-web 5.12.2 (cdnjs) — offline-friendly |
| `index.html` | viewer: penguin switcher, play/pause, loop, speed 0.1–2×, background switcher |

## Notes

* Each penguin lives in `assets/<key>/` — the json references its images
  as `u: "images/", p: "<file>.png"`.
* `animation.har` has base64 bodies for many `/penguins/<key>.png` posters.
* Server-side anim keys (checked Nov 30): crystal_alpha, nova, genesis,
  prism, cosmic, oblivion, rift, quantum, titan, abyss_inf, celestial,
  courier, explorer, gatherer, navigator, frost_keeper, hunter, scout +
  the 5 elites. `infinity_nova` — 404 (не существует).
* crystal_alpha json — from `Penguin_Bot/bin/fish_merge.har`; nova — from
  the live server (public static, no auth); all downloads 2026-11-30.
