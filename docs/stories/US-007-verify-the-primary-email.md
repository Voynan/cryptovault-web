---
id: US-007
title: "Verify the primary email"
prd: PRD-002
---

# US-007 — Verify the primary email
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

**As an** account holder, **I want** to confirm my primary email from the web client, **so that** I can use the signed-in product functions.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

Unverified accounts can reach verification and recovery. Upload and wallet actions stay unavailable until the primary email is confirmed.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- **US-007.AC1** — When an unverified account holder requests verification, the web client shall ask the API to send the verification mail.
- **US-007.AC2** — When the account holder opens a valid verification link, the web client shall submit the token and show that the primary email is confirmed.
- **US-007.AC3** — If the verification link is invalid or expired, then the web client shall leave the account unverified and offer a new request.
- **US-007.AC4** — While the primary email is unconfirmed, the web client shall withhold upload, download, registration and wallet top-up.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

See [account flows](../design/account-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- Public verification, which needs no account.
