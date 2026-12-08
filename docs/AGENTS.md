# Working in docs

Read the [documentation standard](README.md) and the target folder's README before editing. Start new documents from the [templates](./_templates/README.md). Cite upstream artifacts by ID in front matter. Assign the next ID based on the highest existing ID and preserve existing IDs, including acceptance criteria IDs.

Keep private notes under `docs/dev/`. Use [author-stamp](../.agents/skills/author-stamp/SKILL.md) for changes to project Markdown. Codex can stamp `apply_patch` edits through the project hooks. Use the manual skill commands for shell or generated edits.

Before handing off documentation changes, run the traceability and Markdown checks documented in the repository's root `AGENTS.md`. Keep generated traceability matrices out of Git.
