# ADR-0001: Record architecture decisions

Date: {{YYYY-MM-DD}} · Status: accepted

## Context

Agent-assisted development makes decisions cheap to make and expensive to
lose: a choice made in one session is invisible to the next, which will
happily re-litigate it or quietly reverse it. Decisions need a home that
every session reads.

## Decision

Architecturally significant decisions — a new dependency, a new pattern, a
boundary, a rejected alternative — are recorded as short ADRs in this
directory, numbered sequentially, one decision per file:

```markdown
# ADR-NNNN: <decision as a verb phrase>
Date · Status: proposed | accepted | superseded by ADR-MMMM

## Context     — the forces: what made this a decision at all
## Decision    — what we chose, in one or two sentences
## Consequences — what gets easier, what gets harder, what we gave up
```

Keep each under a page. The **rejected alternative and why** is the highest-
value sentence — it is the one that stops the re-litigation.

## Consequences

- `/spec` sessions produce an ADR whenever they make an architectural choice.
- Reviewers can cite ADRs as grounds ("declined: contradicts ADR-0007").
- Superseding is explicit — old ADRs are never edited to pretend history
  went differently.
