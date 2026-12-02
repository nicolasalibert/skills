# Full extras (A / B / C)

Load on _full_. On _core_, load only for the **C** narrow path when a CI **signal** already fired — full C inventory stays _full_-only.

Package ranges/overrides: [`overrides-and-ranges.md`](overrides-and-ranges.md). File homes: environment / `--help`; map in [`toolchains.md`](toolchains.md).

## Doc-version rule

For **A**, **B**, and tool-config judgements:

1. Judge against docs for the **currently declared** tool major/version.
2. If an update is in the working set, also read **target** changelog/docs for config and breaking notes.
3. Docs silent → flag undocumented / team convention; no invented dogma.

## R3 stable config

For **A** and **B**: nothing drifted + same-major docs still agree → “unchanged, skip”. Record the skip in the report. Revisit when the declared major changes or a signal reappears.

## A — PM settings that shape the graph

Settings that change resolution / hoisting / catalog behaviour vs current-major docs (e.g. pnpm `catalogMode`, hoist / public-hoist, shamefully-hoist, node-linker, npm `install-strategy`, yarn `nodeLinker`). Read the repo’s PM config the environment already exposes.

- Docs recommend a setting the repo lacks (or the reverse) with a clear graph effect → note impact; batch only when it matters for this audit’s findings.
- Present, docs agree, no drift → unchanged, skip.

## B — Declared runtime / PM / toolchain pins

Collect and compare: `packageManager` (and vp vs raw PM); `engines`; `.node-version` / `.nvmrc` / `.tool-versions` / mise/asdf / kin; what CI passes to setup-node / setup-bun / image tags / vp.

Local ↔ declared ↔ CI. Drift → candidate _batch_. Aligned + docs agree → unchanged, skip.

## C — CI version pins

**Narrow (_core_ + signal):** only the Actions/setup pins implicated by open Dependabot `github-actions` PRs or the drift that fired the signal.

**Full (_full_):** Actions versions, job images / `runs-on` containers, setup-* version inputs under `.github/workflows/` (and cousins). Prefer pin style the repo already uses.

- Floating `@main` / unpinned major tags → concrete pin candidate when docs support one.
- Exact pin present → check newer release; latest → unchanged, skip; newer → candidate _batch_.
