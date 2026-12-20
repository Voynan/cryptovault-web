# CryptoVault Frontend

## Superpowers

Use Superpowers for every development task in this repository. Start with `superpowers:using-superpowers` and apply the skills relevant to the task. Codex reads this file and the project hooks in `.codex/hooks.json`. Claude Code reads `CLAUDE.md` and `.claude/rules/`. Agents that load `.agents/` follow `.agents/rules/`. The shared rule is [`.agents/rules/superpowers.md`](.agents/rules/superpowers.md).

## Language requirement

Write all new or updated code and documentation exclusively in English. This applies to identifiers, comments, tests, configuration comments, README files, and user-facing text outside the localization resources.

The only exception is translated text in the web client's dedicated i18n resources, such as locale catalogs or translation dictionaries. Keep resource keys and localization code in English. Route localized component text through i18n.

## Documentation

Follow the [Voynan documentation standard](docs/README.md). Update the affected documents alongside behavior changes. Tests that verify documented acceptance criteria or requirements cite their IDs in the `it()` or `test()` title using the [traceability checker's conventions](tools/trace-check/README.md).

Run `python tools/trace-check/trace_check.py --docs docs --tests CryptoVault/src` and `npx --yes markdownlint-cli2@0.23.3` when changing the documentation or its requirement coverage. Install the Python checker dependencies from `tools/trace-check/requirements.txt` if needed.

## Impeccable is required for visual changes

- Load `$impeccable` before any visual change. If the skill is unavailable in the current session, read the installed [SKILL.md](.agents/skills/impeccable/SKILL.md). This applies to components, pages, layouts, UI states, displayed text, animations, styles, themes, tokens, and assets that affect presentation.
- Run the `context` step from the frontend root and follow the skill's playbook. Read `reference/craft-floor.md` before the first visual edit and check the rendered result at the affected viewport sizes.
- Use `apply_patch` for visual edits whenever possible to trigger the automatic detector. Run the detector before handing off any visual change, including changes made by scripts or tools outside the hook's coverage. Run the following command from the repository root with the changed UI files that still exist. Check the rendered screen for removals, assets, and formats that the static detector cannot scan.

  ```sh
  .agents/skills/impeccable/scripts/impeccable detect CryptoVault/src/path/Component.tsx
  ```

- The official hook in `.codex/hooks.json` checks direct edits and runs another review at the end of the turn. Start Codex in this repository and approve the hook in `/hooks` the first time or when its configuration changes. When working from a session opened in the API repository, run the check explicitly from the frontend root.
- Address relevant findings in the changed code. Use the current code and styles as the visual reference until the redesign establishes a new design system.

## Development

- The React 19 application uses Vite, TypeScript, and Tailwind and lives in `CryptoVault/`. Run `npm run dev`, `npm run lint`, `npm run build`, and `npm run preview` there. The project has no test runner configured.
- Version 2 screens use shadcn components almost exclusively. Build forms, dialogs, menus and feedback states from `src/components/ui/`. Add a non-shadcn control only when shadcn has no equivalent, and keep that exception local.
- Requests flow from page to hook to service to `apiInstance` (Axios). Use `VITE_API_BASE_URL` and preserve `withCredentials`, cookie-based refresh, and the `sessionExpired` event on refresh failure. Hooks manage loading and surface errors through `MessageContext` (Sonner).
- `App.tsx` configures public and private routes. Preserve `AuthGuard` for `/app/*` and use the constants in `src/routes/paths.ts`. Shared contexts include `AuthContext`, `AccountContext`, and `MessageContext`.
- Keep screens in `src/pages/` and domain components in `src/components/`. Update the Shadcn/Radix primitives in `src/components/ui/` when the change is part of the design system. Use the `@/` alias for modules under `src/`, keep shared types in `src/types/`, and use `ApiErrorResponse` for API errors.
- See `CryptoVault/.env.example` for public variables. `CryptoVault/vercel.json` forwards `/api`, `/admin`, and `/system` to the backend and serves `index.html` for SPA routes.
