---
id: US-015
title: "Send feedback"
prd: PRD-004
---

# US-015 — Send feedback
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

**As a** signed-in account, **I want** to send a report from a rebuilt feedback page, **so that** I can tell the team about a bug or a suggestion.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

The current feedback page is not the version 2 screen. The page is rebuilt. Reports go to Heedful through the CryptoVault API. See [PRD-004](../prds/PRD-004-feedback-through-heedful.md).

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

- **US-015.AC1** — When a signed-in account opens the feedback page, the web client shall show a rebuilt form and shall not keep the version 1 form as the page.
- **US-015.AC2** — The feedback page shall use shadcn components for its form controls.
- **US-015.AC3** — When the account submits a category, title and description, the web client shall send the report through the CryptoVault API.
- **US-015.AC4** — Where the account attaches files, the web client shall accept only the types and sizes Heedful allows, up to 5 files.
- **US-015.AC5** — When the report is accepted, the web client shall show the Heedful ticket.
- **US-015.AC6** — If a field is invalid, then the web client shall show the field error and leave the report unsent.
- **US-015.AC7** — If sending fails, then the web client shall keep the same submission key for the retry.
- **US-015.AC8** — The web client shall not hold or send the Heedful secret key.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

See [feedback flows](../design/feedback-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

- Anonymous feedback.
- Showing Heedful triage status on this page.
