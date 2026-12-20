---
id: US-006
title: "Sign in and create an account"
prd: PRD-002
---

# US-006 — Sign in and create an account
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

**As a** visitor, **I want** to create an account and sign in with email or Google, **so that** I can use the signed-in web client.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

Version 2 replaces the current account screens. Browser requests keep cookie authentication.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- **US-006.AC1** — When the visitor submits a valid username, primary email and password, the web client shall create the account through the API.
- **US-006.AC2** — When the visitor chooses Google sign-in, the web client shall complete Identity Platform sign-in and then establish the CryptoVault cookie session.
- **US-006.AC3** — When sign-in succeeds, the web client shall keep the session in HTTP-only cookies and shall not store access or refresh tokens in script-readable storage.
- **US-006.AC4** — If sign-in fails, then the web client shall show a generic failure and shall not reveal whether the primary email is registered.
- **US-006.AC5** — When the signed-in user signs out, the web client shall end the cookie session.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

See [account flows](../design/account-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- File upload, covered by US-001.
