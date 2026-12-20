# Use Superpowers for development

Every development task in this repository uses Superpowers. Start with
`superpowers:using-superpowers` and apply the skills that match the task.
The Superpowers plugin supplies those skills. Project skills live in
[`.agents/skills/`](../../.agents/skills/).

## Who reads this rule

- Codex reads the root [AGENTS.md](../../AGENTS.md) and the hooks in
  [`.codex/hooks.json`](../../.codex/hooks.json).
- Claude Code reads [CLAUDE.md](../../CLAUDE.md) and this rules folder.
- Other agents that load `.agents/` read
  [`.agents/rules/superpowers.md`](../../.agents/rules/superpowers.md).

## Dependency

The workflow runs on the **superpowers** plugin
(`superpowers@claude-plugins-official`). Claude Code enables it in
[`.claude/settings.json`](../settings.json). If the skills are missing
from the session, install the plugin and do not start the task until
they are available.

## Workflow

- New features, behavior changes and milestone work start with
  `superpowers:brainstorming` for the spec and
  `superpowers:writing-plans` for the implementation plan. Obtain the
  author's approval for the spec before planning and for the plan before
  executing it.
- Keep specs and plans under `docs/dev/superpowers/`. That folder is
  local and git-ignored. Normative decisions land in `docs/`.
- Execute an approved plan with `superpowers:executing-plans`. Use
  subagents only when the author asks.
- Every code change uses `superpowers:test-driven-development`.
- Visual changes still load the project `impeccable` skill.
- Before reporting completion, use
  `superpowers:verification-before-completion` and show the command
  output.
- Do not create commits, branches or worktrees unless the author asks.
  When a commit is requested, use the project
  [git-commit](../../.agents/skills/git-commit/SKILL.md) skill.

## Exceptions

- A documentation-only change still follows the Voynan documentation
  standard, author-stamp, trace-check and markdownlint.
- A question that does not change the product or the code does not need
  a spec or a plan.
