---
id: US-001
title: "Upload a file and track storage and registration"
prd: PRD-001
---

# US-001 — Upload a file and track storage and registration
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

**As a** file owner, **I want** to upload a file and follow storage and registration separately, **so that** I can leave the page without losing the work.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Version 2 replaces the current upload screens. The API accepts the upload and continues processing after the response.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- **US-001.AC1** — When the owner submits a file, the web client shall send the selected storage mode, custody mode and registration choice to the API.
- **US-001.AC2** — When the owner chooses owner-only custody, the web client shall create and persist a delivery key pair before the upload starts.
- **US-001.AC3** — If the web client cannot persist the delivery private key, then it shall refuse the owner-only upload and explain why.
- **US-001.AC4** — Before an owner-only upload starts, the web client shall warn that losing the local key store before saving the file key makes the file unreadable.
- **US-001.AC5** — When the upload is accepted, the web client shall show storage status and registration status separately.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

See [file flows](../design/file-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- Wallet top-up, covered by US-005.
