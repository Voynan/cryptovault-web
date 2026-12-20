---
id: US-002
title: "Collect and save an owner-only file key"
prd: PRD-001
---

# US-002 — Collect and save an owner-only file key
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

**As a** file owner, **I want** to collect the file key after encryption finishes, **so that** I can keep the only copy that opens the file.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Owner-only delivery can resume on the same browser profile. Opening the collection screen does not complete delivery.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

- **US-002.AC1** — When an owner-only file is available, the web client shall fetch the pending envelope and unwrap it locally.
- **US-002.AC2** — When the owner returns on the same browser profile, the web client shall resume collection of the same envelope.
- **US-002.AC3** — The web client shall keep delivery pending until the owner confirms that the file key was saved.
- **US-002.AC4** — When the owner confirms the save, the web client shall acknowledge delivery with the secret from that envelope.
- **US-002.AC5** — If the acknowledgment response is lost, then the web client shall retry the same acknowledgment safely.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

See [file flows](../design/file-flows.md).
