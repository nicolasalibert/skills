# Overrides and ranges

Package-graph only. PM graph settings (**A**): [`full-extras.md`](full-extras.md).

## Existing overrides

For each `pnpm.overrides` / npm `overrides` / yarn `resolutions` / etc.:

- Still required (vuln or pin with no parent fix)? → keep; note why
- Parent or catalog already meets the floor? → recommend removal in a batch
- Stale / unexplained? → flag; prefer delete once verified safe

## New overrides

Recommend only when **all** hold:

1. Severity high/critical (or clearly important security patch)
2. No usable parent/catalog bump in this audit’s reasonable window
3. Cost stated (breakage risk, debt) and a **removal condition** written (`remove when parent ≥ X`)

Otherwise bump the parent/catalog or wait.

## Ranges

Detect the dominant convention (catalog protocol, exact, `^`, `~`). List outliers and concrete risks. Recommend alignment only when the convention is clear or the user sets one — pragmatic coherence over a universal exact-pin rule.
