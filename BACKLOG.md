# Backlog

Deferred work that nothing else will remind us about. Delete an item in the commit that finishes it.

## Remove the svgo override

- **Where:** `overrides` in `site/package.json`
- **Why it exists:** svgo 4.1.0 asks for vulnerable `css-what` and `domutils` versions, so the override forces patched ones.
- **Done when:** Astro installs an svgo release that includes [svg/svgo#2357](https://github.com/svg/svgo/pull/2357) or an equivalent fix. Remove `overrides`, regenerate the lockfile, and confirm `npm audit` reports 0 vulnerabilities.
- **Check:** with each monthly Dependabot update.

## Renew the comment limit

- **Where:** `.github/guardrails.sh`
- **Why it exists:** GitHub limits comments to collaborators for six months at most.
- **Done when:** never. Re-run the script and move the date below.
- **Due:** by 2027-06-26.

## Require pull requests on main

- **Where:** the `protect-main` ruleset in `.github/guardrails.sh`
- **Why it waits:** work goes straight to `main` until V1.
- **Done when:** `v1.0.0` is released, and `main` requires a pull request with 0 approvals and a passing `build` check.
