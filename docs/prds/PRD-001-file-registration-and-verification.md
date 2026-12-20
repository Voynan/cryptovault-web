---
id: PRD-001
title: "Store a file with optional encryption and blockchain registration"
status: approved
owner: "Kaio Vinícios"
---

# PRD-001 — Store a file with optional encryption and blockchain registration
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

## Problem
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The web client must offer the same version 2 file journeys as the API: store, choose custody, collect an owner-only key, download, register and verify. Existing pages and components are not a constraint. The API PRD remains the product source: [PRD-001](https://github.com/Voynan/cryptovault-api/blob/development/docs/prds/PRD-001-file-registration-and-verification.md).

## Goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- Let a signed-in owner upload a file, choose storage and custody, and track storage and registration separately.
- Let the owner collect and save an owner-only file key on the same browser profile.
- Let the owner download a readable copy under the selected custody mode.
- Let a signed-out verifier check a readable copy and receipt on the device.
- Let the owner top up the prepaid wallet. Wallet details follow the API [PRD-002](https://github.com/Voynan/cryptovault-api/blob/development/docs/prds/PRD-002-prepaid-wallet-and-pay-as-you-go.md).

## Non-goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- Reusing the current version 1 screens as the version 2 design.
- Subscription checkout, which waits until v2.1.

## Users
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

A file owner uses the signed-in app. A verifier uses the public verification flow.

## Scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The client implements upload, key collection, download, registration status, receipt display, public verification and wallet top-up. Owner-only decryption happens in the browser. The file key is not sent to the API.

## Success metrics
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The web flows meet the acceptance criteria in the web stories.

## Constraints and dependencies
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The client uses the version 2 API contract and cookie authentication. Version 2 replaces version 1.

## Risks and assumptions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

| Risk | Consequence | Validation |
| --- | --- | --- |
| The browser cannot persist the delivery private key | Owner-only upload would be unrecoverable | Refuse that upload and explain why |
| The owner clears site data before saving the file key | The file becomes unreadable | Warn before owner-only upload |

## Release plan
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Build the version 2 screens from these stories. Do not treat the current pages as the target design.

## Open questions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- Which visual design system will the version 2 screens use? The product owner decides before visual implementation.
