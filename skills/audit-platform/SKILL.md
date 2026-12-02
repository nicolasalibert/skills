---
name: audit-platform
description: Connected SaaS / platform settings audit (Vercel, Cloudflare, Infisical, GitHub, hosted Redis, kin).
disable-model-invocation: true
---

# Audit platform

Connected platforms _audit_: detect → prep _gate_ → _connect_ → gather (safe) → prioritize → docs → report → _gate_ → proposition → apply _gate_ → apply by _batch_ → commit offer. Run the full sequence in the current coding/agent session. Skill text stays English; **user-facing chat** follows the user’s language (no raw workflow jargon — say “batch”, “connection / CLI access”, “validation before apply”, not bare “gate” or “connect”).

Always one depth: **detected services only**. Deep-dive a service only after the user OKs that service’s _connect_ (or already has a live CLI/MCP session).

## Hard rules

- Scope / _connect_ / report / prep / apply _gates_: wait for explicit user OK
- Prep _gate_ after detect when provisional platform/migration skills apply (§1)
- Report _gate_ before the change proposition; apply _gate_ before the first change
- Skill-refresh **delta** in the apply-_gate_ stop only if §5 named a skill not covered at prep
- Verify (safe readback / suite) via **sub-agent** when the check would _pollute_ the parent; every _batch_ and re-check (fail path: §8)
- Secret **values** never enter context, reports, propositions, or logs — **names**/keys only ([`references/safe-reads.md`](references/safe-reads.md))
- Commit / branch / PR only on user request
- CLI, MCP, `gh`, and verify: elevated permissions (unsandboxed / full network as the tool requires) on the **first** attempt

Prefer a _tight_ parent elsewhere. Orchestration: one source of truth per step below.

**Out of scope → `/audit-deps`:** package outdated/security, catalog, overrides/ranges, `packageManager`/`engines`/node pins, GitHub Actions / job image **version pins** in workflow YAML, Dependabot package ecosystems.

## Doc-version rule

Judge config against official docs for the **current** product/API surface (or **target** when an upgrade/migration is in the working set). Docs silent → undocumented / team convention; no invented dogma. Stable config with no drift → “unchanged, skip”.

## 1. Detect markers, scope, prep _gate_

**Orchestration:** in-parent. Load [`references/markers-and-connectors.md`](references/markers-and-connectors.md).

Repo signals only first — no secret reads, no remote account calls yet:

- Config markers (`vercel.json`, `wrangler.toml` / `wrangler.json(c)`, `netlify.toml`, Infisical configs, `fly.toml`, Railway/Supabase markers, etc.)
- `.github` when remote **project/org settings** (not Actions pin bumps) are in play
- MCP namespaces available in this session; CLIs on PATH
- Stack skim: markers / MCP / CLI → provisional platform or migration skills under `~/.agents/skills`, repo `.agents/skills`, or `.cursor/skills` (do not install or update skills yourself)

List candidate services. Ambiguous accounts/projects → ask once; wait. Default: audit every detected candidate the user does not exclude.

**Prep _gate_** (one stop; skip when no provisional skills)

- Provisional skills → ask refresh or “OK as-is”
- Same user message may answer prep + first _connect_ asks when both are open

**Done when:** candidate list recorded; account/project ambiguity resolved or explicitly deferred; prep _gate_ answered or skipped; no secret values in context.

## 2. Connect (per service, optional)

**Orchestration:** in-parent.

For each candidate that needs live settings: propose one **CLI or MCP** path (_connect_) and wait for OK. Decline → skip that service with a note; continue the others. Skip the blocking ask only when an already-authenticated CLI/MCP returns metadata without secret values — still never dump secret values.

Confirm flags with `--help` / tool schemas; markers-and-connectors is a preferred-path sketch, not a flag encyclopedia.

**Done when:** every candidate is connected, skipped-with-reason, or deferred; each _connect_ OK (or skip) is recorded.

## 3. Gather config (safe)

**Orchestration:** in-parent, **in parallel**. Sub-agent when a gather’s raw output would _pollute_ the parent.

Load [`references/safe-reads.md`](references/safe-reads.md):

1. **Settings / metadata** — project/org/env shape, feature flags, domains, regions, resource names — never secret values
2. **In-repo platform config** — committed files that declare platform behaviour
3. **Automation** — existing IaC / platform-settings automation (Terraform, Pulumi, dashboard-as-code, sync scripts) if present

**Done when:** safe inventory exists per connected service; skips noted; nothing secret-valued entered context.

## 4. Prioritize

**Orchestration:** in-parent.

Build the working set:

- Security-relevant misconfig first
- Drift vs current (or target) docs
- Outdated platform features that need a config change
- Unchanged, skip → out of _batches_

**Done when:** ordered working set + later-batch list exist; every urgent misconfig is in a batch; stable items are unchanged-skip.

## 5. Docs and migrations

**Orchestration:** **1–N grouped sub-agents** when docs/skill reads would _pollute_ the parent; otherwise in-parent. Briefs stay tight: breaking / notables / skill name / CLI only.

Only for the priority set:

1. Matching skill → **read** it (SKILL.md); name it in notes. Compare to the provisional prep list; record any **delta**. Do not install or update skills yourself.
2. Official docs / CLI for current→target notables; breaking / security-relevant first
3. Point at docs/CLI/skill; do not paste a full migration guide

**Done when:** every priority finding has docs/CLI/skill notes (or “none found”); delta skills (if any) listed for the apply _gate_.

## 6. Report and proposition _gate_

**Orchestration:** in-parent.

Load [`references/report-template.md`](references/report-template.md). Write the report in chat (offer an exportable file; default chat-only).

The _roadmap_ is the plan: each _batch_ lists concrete safe changes (or points at the upcoming proposition) plus that batch’s verify steps. Do not re-plan after OK.

End with the _roadmap_ and a proposition **gate**; wait for explicit OK before the change proposition.

**Next:** offer `/audit-deps` for the repo package graph / pins. Do not auto-run it.

**Done when:** template filled, roadmap concrete enough to propose, proposition _gate_ answered; Next noted.

## 7. Proposition (after OK)

**Orchestration:** in-parent.

For the next _batch_ (or a single batch if risk is low): concrete **safe** changes — dashboard steps, CLI commands, or MCP ops that never embed secret values; in-repo config file edits when applicable; verify steps that are non-secret readbacks. Still no commit.

End with an apply **gate**; wait for explicit OK. If §5 produced a skill **delta**, include refresh / OK-as-is in the **same** stop. User narrows scope → adjust in a few lines, then continue.

**Done when:** proposition is concrete enough to apply without re-research; apply _gate_ answered (incl. delta skills if any).

## 8. Apply

**Orchestration:** edits + CLI/MCP in-parent, one _batch_ at a time. Verify: **sub-agent** when the check would _pollute_ the parent — pass/fail + failing diagnostics only; safe readback never dumps secret values.

Per batch: approved changes via in-repo edits and/or the approved _connect_ path → named skill/CLI when applicable → verify sub-agent (non-secret readback / nearest suite). Prefer documented paths over inventing flags.

On failure: fix or roll back **in-parent** (any size), then a **new** verify sub-agent before the next batch. Verify agents only run checks and return diagnostics. Offer the next batch in this flow.

**Done when:** accepted batches verified (or user stops).

## 9. Commit offer (end of flow)

**Orchestration:** in-parent.

Suggest **one** commit message for in-repo file changes only, in this repo’s style (`git log`, conventional / better-commits / gitmoji if present). No commit until the user asks. Remote-only batches → note there is nothing to commit (or only a follow-up doc), skip a fake message.

Several large / high-risk in-repo updates hard to review as one commit → ask one vs split, then suggest message(s).

Short re-mention of `/audit-deps` fine when package pins still look relevant; otherwise skip.

**Done when:** commit message offer delivered when in-repo files changed (and split preference asked when needed); git writes only on request.
