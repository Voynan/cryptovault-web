---
id: US-003
title: "Download a readable copy"
prd: PRD-001
---

# US-003 — Download a readable copy
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

**As a** file owner, **I want** to download my file under the custody I chose, **so that** I can use it even if registration is still pending.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Owner-only files arrive as ciphertext. Shared-custody files can be decrypted by the service for the authenticated owner.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- **US-003.AC1** — When storage has completed, the web client shall allow download whether registration is off, pending, failed or final.
- **US-003.AC2** — When the owner downloads an ordinary file, the web client shall save the original bytes.
- **US-003.AC3** — When the owner downloads an owner-only file, the web client shall fetch the ciphertext and decrypt it locally with the file key.
- **US-003.AC4** — The web client shall not send an owner-only file key to the API.
- **US-003.AC5** — When the authenticated owner downloads a shared-custody file, the web client shall request a readable copy without requiring the owner's saved key.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

See [file flows](../design/file-flows.md).
