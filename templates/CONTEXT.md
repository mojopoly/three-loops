# CONTEXT.md — shared language and standing facts

<!-- Template. This file is read by every agent session and every new
     collaborator. Keep entries short; prune ruthlessly. If a term or fact
     changes, change it HERE in the same PR. -->

## Glossary

One row per domain term. The "Not" column kills synonyms before they breed —
an agent that calls the same thing by three names writes three subsystems.

| Term | Meaning | Not |
|---|---|---|
| {{e.g. Drop}} | {{the daily generated batch of ideas a user receives}} | {{"feed", "digest"}} |
| {{e.g. Claim}} | {{a worker taking ownership of a row via status+attempt CAS}} | {{"lock", "grab"}} |

## Invariants

Statements that must stay true, each with the reason. Violating one is a bug
even if nothing visibly breaks today.

- {{e.g. Every status write is guarded on (id, status, attempt) — unguarded
  writes lose races with cancel.}}
- {{e.g. Enum values are appended, never reordered — the database can only
  add values to a live enum.}}

## Shared-resource registry

Claims that merge cleanly and still collide. Check before claiming; record
in the same PR that claims.

| Resource | Claimed | By (branch/PR) | Notes |
|---|---|---|---|
| Migration slot | {{0001–0008}} | merged | |
| Queue names | {{...}} | | |
| Ports (dev) | {{3000 web, ...}} | | |
| Env vars | {{...}} | | |
| Enum values | {{...}} | | |

## Pointers

- Standing rules: `PRINCIPLES.md` (product principles, quality bar, ask-first list)
- Specs & PRDs: `docs/specs/` · ADRs: `docs/adr/` · Handoffs: `docs/handoffs/`
- {{Issue tracker link and ticket prefix}}
- {{Dashboards, error tracker, log search}}
