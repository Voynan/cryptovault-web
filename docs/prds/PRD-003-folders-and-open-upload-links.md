---
id: PRD-003
title: "Organize files in folders and receive uploads through an open link"
status: approved
owner: "Kaio Vinícios"
---

# PRD-003 — Organize files in folders and receive uploads through an open link
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:34:26-03:00 -->

## Problem
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

The web client must let a verified owner organize files in folders and open a link that receives uploads into one folder. Existing version 1 screens are not the target design. The API PRD remains the product source: [PRD-004](https://github.com/Voynan/cryptovault-api/blob/development/docs/prds/PRD-004-folders-and-open-upload-links.md).

## Goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:58:17-03:00 -->

- Let the owner create folders and move files between them.
- Let the owner create an upload link, set its rules and disable it.
- Let the owner set a maximum file size up to the published system maximum.
- Let the owner choose a lifetime in hours or days, or no time limit, with a confirmation warning when no time limit is chosen.
- Let an uploader send a file through that link without a verified account.
- Keep the public upload page from downloading the file that was sent.

## Non-goals
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

- Public download of the folder through the upload link.
- Reusing the current version 1 screens as the version 2 design.

## Users
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

A verified owner manages folders and links. An uploader uses the public upload page.

## Scope
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

The client implements folder navigation, file moves, upload-link setup and the public upload page.

## Success metrics
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

The web flows meet the acceptance criteria in the web folder and upload-link stories.

## Constraints and dependencies
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

The client uses the version 2 folder and upload-link APIs. Direct drive upload still requires a verified account.

## Risks and assumptions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

| Risk | Consequence | Validation |
| --- | --- | --- |
| The public page offers folder download | The link leaks the owner's files | Open the link and confirm download is absent |
| The owner cannot find a received file | The upload appears lost | Upload through the link and open the destination folder |

## Release plan
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

Build the version 2 folder and upload-link screens from these stories.

## Open questions
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T23:52:57-03:00 -->

- Which visual design system will the version 2 screens use? The product owner decides before visual implementation.
