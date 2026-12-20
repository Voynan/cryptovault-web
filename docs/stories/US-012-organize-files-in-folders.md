---
id: US-012
title: "Organize files in folders"
prd: PRD-003
---

# US-012 — Organize files in folders
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

**As a** verified file owner, **I want** to organize files in folders in the web client, **so that** I can find them regardless of type or upload path.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

Folders apply to files the owner uploaded and to files received through an open link.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

- **US-012.AC1** — When the owner creates a folder, the web client shall show that folder in the drive.
- **US-012.AC2** — When the owner moves a file to another folder, the web client shall show the file in the destination folder.
- **US-012.AC3** — When the owner opens a folder, the web client shall list the files in that folder regardless of file type or storage mode.
- **US-012.AC4** — If the account is unverified, then the web client shall withhold folder management.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

See [folder and upload-link flows](../design/folder-and-upload-link-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

- Public download of a folder.
