# Conventions

Small, greppable habits that keep the loops working between sessions. Each
exists because its absence has a specific failure mode.

## `VOLATILE:` tripwires

A comment prefix marking facts that drift **independently of this repo** —
the things an agent will otherwise assert from stale training data:

- provider model names, ids, prices, rate limits
- external API constraints (payload caps, region availability, quirky
  parameter interactions)
- framework behaviors that changed across versions

```ts
// VOLATILE: prices are the tuning knob — verify against the provider's
// current pricing page before trusting the recorded $ (the math is
// unit-tested; the rates are not).
```

Rules: place the tripwire AT the site of the fact, not in a README nobody
reopens. Grep `VOLATILE:` before upgrading a provider or dependency. Every
bug caused by a drifted external fact ends with a new tripwire at the site
(`/diagnose` step 7).

**Failure mode prevented:** an agent confidently "fixing" code to match a
remembered API that no longer exists.

## Framework guard blocks

For frameworks whose current major postdates common knowledge, `CLAUDE.md`
carries a sentinel-delimited block telling agents to read the shipped docs
before writing code (see `templates/CLAUDE.md`). Sentinels
(`BEGIN/END:framework-guard`) let tooling update the block in place.

**Failure mode prevented:** idioms from two majors ago, confidently applied.

## Commit grammar

`feat:` / `fix:` / `test:` / `refactor:` / `docs:` / `chore:` — small
commits, each reviewable alone, bodies carrying the **why**. Tests land with
the behavior they pin, in the same PR.

**Failure mode prevented:** the unbisectable 2,000-line drop; review that
can only say "looks plausible".

## Proof of done

Every PR body ends with how the change was verified: the driven flow, the
screenshot or log excerpt, test counts, typecheck status. Written by whoever
(or whatever) did the verifying.

**Failure mode prevented:** "done" meaning "generated".

## The shared-resource registry

Lives in `CONTEXT.md`. Claims on migration slots, enum values, queue names,
env vars, and ports are recorded in the same PR that makes them, and checked
during `/decompose`.

**Failure mode prevented:** two branches merging cleanly and breaking the
migration chain (or the queue topology) on promotion day.

## Review tempo

Findings are answered point by point within hours — accept (+ regression
test), decline (+ code-grounded reason), or defer (+ ticket). See
`/respond-to-review` for the full protocol.

**Failure mode prevented:** stale PRs; relay mode, where the reviewer
becomes the only judgment in the loop.
