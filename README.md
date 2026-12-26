# Southern Promiseland Farm website

# [View the preview site](https://levicherrin.github.io/southern-promiseland-site/)

The static site for Southern Promiseland Farm in Kiln, Mississippi. Built with Astro and Tailwind CSS.

## Update hours, prices or dates

Edit `site/src/data/farm.ts` and push. Items marked `TODO: confirm` still need the farm's OK.

## Run it locally

Needs Node 22.12 or later.

```sh
cd site
npm install
npm run dev -- --host   # --host lets a phone on the same Wi-Fi open it
```

Tests need a browser once (`npx playwright install chromium`) and a build:

```sh
npm run build && npm test
```

## Preview on GitHub Pages

The `site` workflow builds and tests every push. On `main` it also deploys to GitHub Pages while the repository variable `PAGES_PREVIEW` is `true`. Preview builds carry a draft bar and `noindex`, but anyone with the link can open them.

## Repository guardrails

`.github/guardrails.sh` restricts contributions to collaborators, blocks secrets from being pushed, protects `main` and release tags, makes the repository public and turns on the preview. Read it, then run it once as the owner.

## Build settings

| Name | Purpose |
|------|---------|
| `PUBLIC_SITE_ENV` | Set to `main` for production. Removes the draft bar and `noindex`. |
| `PUBLIC_CONTACT_ENDPOINT` | Contact API URL. While empty, the form sends nothing. |
| `SITE_BASE` | Path prefix. Only used for GitHub Pages. |

## Releases

Work goes straight to `main` until V1, which will be tagged `v1.0.0`. After that, changes go through pull requests.
