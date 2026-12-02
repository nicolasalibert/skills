# skills

My personal AI agent skills, usable by any tool that reads skills (Claude Code, Zed, T3 Code…).

## Skills

Each skill's purpose and invocation mode are defined in its `SKILL.md` frontmatter.

## Installation

### With the `skills` CLI: to use the skills

```bash
npx skills add nicolasalibert/skills
```

The CLI lets you choose the skills, the agents and the scope (project or global), then installs a copy. Update with `npx skills update`.

## Structure

```
skills/
  <name>/
    SKILL.md        # name + description frontmatter, then the instructions
    references/     # files loaded on demand (optional)
```
