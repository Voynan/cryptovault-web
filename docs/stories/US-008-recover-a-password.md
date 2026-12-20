---
id: US-008
title: "Recover a password"
prd: PRD-002
---

# US-008 — Recover a password
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

**As an** account holder who cannot sign in, **I want** to recover my password in the web client, **so that** I can restore access.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The recovery request uses a username, primary email or confirmed recovery email. The API returns the same acceptance message in every case.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- **US-008.AC1** — When the visitor submits a recovery identifier, the web client shall show the same acceptance message whether or not an account matches.
- **US-008.AC2** — When the visitor opens a valid reset link, the web client shall collect a new password and submit it with the token.
- **US-008.AC3** — When the reset succeeds, the web client shall require a new sign-in.
- **US-008.AC4** — If the reset link is invalid or expired, then the web client shall refuse the password change and offer a new recovery request.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

See [account flows](../design/account-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- Restoring an owner-only file key.
