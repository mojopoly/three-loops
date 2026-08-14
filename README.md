# Three Loops

A forkable playbook for AI-powered development.

## The thesis

In agent-driven development, the agent types nearly all of the code. That part
is close to free — and close to worthless on its own. A generated feature that
compiles and passes its own tests can still schedule things at the wrong time,
race against its own workers, or quietly break the one flow that matters.

What decides quality is not the generation. It is the **three feedback loops
you keep alive around it**:

1. **Intent in** — the input to generation is a precise, interrogated spec (or
   a working spike), not a vibe. Ambiguity in produces plausible-but-wrong out.
2. **Reality under** — the code runs against real infrastructure the same day
   it is written. A whole class of bugs (provider API quirks, container
   config, retry semantics, timezone math, races) only exists at runtime and
   can never be found by reading the diff.
3. **Adversary out** — an independent reviewer (an agent in a fresh context,
   wired into CI) challenges every change, and you **argue back** point by
   point instead of bulk-accepting.

Remove any one loop and you get a recognizable failure mode:

| Missing loop | What ships |
|---|---|
| Intent | The wrong feature, beautifully built |
| Reality | Integration bugs found by users |
| Adversary | The generating context grading its own homework |

## What's in this repo

```
skills/         Agent skills implementing each loop (Claude Code format)
templates/      Drop-in files: CI gates, agent review workflow, CLAUDE.md,
                CONTEXT.md, ADRs, git hooks, dev tunnel script
docs/           Conventions that make the loops stick
PLAYBOOK.md     The per-feature operating manual
```

### The skills, mapped to the loops

| Loop | Skill | What it does |
|---|---|---|
| Intent | `/interrogate` | Interview until every open branch of a plan is resolved |
| Intent | `/prd` | Plain-language PRD with checkable WHEN/SHALL acceptance criteria |
| Intent | `/spike` | Throwaway prototype that becomes the spec |
| Intent | `/spec` | Synthesize decisions into a written spec |
| Intent | `/decompose` | Spec → shippable tickets, with a shared-resource collision check |
| Reality | `/tdd` | Red-green-refactor for logic-heavy cores |
| Reality | `/build-supervised` | One task at a time, approved on demonstrated behavior |
| Reality | `/verify-live` | Launch the real app and drive the change end to end |
| Reality | `/diagnose` | Disciplined debugging loop when something breaks |
| Adversary | `/respond-to-review` | Process review findings with judgment, point by point |
| Continuity | `/handoff` | Compact a session for the next one |
| Setup | `/setup-playbook` | Bootstrap a repo with the templates and gates |

## How to use it

### Install as a plugin

```
/plugin marketplace add <your-fork-owner>/three-loops
/plugin install three-loops@three-loops
```

Or copy `skills/` into your project's `.claude/skills/` and edit freely.

### Stage 0 — throwaway / exploration

Use only `/interrogate` and `/spike`. No CI, no review bot, no ceremony —
machinery on a throwaway is waste. A spike's deliverable is the **production
note** at the top of its main file: what the real build needs (schema fields,
statuses, jobs). The spike *is* the spec.

### Stage 1 — the day it becomes real

The trigger is one sentence: **"I'd be annoyed if this broke."** Usually the
first real user or the first collaborator. That day, run `/setup-playbook`:

- CI gates: format, lint, typecheck, dependency-free unit tests
- The agent review workflow (`templates/github/workflows/agent-review.yml`)
- `CLAUDE.md` (agent operating rules) and `CONTEXT.md` (domain language,
  invariants, shared-resource registry)
- ADR directory, git hooks

One day of setup. It pays back on the first PR.

### Stage 2 — every feature after

Follow [PLAYBOOK.md](PLAYBOOK.md). The short version:

```
interrogate/spike → spec → decompose → generate (small commits, tdd where it
counts) → verify-live SAME DAY → let the reviewer challenge it → respond
point by point → ship
```

## Operating without reading code

The playbook has a first-class track for product managers and other
non-coding operators — same three loops, different instruments. You author
the contract in plain language (`/prd`), the build proceeds one demonstrated
behavior at a time (`/build-supervised`), your standing rules live in a file
you own (`templates/PRINCIPLES.md`), and review findings get arbitrated in
behavior terms. Start at [docs/pm-onramp.md](docs/pm-onramp.md).

## Anti-patterns this playbook exists to prevent

- **Relay mode** — accepting every reviewer suggestion without judgment. If
  you never decline a finding with a reason, the reviewer is your last line
  of defense, and it will eventually miss.
- **Big-bang commits** — one 2,000-line drop. Unreviewable, unbisectable.
- **Generated tests as proof** — the agent's tests passing proves the code
  matches the agent's understanding, which is exactly what's in question.
  Only live verification and adversarial review test the understanding itself.
- **Slow review loops** — findings answered in days rot into stale PRs.
  Target hours.
- **Uncoordinated shared-resource claims** — two branches claiming the same
  migration slot, port, queue name, or enum value. `/decompose` checks this
  explicitly; the registry in `CONTEXT.md` makes claims visible.

## Philosophy in one line

Let the agent write everything — and keep three human-owned loops alive:
a precise spec going in, a real runtime underneath, and an adversarial
review you argue with coming out.

## License

MIT — fork it, strip it, rebuild it.
