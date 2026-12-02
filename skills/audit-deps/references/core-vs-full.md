# Core vs Full

Modes for this _audit_. Leading words: _core_, _full_. Mode lock / _gate_: SKILL §1.

## _core_ (default, e.g. weekly)

Package graph only:

- Outdated, security, ranges/overrides
- Catalog entries + consumers when a catalog exists
- Dependabot/Renovate for **packages**
- CI action pins **only on signal** (open Dependabot `github-actions` PRs, or similar drift already visible); full CI pin inventory stays on _full_

## _full_ (on request, or after recommend + _gate_)

Everything in _core_, plus:

| Letter | Scope                                                                                                        |
| ------ | ------------------------------------------------------------------------------------------------------------ |
| **A**  | PM settings that shape the graph (`catalogMode`, hoist patterns, …) vs docs for the declared tool major      |
| **B**  | Runtime/PM/toolchain pins (`packageManager`, `engines`, `.node-version` / kin, `vp`) — local ↔ declared ↔ CI |
| **C**  | Full CI version-pin inventory (Actions, job images, setup-* inputs)                                          |

How to gather/judge A/B/C (doc-version, R3 unchanged-skip): [`full-extras.md`](full-extras.md).

## Pre-analysis signals

Cheap detect during §1 (no changelogs, no MCP). **Strong** when clearly present; weak/absent otherwise.

| Signal                                                                                       | Why _full_                                            |
| -------------------------------------------------------------------------------------------- | ----------------------------------------------------- |
| Catalog present without `catalogMode` (or equivalent)                                        | Graph-shaping PM setting may be unset/drifted (**A**) |
| `engines` / `packageManager` / `.node-version` (or kin) disagree with each other or CI setup | Runtime pin misalignment (**B**)                      |
| Actions/setup on `@main` / floating tags / unpinned SHAs where the repo otherwise pins       | Unpinned CI surface (**C**)                           |
| Dependabot/Renovate `github-actions` with open PRs or obvious pin drift                      | CI pin debt visible (**C**)                           |
