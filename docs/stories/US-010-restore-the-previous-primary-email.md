---
id: US-010
title: "Restore the previous primary email"
prd: PRD-002
---

# US-010 — Restore the previous primary email
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

**As an** account holder whose primary email was changed without consent, **I want** to restore the previous address from the mail link, **so that** I can recover the account after an invasion.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The previous address receives a restore link after a primary email change. The current session alone cannot complete the restore.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:46:45-03:00 -->

- **US-010.AC1** — When the previous address opens a valid restore link within 7 days of the email change, the web client shall submit the restore token.
- **US-010.AC2** — When the restore succeeds, the web client shall show that the previous primary email is restored and shall require a new sign-in.
- **US-010.AC3** — If the restore link is invalid, expired or older than 7 days, then the web client shall leave the current primary email unchanged.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

See [account flows](../design/account-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- Restoring an owner-only file key.
