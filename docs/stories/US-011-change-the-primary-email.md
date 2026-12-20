---
id: US-011
title: "Change the primary email"
prd: PRD-002
---

# US-011 — Change the primary email
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

**As a** verified account holder, **I want** to change my primary email, **so that** I can keep using an address I control.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

Email change is a web account action. After the change, the new address is unconfirmed and the previous address receives a restore link.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:46:45-03:00 -->

- **US-011.AC1** — When the verified account holder submits a new primary email and the current password, the web client shall request the change.
- **US-011.AC2** — When the change succeeds, the web client shall show that the new primary email must be confirmed.
- **US-011.AC3** — If the account is unverified, then the web client shall refuse the primary email change.
- **US-011.AC4** — When the change succeeds, the web client shall tell the account holder that the previous address can restore the account for 7 days.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

See [account flows](../design/account-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- File-operations API support for email change.
