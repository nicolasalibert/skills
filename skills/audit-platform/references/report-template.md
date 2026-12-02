# Report template

Emit in the user’s language. Chat by default; offer a file export, write only if asked. Never include secret **values**.

Plain labels in the user’s language (connection / CLI access, batches, validation before apply). Workflow tokens (_gate_, _connect_) only as optional shorthand after the plain label.

## Order

1. **Scope** — candidates detected; connected / skipped-with-reason / deferred; account/project choices; prep skills refresh / OK-as-is
2. **Connect** — CLI vs MCP used per service; declines
3. **Automation** — existing platform-settings IaC or sync; gaps vs live settings (names/shape only)
4. **Findings** — security-relevant misconfig first; then drift vs docs; then feature/config updates that need a change
5. **Unchanged** — one line each for stable settings (“unchanged, skip”)
6. **Docs / migrations** — priority set: named skills (note delta vs prep), CLI, current→target notables
7. **Roadmap** — ordered _batches_ for this conversation; single batch if safe; concrete safe changes + verify per batch. Proposition-_gate_ contract: SKILL §6.
8. **Next** — proposition _gate_; skill-refresh **delta** (if any) waits for apply _gate_ (SKILL §7); offer `/audit-deps` for package graph / pins (no auto-run); optional export. Commit offer = §9, not here.

## Density

Lead with decisions and risks. Full CLI/MCP command lists live on the _batch_ that will run them. Annex = named later batch on that roadmap, not another conversation. Stable-config skips: one line each. Point at official docs; do not paste migration guides.
