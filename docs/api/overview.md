# API overview
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The web client consumes the version 2 API contract published by the API repository. Browser requests keep cookie authentication and `withCredentials`.

## File operations
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Upload, status, key collection, download, registration, receipt and verification follow the API documents for [files](https://github.com/Voynan/cryptovault-api/blob/development/docs/api/files.md), [registration](https://github.com/Voynan/cryptovault-api/blob/development/docs/api/registration.md) and [verification](https://github.com/Voynan/cryptovault-api/blob/development/docs/api/verification.md).

## Outside that contract
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

Email change, password recovery, Google sign-in, wallet top-up and feedback submission stay on account, billing and support endpoints used by the web client. They are not part of the file-operations contract offered to integrators. Account behavior is described in [account flows](../design/account-flows.md). Feedback behavior is described in [feedback flows](../design/feedback-flows.md).
