---
id: US-013
title: "Manage an open upload link"
prd: PRD-003
---

# US-013 — Manage an open upload link
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

**As a** verified file owner, **I want** to open an upload link for a folder and set its rules, **so that** other people can send files into that folder.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

The owner chooses the destination folder and the link rules before sharing the link.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:58:17-03:00 -->

- **US-013.AC1** — When the owner creates an upload link, the web client shall let the owner choose the destination folder.
- **US-013.AC2** — When the owner sets the link rules, the web client shall collect allowed file types, maximum file size up to the published system maximum, whether an uploader email is required, the storage choice and the lifetime.
- **US-013.AC3** — When the link is created, the web client shall show the link for the owner to copy.
- **US-013.AC4** — When the owner disables the link, the web client shall show that the link no longer accepts uploads.
- **US-013.AC5** — When the owner chooses a lifetime, the web client shall accept a duration in hours or days.
- **US-013.AC6** — When the owner chooses no time limit, the web client shall ask for confirmation before creating the link and shall warn that the link stays open until the owner disables it.
- **US-013.AC7** — If the owner sets a maximum file size above the published system maximum, then the web client shall refuse that setting.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

See [folder and upload-link flows](../design/folder-and-upload-link-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

- Public download through the same link.
