---
id: US-005
title: "Top up the prepaid wallet"
prd: PRD-001
---

# US-005 — Top up the prepaid wallet
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

**As a** file owner, **I want** to add USD balance to my wallet, **so that** I can pay for version 2 usage.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Wallet top-up is a web account action. It is outside the file-operations API contract. The wallet rules live in the API PRD-002.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- **US-005.AC1** — When the owner starts a top-up, the web client shall open Stripe Checkout for the chosen pack.
- **US-005.AC2** — When Stripe confirms payment, the web client shall show the updated wallet balance.
- **US-005.AC3** — Where the owner enables monthly automatic top-up, the web client shall collect consent to save the payment method for that purpose.
- **US-005.AC4** — If a billable action is refused for insufficient balance, then the web client shall show the quote and offer a top-up.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

See [file flows](../design/file-flows.md).
