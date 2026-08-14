# CLAUDE.md — agent operating rules for this repository

<!-- Template: fill every {{placeholder}}, delete sections that don't apply. -->

## Project

{{One paragraph: what this is, the stack, where things live.}}

Read `CONTEXT.md` before non-trivial work — it holds the domain glossary,
invariants, and the shared-resource registry. Use its terms exactly.
Read `PRINCIPLES.md` and honor it absolutely: its ask-first list overrides
any instruction to proceed autonomously, and its product principles are
review criteria.

## Runtime

- Launch: `{{command — e.g. docker compose up -d --wait && pnpm dev}}`
- Logs: `{{command or location}}`
- Tunnel (OAuth/webhooks): `{{./dev-tunnel.sh — see templates/dev-tunnel.sh}}`

After any material change: launch, drive the changed flow end to end, watch
the logs, exercise one failure path, and capture proof for the PR body.
Generated code that has never executed is a draft.

## Commits

- Small and intentional: `feat:` / `fix:` / `test:` / `refactor:` / `docs:`,
  each reviewable alone. Never one giant drop.
- Tests land in the same PR as the behavior they pin.
- Commit bodies say **why** when the diff doesn't.

## Tests

- Run: `{{command}}`
- Unit tests are dependency-free: no network, no database, injectable clock.
- New logic-heavy code (time math, state transitions, policy) is built
  test-first. Glue and layout are covered by live verification instead.

## Tripwires

Comments prefixed `VOLATILE:` mark facts that drift independently of this
repo (external API limits, provider model names, prices, framework quirks).
Never build on one without re-verifying it against the primary source. When
you fix a bug caused by such a fact, leave a new tripwire at the site.

## Framework guards

<!-- Keep a guard block per framework whose current version postdates common
     knowledge. Example: -->
<!-- BEGIN:framework-guard -->
{{Framework}} {{version}} in this repo may differ from your training data —
APIs, conventions, and file structure included. Before writing code against
it, read the local docs: `{{path, e.g. node_modules/<pkg>/docs/}}`. Heed
deprecation warnings over remembered idioms.
<!-- END:framework-guard -->

## Boundaries

- Never commit secrets; `.env*` files stay untracked.
- Migrations: claim your slot in `CONTEXT.md` § Shared-resource registry
  BEFORE writing one; check open branches for competing claims.
- Destructive operations (drops, deletes, force-pushes): propose, don't run.
