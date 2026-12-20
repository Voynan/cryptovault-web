---
id: US-014
title: "Upload a file through an open link"
prd: PRD-003
---

# US-014 — Upload a file through an open link
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

**As an** uploader, **I want** to send a file through an open link, **so that** I can deliver it without signing in to the owner's drive.

## Context
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

The public page shows the link rules. The uploader does not need a verified account.

## Acceptance criteria
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:58:17-03:00 -->

- **US-014.AC1** — When the uploader opens an active link, the web client shall show the destination rules and a file picker.
- **US-014.AC2** — Where the link requires an email, the web client shall collect that email before sending the file.
- **US-014.AC3** — When the upload is accepted, the web client shall show that the file was received.
- **US-014.AC4** — If the file breaks the link rules, then the web client shall refuse the upload and show the rule that failed.
- **US-014.AC5** — The public upload page shall not list or download the destination folder.
- **US-014.AC6** — After a successful upload, the web client shall not offer download of the file that was sent.
- **US-014.AC7** — If the link is disabled or its lifetime has ended, then the web client shall refuse the upload and show that the link is closed.

## Design
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

See [folder and upload-link flows](../design/folder-and-upload-link-flows.md).

## Out of scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

- Signing in as the folder owner from the public upload page.
