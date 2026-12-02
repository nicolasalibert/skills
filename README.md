# skills

My personal AI agent skills, usable by any tool that reads skills (Claude Code, Zed, T3 Code…).

## Skills

- [`audit-deps`](skills/audit-deps/SKILL.md)
- [`audit-platform`](skills/audit-platform/SKILL.md)

Each skill's purpose and invocation mode are defined in its `SKILL.md` frontmatter.

## Installation

Two methods, to choose per machine: use one or the other, not both, since they write to the same paths in `~/.agents/skills`.

### With the `skills` CLI: to use the skills

```bash
npx skills add nicolasalibert/skills
```

The CLI lets you choose the skills, the agents and the scope (project or global), then installs a copy. Update with `npx skills update`.

### With `link.sh`: to edit the skills

Clone the repository wherever you keep your projects, then run `link.sh` from it:

```bash
git clone https://github.com/nicolasalibert/skills.git
cd skills
./link.sh
```

`link.sh` creates, for each `skills/<name>/` containing a `SKILL.md`:

```
~/.agents/skills/<name>  →  <repo>/skills/<name>
~/.claude/skills/<name>  →  ../../.agents/skills/<name>
```

It can be rerun safely and never overwrites a real directory. The symlinks point to the clone's location: if you move it, run `./link.sh` again.

## Usage (with `link.sh`)

- **Edit**: edit directly in `skills/<name>/`; changes take effect immediately. Then commit and push.
- **Add**: create `skills/<name>/SKILL.md`, then run `./link.sh`.
- **Remove**: delete `~/.agents/skills/<name>` and `~/.claude/skills/<name>` (`link.sh` removes nothing), then the directory in the repository.

## Structure

```
skills/
  <name>/
    SKILL.md        # name + description frontmatter, then the instructions
    references/     # files loaded on demand (optional)
link.sh
```
