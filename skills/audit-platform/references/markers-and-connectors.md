# Markers and connectors

Detection map for this _audit_. Confirm flags and subcommands with `--help` / MCP tool schemas; this file is a preferred-path sketch, not a credential or flag encyclopedia. Environment (repo files, PATH, available MCP namespaces) is the source of truth.

## Marker → candidate

| Marker / signal | Candidate service |
| --------------- | ----------------- |
| `vercel.json`, `.vercel/`, `VERCEL_*` **names** in env templates | Vercel |
| `wrangler.toml` / `wrangler.json` / `wrangler.jsonc`, `cloudflare.config.ts` | Cloudflare |
| `netlify.toml`, `.netlify/` | Netlify |
| `.infisical.json`, `infisical.yaml`, Infisical project refs | Infisical |
| Upstash / Redis host markers, `@upstash/*` used with hosted config | Hosted Redis (e.g. Upstash) |
| `fly.toml` | Fly.io |
| `railway.toml` / `railway.json`, Railway project link | Railway |
| `supabase/` config, Supabase project ref files | Supabase |
| `.github/` when the ask is remote **repo/org settings** (branch protection, rulesets, secrets **names**, environments) — not Actions version pins | GitHub |
| GitLab CI/project config with remote settings intent | GitLab |
| MCP namespace present for a SaaS (Vercel, Cloudflare, Neon, …) | That SaaS (even without a local config file) |
| CLI on PATH (`vercel`, `wrangler`/`cf`, `gh`, `infisical`, `upstash`, …) + matching marker | Prefer that CLI for _connect_ |

Add other SaaS the same way: a repo or session signal → one candidate. Do not invent services with no signal.

## Preferred _connect_ patterns

Propose one path per service; user may decline → skip with note.

| Service | Prefer | Fallback |
| ------- | ------ | -------- |
| Vercel | MCP if present and metadata-capable; else `vercel` CLI | Dashboard steps in the proposition |
| Cloudflare | MCP if present; else `wrangler` or `cf` per project convention | Dashboard |
| Netlify | `netlify` CLI | Dashboard |
| Infisical | `infisical` CLI (metadata / project shape only) | Dashboard; never dump secret values |
| Hosted Redis / Upstash | MCP or `upstash` CLI for database/index metadata | Dashboard |
| GitHub remote settings | `gh` API/CLI for repo/org settings | MCP if present |
| GitLab | `glab` / API | Dashboard |
| Neon / similar DB hosts | MCP read tools when available | CLI / dashboard |

When both MCP and CLI exist, pick the path that returns **settings shape without secret values**. If unsure, propose both briefly and let the user choose.

## Scope asks

- Multiple linked projects/accounts for one marker → ask once which to audit
- Marker present but no CLI/MCP and user declines dashboard-only work → skip with reason
- `.github` Actions **pins** alone → out of scope; point at `/audit-deps`
