---
id: PRD-004
title: "Send product feedback through Heedful"
status: draft
owner: "Kaio Vinícios"
---

# PRD-004 — Send product feedback through Heedful
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

## Problem
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

The signed-in feedback page already exists, but it is a version 1 form: text only, stored by CryptoVault, and not the version 2 design. The page must be rebuilt. The API PRD remains the product source: [PRD-005](https://github.com/Voynan/cryptovault-api/blob/development/docs/prds/PRD-005-feedback-through-heedful.md).

## Goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

- Rebuild the feedback page instead of keeping the current screen.
- Let a signed-in account send a Heedful report, with optional screenshots or recordings.
- Show the ticket after Heedful accepts the report.
- Build the page from shadcn components.

## Non-goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

- Reusing the current feedback page as the version 2 design.
- Calling Heedful from the browser with the secret key.
- A CryptoVault triage screen.

## Users
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

A signed-in account opens the feedback page from the app.

## Scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

The client rebuilds the feedback page, submits through the CryptoVault API and shows success, field errors and attachment refusals.

## Success metrics
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

The rebuilt page meets the acceptance criteria in the feedback story.

## Constraints and dependencies
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

The client uses the version 2 feedback endpoints. Version 2 screens use shadcn components for the form controls. The visual design system is still an open choice before visual implementation.

## Risks and assumptions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

| Risk | Consequence | Validation |
| --- | --- | --- |
| The old form stays in place | Reports never reach Heedful | Open the page and submit a report |
| The page uses one-off controls | The version 2 screen diverges from the component rule | Inspect the rebuilt form |

## Release plan
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

Replace the current feedback page when the Heedful submission path exists.

## Open questions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

- Which visual design system will the version 2 screens use? The product owner decides before visual implementation.
