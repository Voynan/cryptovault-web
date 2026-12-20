---
id: US-004
title: "Verify a copy against a receipt"
prd: PRD-001
---

# US-004 — Verify a copy against a receipt
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

**As a** receipt holder, **I want** to check a copy on my device, **so that** I can validate a document without uploading it.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Verification is public. The browser hashes the readable copy locally.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- **US-004.AC1** — When a signed-out holder selects a readable file and receipt, the web client shall hash the file on the device and shall not upload the file contents.
- **US-004.AC2** — When the evidence validates and the digests match, the web client shall show a match.
- **US-004.AC3** — When the evidence validates and the digests differ, the web client shall show a mismatch.
- **US-004.AC4** — If the evidence cannot be validated, then the web client shall show an incomplete check.
- **US-004.AC5** — When the holder selects an encrypted candidate, the web client shall decrypt it locally before hashing.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

See [file flows](../design/file-flows.md).
