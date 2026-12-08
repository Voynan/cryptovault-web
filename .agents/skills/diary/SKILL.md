---
name: diary
description: Write or update the developer's diary entry for a day in docs/dev/diary/DD-MM-YYYY.md — what was done and the next planned step, headed by a Markdown comment with the developer, the finish time and the Codex thread IDs. Use when the developer asks to write, update or close the diary, the day's log or a session summary ("escreva o diary", "diário de hoje", "fecha o dia", "write today's diary"). Entries are personal and never committed.
---

# Developer diary

A short private log that lets the developer pick up exactly where they stopped. One file per day,
written in English and kept private.

## Where it lives

- `docs/dev/diary/DD-MM-YYYY.md`, for today unless the developer names another day — for example
  `docs/dev/diary/18-10-2026.md`.
- `docs/dev/diary/` is git-ignored. Before writing, from the repository root, verify the target is ignored with
  `git check-ignore -q -- docs/dev/diary/<file>` and untracked with `git ls-files -- docs/dev/diary/<file>`.
  Proceed only if the first command succeeds and the second prints nothing.
- Never stage, commit, force-add or push an entry, and never quote one in a pull request, an
  issue or a published document. The diary is a convention for the developer, nothing more.

## Gather the header

| Field | Source |
|---|---|
| `developer` | `git config user.name` and `git config user.email` |
| `finished` | Use the user's configured time zone and record the time when the entry is written. With a known IANA zone, use `TZ=America/Maceio date '+%Y-%m-%d %H:%M %z'`, substituting the user's zone if different. |
| `codex-sessions` | Use the current `CODEX_THREAD_ID` when the harness exposes it, or an ID supplied by the developer. Omit the field on new entries if the current ID is unavailable. |

## Write the entry

```markdown
<!--
developer: <name> <email>
finished: <YYYY-MM-DD HH:MM ±hhmm>
codex-sessions:
  - <thread id>
-->

# DD-MM-YYYY

## What was done

- one line per result: what changed and where (ADR, file, commit hash)

## Next step

- the next concrete action, and what it waits on, if anything
```

- **Language.** Write the diary in English, including headings and updates to existing entries.
- **Concise and direct.** Report results, not narration: three to eight bullets of work, one to
  three of next steps. Name files, ADRs and commit hashes so the developer can jump straight to
  them.
- **Always both sections.** An entry without a next step is not finished.
- **No secrets.** Never paste keys, tokens or plaintext the project encrypts, even in a private
  file.

## A day that already has an entry

Update the file instead of replacing it:
- keep existing session IDs and fields. Append the current ID to `codex-sessions` only if it is known and absent;
- set `finished` to now;
- add new bullets under the work section without repeating earlier ones;
- rewrite the next-step section so it reflects the latest plan.