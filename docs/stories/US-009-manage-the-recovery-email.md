---
id: US-009
title: "Manage the recovery email"
prd: PRD-002
---

# US-009 — Manage the recovery email
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

**As a** verified account holder, **I want** to set and confirm a recovery email, **so that** I can recover access if I lose the primary mailbox.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The recovery email stays private. It must differ from the primary email and must be confirmed before recovery use.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- **US-009.AC1** — When the verified account holder submits a recovery email and the current password, the web client shall save the recovery email as unconfirmed.
- **US-009.AC2** — When the account holder opens a valid recovery-email confirmation link, the web client shall show that the recovery email is confirmed.
- **US-009.AC3** — If the recovery email equals the primary email, then the web client shall refuse the change.
- **US-009.AC4** — The web client shall not display the recovery email on a receipt or a public verification page.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

See [account flows](../design/account-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- Using the recovery email as the address shown on a receipt.
