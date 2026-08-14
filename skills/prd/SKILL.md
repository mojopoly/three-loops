---
name: prd
description: Build a plain-language PRD with checkable acceptance criteria — the product-manager entry point to the Intent loop. Use when the operator thinks in features and users rather than code, or when a request needs product framing before technical planning.
---

# PRD

The PM-flavored sibling of `/spec`. A PRD stays entirely in the **what and
why** — behavior, users, outcomes — and never touches the how. The agent
proposes the technical plan afterward and explains it back in plain language.
The PRD's power move is acceptance criteria written in a checkable grammar
that requires zero code knowledge but compiles directly into tests and
live-verification steps.

## Input-first

Start from whatever exists — discovery notes, a support thread, a sketch, a
finished `/spike`, or nothing at all. Use what's brought; ask only what's
missing. Arriving empty-handed is fine: the questions below build the PRD
from scratch.

## Interview style

Ask in small batches. For every open decision, present **numbered options
with a recommendation and its reason** — the operator should be choosing,
not authoring:

```
How should a post that misses its scheduled window behave?
  1. Publish anyway, however late (risk: 4am posts nobody wanted)
  2. Fail visibly with a retry button (recommended — lateness is a promise
     broken; the user decides whether it still makes sense)
  3. Silently drop it (risk: invisible loss of work)
```

## Structure

```markdown
# <feature> — PRD
YYYY-MM-DD · status: draft | agreed | building | shipped

## Problem
Who hurts, how, and what changes for them if this ships. One paragraph.

## Users & stories
As a <user>, I want <capability>, so that <outcome>. Keep to the 2–5 that
matter.

## Acceptance criteria
The contract. Plain-language, checkable, one behavior per line:
- WHEN <trigger>, the system SHALL <observable response>.
- WHILE <state>, the system SHALL <observable behavior>.
- IF <failure/edge>, THEN the system SHALL <observable response>.
Every line must be verifiable by USING the product — no criterion should
require reading code to check. Failure and edge criteria (the IF lines) are
mandatory: happy-path-only criteria are half a contract.

## Non-goals
What this explicitly does not do. The scope-creep firewall.

## Launch checklist
How we'll know it worked in production: the metric, the log line, the
support question that should stop arriving.

## Open questions
Each with an owner and a default-if-unanswered.
```

## Rules

- **No implementation details.** If a database, framework, or API name
  appears, move it out — that's the technical plan's job.
- After the PRD is agreed, generate the technical plan (or hand to `/spec`),
  then **echo the plan back in plain language**: what gets built, what it
  reuses, what it costs in complexity — and get a nod before `/decompose`.
- Acceptance criteria become the checkpoint list for `/build-supervised`
  and the drive list for `/verify-live`, and reviewers review against them.
- Save to `docs/specs/YYYY-MM-DD-<name>-prd.md`. New user-facing terms go to
  `CONTEXT.md` immediately.
