# Safe reads

Positive target: gather **names, shapes, and settings** — never secret **values**. Pair with the hard guardrail in `SKILL.md`.

## Prefer

- Commands / MCP tools that list projects, envs, domains, regions, feature flags, resource IDs, and setting keys
- Manifests and committed config that declare bindings by **name** (e.g. env var keys, secret binding names) without embedding values
- `gh` / platform APIs that return policy and settings objects with values redacted or omitted
- Redact anything unexpected before it enters the report or a sub-agent handoff: replace values with `[redacted]`; keep the key name

## Stop and switch

If a tool, CLI flag, or MCP response would echo API tokens, private keys, connection strings with credentials, or env **values**:

1. Abort that read path
2. Retry with a metadata-only flag/tool, or read only in-repo non-secret config
3. If no safer path exists → skip that surface with reason (“would expose secret values”)

Do not paste `.env` contents, dashboard “reveal secret” panels, or token create responses into context “for analysis.”

## What may appear in reports and propositions

| Allowed | Forbidden |
| ------- | --------- |
| Secret / env **names** and whether set / missing | The secret or env **value** |
| Project / org / team IDs and slugs | Session cookies, PATs, API tokens |
| Domain, region, plan, feature-flag state | Private key material, webhook signing secrets |
| CLI/MCP ops that set or rotate by **name** | Commands with inline `--token=…` / password literals |
| “Configure `DATABASE_URL` in the host dashboard” | Example values that look like real credentials |

## Automation inventory

When listing Terraform/Pulumi/sync scripts: cite resource types and key names; do not expand variable values from state backends or remote secret stores into the chat.
