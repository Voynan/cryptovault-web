# Feedback flows
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

Version 2 feedback screen behavior. The current feedback page is not the target design. No Figma file is linked yet. Last checked against the feedback story: 2026-12-20.

## Open the page
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

A signed-in account opens the feedback page. The page is rebuilt from shadcn form controls. The version 1 form is not reused.

## Send a report
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

The account chooses `bug`, `suggestion` or `other`, writes a title and a description, and may attach allowed screenshots or recordings. The client sends the report through the CryptoVault API. On success the page shows the Heedful ticket.

## Refusal
<!-- author-stamp: session=7cfb82b0-a33d-4c1a-b10a-171824c7147d | author=Kaio Vinícios <kvsgpro@outlook.com> | at=2026-12-20T15:40:57-03:00 -->

A missing field, a refused attachment or a failed send stays on the page with the reason. A retry after failure uses the same submission key.
