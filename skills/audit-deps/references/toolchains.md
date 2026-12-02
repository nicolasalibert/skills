# Toolchains

Prefer the repo’s own CLI wrappers and scripts when they exist. Confirm flags with `--help` if unsure; this file is the decision matrix, not a flag encyclopedia.

## Detection order

1. **vite-plus** — `vp` on PATH or project scripts/`packageManager` oriented at vite-plus → use `vp` for outdated/audit/install.
2. Else **packageManager** / lockfile: `pnpm-lock.yaml` → pnpm; `yarn.lock` → yarn; `bun.lock` / `bun.lockb` → bun; `package-lock.json` → npm.
3. **Workspace** — `pnpm-workspace.yaml`, npm/yarn/bun `workspaces`, `nx.json`, `turbo.json` / `turborepo` → one graph when they unify packages.
4. **Catalog** — pnpm `catalog` / `catalogs` → **catalog-first** (bump catalog keys; list consumers; avoid one-off pins in a single workspace package unless justified).
5. Non-JS beside a JS tree → one line “out of scope” in the report; continue JS/TS only.

## Command sketch

Recursive when supported (`-r` on **both** `vp` and the PM in a monorepo; workspace filters; nx/turbo graph). Exact subcommands: ask the binary.

| Shape     | Outdated                             | Audit                                      | Install                        |
| --------- | ------------------------------------ | ------------------------------------------ | ------------------------------ |
| vite-plus | `vp outdated` (`-r` when monorepo)   | `vp pm audit`                              | `vp install` / project scripts |
| pnpm      | `pnpm outdated` (`-r` when monorepo) | `pnpm audit`                               | `pnpm install`                 |
| npm       | `npm outdated`                       | `npm audit`                                | `npm install`                  |
| yarn      | `yarn outdated`                      | `yarn npm audit` / `yarn audit` (by major) | `yarn install`                 |
| bun       | `bun outdated`                       | `bun pm audit` / equivalent                | `bun install`                  |

Empty outdated / `{}` = nothing outdated in **that tool’s scope** — not a failure.

**Catalog-first:** declared catalog pin, installed tree, and registry can disagree. If PM/`vp` outdated is empty but catalog pins may lag the registry, cross-check catalog entries ↔ latest; declared catalog bumps are the working set.

Nx/Turborepo: use their project graph for package roots; still run PM/`vp` for outdated/audit unless the repo documents a dedicated target.

## Multi-root

Several lockfiles or PMs without a unifying workspace (or ≥2 autonomous JS apps under a non-workspace root) → stop and ask which roots to audit.

## Where pins and settings usually live

Starting map — prefer the environment over this list.

| Concern                          | Common homes                                                                            |
| -------------------------------- | --------------------------------------------------------------------------------------- |
| Catalog / workspace              | `pnpm-workspace.yaml`, root and package `package.json`                                  |
| PM graph settings (**A**)        | `pnpm-workspace.yaml`, `.npmrc`, `.yarnrc.yml`, `package.json` `pnpm`/`npm`/`yarn` keys |
| Runtime / toolchain pins (**B**) | `packageManager` / `engines`; `.node-version`, `.nvmrc`, `.tool-versions`; mise/asdf    |
| CI version pins (**C**)          | `.github/workflows/*` (Actions, `runs-on`, setup-* inputs); kin for other CI roots      |

Judging A/B/C: [`full-extras.md`](full-extras.md). Mode definitions: [`core-vs-full.md`](core-vs-full.md).
