---
id: PRD-002
title: "Account access, verification and recovery"
status: approved
owner: "Kaio Vinícios"
---

# PRD-002 — Account access, verification and recovery
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:34:26-03:00 -->

## Problem
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The web client must offer version 2 account journeys: sign-in with email or Google, email verification, password recovery, recovery email, primary email change and restore after an invasion. Existing version 1 screens are not the target design. The API PRD remains the product source: [PRD-003](https://github.com/Voynan/cryptovault-api/blob/development/docs/prds/PRD-003-account-access-and-recovery.md).

## Goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- Let a visitor create an account and sign in with email or Google.
- Keep the browser session in HTTP-only cookies.
- Let an unverified account confirm the primary email and recover a password.
- Let a verified account set a recovery email and change the primary email.
- Let the previous primary email restore the account after an unauthorized change.

## Non-goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

- Reusing the current version 1 account screens as the version 2 design.
- File upload and wallet top-up, which stay in PRD-001.

## Users
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

A visitor creates an account. An account holder signs in, verifies email and recovers access.

## Scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The client implements sign-in, Google sign-in, verification, password recovery, recovery email, primary email change, email restore and the unverified-account gate.

## Success metrics
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The web flows meet the acceptance criteria in the web account stories.

## Constraints and dependencies
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

The client uses cookie authentication and the version 2 account APIs. Version 2 replaces version 1.

## Risks and assumptions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

| Risk | Consequence | Validation |
| --- | --- | --- |
| Google sign-in stores tokens in script-readable storage | Session theft | Inspect cookies and browser storage after sign-in |
| Recovery UI reveals whether an account exists | Account enumeration | Compare known and unknown recovery attempts |
| Unverified UI still offers upload | Unconfirmed accounts store files | Attempt upload before verification |

## Release plan
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:46:35-03:00 -->

Build the version 2 account screens from these stories. Do not treat the current pages as the target design.

## Open questions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:46:45-03:00 -->

- Which visual design system will the version 2 screens use? The product owner decides before visual implementation.
- The accepted rate limits and the 7-day email rollback window follow the API PRD-003.
