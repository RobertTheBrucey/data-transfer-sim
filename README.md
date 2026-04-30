# Transfer ETA Calculator

A single-page data transfer ETA calculator with simulation, persistent state via cookie, and Cloudflare Pages deployment.

## Features

- **Size units:** MB / GB / TB / PB and MiB / GiB / TiB / PiB
- **Rate units:** MB/s / GB/s and MiB/s / GiB/s
- **Linked uploaded ⇄ remaining** inputs — changing one updates the other
- **Simulation** — runs at the configured rate, advancing the progress counter in real time, using wall-clock time to avoid drift
- Rate can be changed **while the simulation is running**
- **Cookie persistence** — state (including whether the sim was running) is saved on every change. Returning to the page after leaving mid-simulation resumes at the correct position by calculating elapsed time
- **Staging banner** — shows build timestamp if the hostname starts with `staging.`

## Deploy to Cloudflare Pages

### Option A — Git integration (recommended)

1. Push this repo to GitHub/GitLab
2. In the Cloudflare dashboard → **Pages → Create a project → Connect to Git**
3. Set:
   - **Build command:** `sh build.sh`
   - **Build output directory:** `.` (root)
4. Deploy. Cloudflare will inject the build timestamp automatically.

### Option B — Wrangler CLI

```sh
npm install -g wrangler
wrangler pages deploy . --project-name transfer-eta
```

For staging:
```sh
wrangler pages deploy . --project-name transfer-eta --branch staging
```
This creates a preview URL like `staging.transfer-eta.pages.dev` which will show the staging banner.

### Option C — Direct upload (dashboard)

1. Cloudflare dashboard → Pages → Upload assets
2. Run `sh build.sh` locally first to inject the timestamp
3. Upload the directory

## Staging banner

The banner appears automatically when `window.location.hostname` starts with `staging.`.  
The build timestamp is injected by `build.sh` at deploy time by sed-replacing the fallback expression in `index.html`.

## Cookie

State is stored in a first-party cookie named `transfer_eta_v2` (30-day expiry, `SameSite=Lax`).  
It contains: total size + unit, uploaded bytes, rate + unit, running state, and the wall-clock time it was saved.

On page load, if the simulation was running when you left, elapsed time is calculated and uploaded is advanced accordingly before the sim resumes.
