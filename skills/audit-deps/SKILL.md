---
name: audit-deps
description: JS/TS package-graph audit — outdated, security, catalog, Dependabot, upgrade roadmap.
disable-model-invocation: true
---

# Audit deps

JS/TS package _audit_: detect → prep _gate_ → gather → prioritize → changelogs → report → apply _gate_ → apply by _batch_ → commit offer. Run the full sequence in the current coding/agent session. Skill text stays English; **user-facing chat** follows the user’s language (no raw workflow jargon — say “batch”, “validation before apply”, “PM settings / runtime pins / CI pins”, not bare “gate” or letter-only labels).

## Hard rules

- Mode / scope / report / prep / apply _gates_: wait for explicit user OK
- Prep _gate_ after detect when GitHub markers or provisional migration skills apply (§1)
- Apply _gate_ before the first edit; skill-refresh **delta** in the same stop only if §4 named a skill not covered at prep
- Green suite via **sub-agent** every _batch_ and re-check (fail path: §6)
- Commit / branch / PR only on user request
- Install, PM audit, `gh`, and verify: elevated permissions (unsandboxed / full network as the tool requires) on the **first** attempt

Prefer a _tight_ parent elsewhere. Orchestration: one source of truth per step below.

## 1. Detect, pre-analyze, scope, prep _gate_

**Orchestration:** in-parent. Load [`references/toolchains.md`](references/toolchains.md).

Map the package graph (cheap; no changelogs, no MCP):

- Manifests and lockfiles; vite-plus (`vp`) vs raw PM
- Unified workspace: pnpm/npm/yarn/bun workspaces, pnpm **catalog**, nx, turborepo, etc.
- Multi-root → ask once per toolchains.md; wait
- GitHub markers: `.github/workflows`, Dependabot/Renovate (incl. `github-actions`)
- Stack skim: direct/catalog names → provisional migration skills under `~/.agents/skills`, repo `.agents/skills`, or `.cursor/skills` (do not install or update skills yourself)

**Scope**

- One coherent graph → whole workspace (default)
- User-named path/package → honor it; if a **catalog** pin would move, say the bump is still workspace-wide

**Mode (_core_ / _full_)**

Load [`references/core-vs-full.md`](references/core-vs-full.md). Collect Full **signals**, then lock:

- User already named _core_ / _full_ / weekly / CI pins / toolchain / etc. → honor; skip the ask
- Strong signals → recommend _full_ with 2–4 reasons; short _gate_: _core_ / _full_; wait
- No strong signals → proceed _core_; one line that _full_ is available (no blocking question)

**Prep _gate_** (one stop; skip when neither bullet applies)

- GitHub markers → ask `gh` auth / refresh for open update PRs
- Provisional migration skills → ask refresh or “OK as-is”
- Same user message may answer mode + prep when both are open

**Done when:** toolchain + monorepo/catalog shape recorded, scope fixed, matrix chosen, mode locked, prep _gate_ answered or skipped.

## 2. Gather

**Orchestration:** in-parent, **in parallel**. Sub-agent only for multi-root / unclear graphs, or when a gather’s raw output would _pollute_ the parent.

Always run the _core_ gathers together:

1. **Outdated + ranges + catalog** — direct deps; catalog-first when a catalog exists (entries + consumers). Outdated commands, `-r`, empty/`{}`, catalog↔registry cross-check: [`references/toolchains.md`](references/toolchains.md). Note dominant range convention and outliers.
2. **Security** — PM audit (direct + transitive). **Same parallel wave:** inventory overrides/resolutions → keep / drop / uncertain (judgment: [`references/overrides-and-ranges.md`](references/overrides-and-ranges.md); no full `why` dumps in the parent).
3. **Automation** — Dependabot/Renovate for **packages**. If `gh` can see open update PRs, cross-check vs this audit; prefer the more pertinent choice when they differ. If `gh` still fails after prep → note the gap; no second auth _gate_ unless the user asks to retry.
4. **CI pins (narrow)** — only when a signal is already visible. Load [`references/full-extras.md`](references/full-extras.md); **C** narrow path.

When mode is _full_, also gather **A** / **B** / **C** per full-extras (doc-version rule + R3 stable-config skips).

**Done when:** outdated, security, and automation returned; overrides inventoried; catalog consumers known if catalog-first; narrow CI notes iff signaled on _core_; on _full_, A/B/C gathered or unchanged-skip.

## 3. Prioritize

**Orchestration:** in-parent.

Build the working set:

- Direct deps first; split major vs minor/patch
- Security high/critical (and important patches) → urgent, including transitive
- Prod/runtime before ordinary devDeps; toolchain-critical or vulnerable devDeps stay in the main set
- Remaining minors/patches / non-urgent devDeps → later _batches_ **in this same flow**
- On _full_: batch A/B/C changes; unchanged-skip stays out

Load [`references/overrides-and-ranges.md`](references/overrides-and-ranges.md) when judging overrides or range outliers.

**Done when:** ordered working set + later-batch list exist; every urgent security finding is in a batch; Full extras batched or unchanged-skip.

## 4. Changelogs and migrations

**Orchestration:** **1–4 grouped sub-agents** (never one agent per package; never skip to in-parent for the full priority set). Briefs stay tight: breaking / notables / skill name / CLI only.

**Group into one sub-agent when:**

- Same product **suite** (e.g. `payload` + `@payloadcms/*`)
- Same **org / family** (e.g. `astro` + `@astrojs/*`)
- Several **independent small bumps** (long-tail patch/minor, no shared migration story)

Group more aggressively when deltas look weak (same major, short patch/minor span). Keep a dedicated (or tiny) group for a **major**, a matching **migration skill**, or a **security override** decision.

For each group, research:

1. Matching **migration skill** → **read** it (SKILL.md); name it in notes. Compare to the provisional prep list; record any **delta**. Do not install or update skills yourself.
2. Migration **CLI** from that skill and/or upstream changelog / releases / docs — say yes/no and the command if any
3. Notable changes across `current→target`, version-attributed; breaking first

For A/B judgements already covered by full-extras doc reads, reuse those notes. Point at skill/CLI; do not paste a full migration guide.

**Done when:** every priority package has breaking/notable/CLI/skill notes (or “none found”); delta skills (if any) listed for the apply _gate_.

## 5. Report and apply _gate_

**Orchestration:** in-parent.

Load [`references/report-template.md`](references/report-template.md). Write the report in chat (offer an exportable file; default chat-only).

The _roadmap_ is the plan: each _batch_ lists concrete `current→target` pins (and A/B/C edits) plus that batch’s install / verify commands. Do not re-plan after OK.

End with the _roadmap_ and an apply **gate**; wait for explicit OK. If §4 produced a skill **delta**, include refresh / OK-as-is in the **same** stop. User narrows scope → adjust in a few lines, then continue.

Optional short `/audit-platform` mention when §7 triggers apply; firm re-offer is §7.

**Done when:** template filled for the locked mode, roadmap concrete enough to apply, apply _gate_ answered (incl. delta skills if any).

## 6. Apply

**Orchestration:** edits + install in-parent, one _batch_ at a time (sub-agent only for a heavy migration-CLI narrative). Green suite: **always** a sub-agent — pass/fail + failing diagnostics only.

Per batch: edits → install → named migration skill/CLI → green suite sub-agent (`CODING_STANDARDS`, root scripts, or nearest `check`/`lint`/`test`). Prefer documented fix/install paths over forced audit repair. New tool artifact paths from that batch’s migration/changelog notes or post-suite `git status` → fold into `.gitignore` in the **same** batch.

On failure: fix or roll back **in-parent** (any size), then a **new** green-suite sub-agent before the next batch. Verify agents only run the suite and return diagnostics.

**Done when:** accepted batches are green (or user stops).

## 7. Commit offer (end of flow)

**Orchestration:** in-parent.

Suggest **one** commit message for the whole migration, in this repo’s style (`git log`, conventional / better-commits / gitmoji if present). No commit until the user asks.

Several large / high-risk updates hard to review as one commit → ask one vs split, then suggest message(s).

Re-offer `/audit-platform` when either trigger fires (no MCP from this skill):

- SaaS markers (`vercel.json`, `wrangler.toml`, etc.) — markers only
- Applied working set moved a vendor SDK or in-repo API-version pin that can lag live platform config (webhooks, destinations, account default) — notable: `stripe` / `@stripe/*` or Stripe `apiVersion` → invite verifying those live versions before treating infra cutover as done; package commit OK if residual risk accepted. Cutover detail → matching migration skill already **read** in §4 (e.g. `upgrade-stripe`); do not inline

Short generic offer fine when neither fires.

**Done when:** commit message offer delivered (and split preference asked when needed); `/audit-platform` noted; git writes only on request.
