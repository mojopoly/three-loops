# The Playbook

The per-feature operating manual. Each step has an entry condition, an exit
artifact, and a named skill. Skip a step only when you can say why.

## 0. Route the work

| Kind of work | Path |
|---|---|
| Design question ("should this be X or Y?") | `/spike`, then decide |
| UI/UX feature | `/spike` (variations), then step 2 with the spike as spec |
| System/backend feature | `/interrogate` → `/spec` |
| Product-framed feature / non-coding operator | `/prd` → plan echo → `/decompose` → `/build-supervised` (see `docs/pm-onramp.md`) |
| Bug | `/diagnose` (skip to it directly) |
| Trivial mechanical change | Just do it — small commit, gates still run |

## 1. Interrogate (Intent loop)

**Entry:** an idea or a request with unresolved branches.
**Skill:** `/interrogate`
**Exit artifact:** a decision list — every open question answered or
explicitly deferred with an owner.

Do not start generation while a question that would change the build is open.
Review rounds are the most expensive place to discover ambiguity; this step is
the cheapest.

## 2. Spec

**Entry:** decisions resolved (or a finished spike).
**Skill:** `/spec`
**Exit artifact:** `docs/specs/YYYY-MM-DD-<name>.md`, under two pages.

For a spike-driven feature, the spike's production note is the core of the
spec. Architectural choices made here get an ADR (`docs/adr/`).

## 3. Decompose

**Entry:** a spec.
**Skill:** `/decompose`
**Exit artifact:** tickets — thin vertical slices, first one a walking
skeleton, dependencies explicit.

**Mandatory:** the shared-resource collision check. List every claim the work
makes on migration slots/numbers, ports, queue names, env vars, route paths,
and enum values. Check each against open branches and the registry in
`CONTEXT.md`. Two branches silently claiming migration `0009` is a merge-day
disaster that costs nothing to prevent here.

## 4. Generate

**Entry:** a ticket.
**Rules:**

- **Small commits with intent**: `feat:` / `fix:` / `test:` / `refactor:`,
  each one reviewable alone. Never one giant drop — granular history is what
  makes the adversary loop and `git bisect` work.
- **`/tdd` for the logic-heavy core**: date/time math, state machines, policy
  functions, money. Injectable clocks. Tests that run with no network and no
  database. Skip TDD for glue and layout — it earns nothing there.
- **Match the house style**: read neighboring code first; consistency beats
  preference.
- Comments explain **why**, and volatile external facts get a `VOLATILE:`
  tripwire (see `docs/conventions.md`).

## 5. Verify live (Reality loop) — same day

**Entry:** the change builds and its unit tests pass. This is a **draft**.
**Skill:** `/verify-live`
**Exit artifact:** proof in the PR body — a screenshot, a log excerpt, or a
transcript of the driven flow.

Launch the real stack, drive the actual user path, watch the logs, and
exercise at least one failure path. OAuth and webhook flows need the public
tunnel (`templates/dev-tunnel.sh`). The bugs this catches — provider API
quirks, build/container config, retry and queue semantics, timezone reality,
races — are invisible to every other step.

**"Done" without this step is not done.** It is generated.

## 6. Adversary review (Adversary loop)

**Entry:** PR opened; the review workflow runs automatically.
**Skill:** `/respond-to-review`
**Exit artifact:** every finding answered — accepted with a fix **and a
regression test**, declined with a reason grounded in the code, or deferred
into a ticket. Plus verification evidence (test counts, live-drive proof).

Rules of engagement:

- Answer in **hours, not days**. Stale findings rot PRs.
- **Audit the reviewer's suggested patches** before applying — reviewers'
  fixes carry their own bugs.
- Never bulk-accept. If you have not declined a finding in weeks, you are in
  relay mode and the reviewer has become your last line of defense.

## 7. Ship and sustain

- Merge through whatever promotion path the project uses; verify on the first
  environment before promoting further.
- New domain terms and invariants discovered during the work go into
  `CONTEXT.md` while they're fresh.
- End long sessions with `/handoff` so the next session (or the next person)
  starts warm.
- Periodically — not reactively — run an architecture pass: consolidate
  duplicated policy, hoist shared constants, deepen module boundaries.

## Cadence summary

| When | Do |
|---|---|
| Per feature | Steps 1–7 |
| Per session end | `/handoff` if work continues |
| Per bug | `/diagnose`, then a regression test, then a tripwire if the cause was a volatile external fact |
| Weekly-ish | Architecture pass; prune stale `CONTEXT.md` entries |
