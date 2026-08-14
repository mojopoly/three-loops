# Operating this playbook without reading code

The playbook assumes agents write ~all the code either way. What changes for
a product-manager operator is **which verification instruments you hold**.
You give up diff-reading; you keep three instruments that are, together,
stronger than most diff reviews:

1. **Acceptance criteria** — a contract you author in plain language
   (`/prd`), checkable by using the product.
2. **Live driving** — you operate the actual product against those criteria
   (`/verify-live` is a skill for agents, but the discipline is yours too:
   click the flows, break things on purpose).
3. **The adversary** — an independent reviewer challenges every PR from a
   fresh context, and you arbitrate in behavior terms.

## Your loop, end to end

| Step | Skill | What you do |
|---|---|---|
| Frame | `/prd` | Answer numbered questions; approve the criteria list |
| Sanity-check design | `/spike` | Click the variations; pick one |
| Approve the plan | — | The agent echoes its technical plan in plain language; you nod or push back |
| Split | `/decompose` | Confirm the ticket list reads like your criteria |
| Build | `/build-supervised` | One task at a time; approve on demonstrated behavior |
| Verify | `/verify-live` | Drive every WHEN/IF line yourself, including the failure ones |
| Review | `/respond-to-review` | See below |
| Sustain | `PRINCIPLES.md`, `CONTEXT.md` | Keep the rules and the vocabulary current |

## Reviews when you can't audit the patch

The reviewer will post findings that reference code you won't read. Convert
each into a **behavior question** and require a demonstrated answer:

- Finding: "the claim isn't guarded against a concurrent cancel" →
  Your question: "If I cancel at the exact moment it fires, what do I see?
  Show me both orderings running."
- Accept = the agent fixes it AND demonstrates the failure case now behaving
  per the criteria (plus adds the regression test — hold that line).
- Decline only on **product grounds** ("that edge is explicitly a non-goal —
  see PRD §Non-goals"), never on "seems unlikely".
- Defer = a ticket, filed in the same breath.

Tempo still matters: answer rounds in hours. And keep the self-check — if
you never decline anything, the reviewer has replaced your judgment rather
than informing it.

## Sizing the ceremony

Small change (copy tweak, a toggle)? Skip straight to build — gates and the
reviewer still run. The full loop is for work with states, time, money, or
integrations. When unsure, ask the agent "what could this break?" and size
from the answer.

Planning can happen anywhere — a chat app on your phone is a fine place to
run `/prd`-style questioning and paste the result into the repo later. The
build steps need the agent connected to the repository.

## Ten terms you'll meet

| Term | Meaning |
|---|---|
| PR | A proposed batch of changes, reviewable and revertable as a unit |
| CI | Robots that check every PR (format, types, tests) before humans look |
| Gate | A CI check that blocks merging when it fails |
| Migration | A change to the database's shape; ordered, hard to undo — always ask-first |
| Env / promotion | dev → staging → production; changes prove themselves on each before advancing |
| Regression test | A test pinning a fixed bug so it can't quietly return |
| Race | Two things happening at once in an order nobody chose; where the worst bugs live |
| Idempotent | Safe to run twice; the property that makes retries harmless |
| Rollback | Returning production to the previous version when a release goes wrong |
| Tripwire | A `VOLATILE:` comment marking an external fact agents must re-verify |

## What you own that no agent does

The problem, the users, the criteria, the principles file, the ask-first
list, and the final "this is what I meant." Everything else in this playbook
exists to make those five things enforceable.
