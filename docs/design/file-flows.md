# File flows
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Version 2 screen behavior. Existing version 1 pages are not the target design. No Figma file is linked yet. Last checked against the version 2 stories: 2026-12-19.

## Upload
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The owner chooses the file, storage mode, custody and registration. Owner-only upload shows the device-loss warning and refuses to start if the delivery key cannot be stored.

## Key collection
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The client unwraps the envelope locally. The owner saves the file key and confirms the save. Only then does the client acknowledge delivery.

## Download
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

Ordinary files download directly. Owner-only files download as ciphertext and decrypt in the browser. Shared-custody files can download as a readable copy after sign-in.

## Verification
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

A signed-out holder selects a readable copy and receipt. The result is match, mismatch or incomplete.

## Wallet
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-19T22:29:57-03:00 -->

The owner sees the USD balance, starts a Stripe top-up and may enable monthly automatic top-up.
