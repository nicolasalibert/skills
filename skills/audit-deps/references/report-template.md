# Report template

Emit in the user’s language. Chat by default; offer a file export, write only if asked.

Plain labels in the user’s language (PM settings, runtime/toolchain pins, CI pins, batches, apply validation). Letter codes **A/B/C** only as optional shorthand after the label.

## Order

1. **Mode** — _core_ or _full_; signals found / none; user-honored vs recommended+_gate_ vs default _core_
2. **Toolchain** — PM / `vp`, monorepo shape, catalog yes/no, scope
3. **Automation** — Dependabot/Renovate for **packages**; open update PRs vs this audit (agree / diverge / gap); which choice is more pertinent when they differ
4. **Security** — direct + transitive; urgent findings; overrides keep/drop; new override candidates (per overrides-and-ranges)
5. **Outdated** — majors, then minor/patch for direct (and catalog); short annex for long-tail later batches **in this flow**
6. **Ranges** — dominant convention; outliers and risks
7. **Full extras** (omit on pure _core_ with no CI signal) —
   - **A** PM graph settings: change candidates, or “unchanged, skip”
   - **B** runtime/PM/toolchain pins: alignment, or “unchanged, skip”
   - **C** CI pins: narrow on _core_+signal, full inventory on _full_ (newer-check or unchanged-skip)
8. **Breaking / migrations** — priority set: named skills (note delta vs prep), CLI, notables with version attribution
9. **Roadmap** — ordered batches (security → majors → A/B/C changes → rest); concrete `current→target` + install/verify per batch. Apply-_gate_ contract: SKILL §5.
10. **Next** — apply _gate_; skill-refresh **delta** only if listed; optional short `/audit-platform` per SKILL §7; optional export. Commit offer = §7, not here.

## Density

Lead with decisions and risks. Pin tables and per-batch commands live in the Roadmap. Annex = named later batch on that roadmap, not another conversation. Stable-config skips: one line each.
