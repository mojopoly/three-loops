# Three Loops

**The AI coding playbook for product managers and the engineers who ship with them.**

You have an agent and a repo. You don't have to read every line the agent
writes. This playbook is how you ship production software anyway: not demos,
not prototypes that die on contact with users. Shipped features.

Built and run by [Cyrus Eslamian](https://www.linkedin.com/in/cyruseslamian/),
AI product engineer, on three production codebases: a FastAPI and MCP service
behind an eval gate, a Next.js and Supabase monorepo past 1,000 pull requests,
and a Python county data pipeline.

## The thesis

The agent writes essentially all of the code. That part is now close to
free — and close to worthless on its own, because a generated feature that
compiles and passes its own tests can still do the wrong thing at the wrong
time for the wrong user.

What decides quality is not the code. It is the **three feedback loops you
keep alive around it** — and every one of them runs on instruments a product
manager already holds:

1. **A contract going in.** You author the requirements in plain language,
   with acceptance criteria checkable by *using the product* — never by
   reading code.
2. **The product in your hands, same day.** You drive every behavior you
   specified, including the failure cases, the day it's built.
3. **An adversary on the way out.** An independent AI reviewer challenges
   every change in CI, and you arbitrate its findings in behavior terms.

Drop a loop and you get a recognizable failure:

| Missing loop | What ships |
|---|---|
| No contract | The wrong feature, beautifully built |
| Never driven | Integration bugs, found by your users |
| No adversary | The agent grading its own homework |

## Your workflow

```
/prd                write the contract: problem, stories, WHEN/SHALL criteria
/spike              click 2–4 throwaway variations before committing to a design
   ↓                agent proposes its technical plan — echoed in plain language
/decompose          the plan becomes small tickets you can read like criteria
/build-supervised   one task at a time; you approve on DEMONSTRATED behavior
/verify-live        drive every criterion yourself, failure paths included
/respond-to-review  the CI reviewer posts findings; you arbitrate, in hours
```

The operating manual is **[docs/pm-onramp.md](docs/pm-onramp.md)** — including
how to handle review findings you can't audit (convert them to behavior
questions and demand a demonstration), when to skip ceremony, and the ten
technical terms you'll actually meet.

## The file you own

**[`PRINCIPLES.md`](templates/PRINCIPLES.md)** is the governance file a
non-coding owner authors entirely: your product principles (citable by the
reviewer), your quality bar, and the **ask-first list** — the actions no
agent may take without you (migrations, anything sent to real users, money).
Agents read it every session. It is what makes your judgment enforceable
instead of advisory.

## What's in the repo

```
skills/          12 agent skills (Claude Code plugin format)
templates/       PRINCIPLES.md, CLAUDE.md, CONTEXT.md, ADRs, CI gates,
                 the agent-review workflow, git hooks, dev tunnel script
docs/            pm-onramp.md, conventions.md
PLAYBOOK.md      the full per-feature manual
```

| Loop | Skill | What it does |
|---|---|---|
| Contract | `/prd` | Plain-language PRD with checkable WHEN/SHALL acceptance criteria |
| Contract | `/spike` | Throwaway prototype that becomes the spec |
| Contract | `/interrogate` | Numbered-option interview until every open branch is resolved |
| Contract | `/decompose` | Tickets + a shared-resource collision check |
| Reality | `/build-supervised` | One task at a time, approved on demonstrated behavior |
| Reality | `/verify-live` | Launch the real product and drive the change end to end |
| Reality | `/tdd` | Test-first for the logic that fails silently (time, money, states) |
| Reality | `/diagnose` | Disciplined debugging when something breaks |
| Adversary | `/respond-to-review` | Every finding answered: accept, decline, or defer — with proof |
| Continuity | `/handoff` | Hand a session to the next one without losing judgment |
| Setup | `/setup-playbook` | Bootstrap any repo with the gates and templates |
| (spec track) | `/spec` | The engineer-flavored contract, for when you want the how |

## Install

```
/plugin marketplace add mojopoly/three-loops
/plugin install three-loops@three-loops
```

Or copy `skills/` into your project's `.claude/skills/` and edit freely.

Then, the day your project stops being throwaway — the trigger is the
sentence *"I'd be annoyed if this broke"* — run `/setup-playbook`. It
installs the CI gates, the adversarial review workflow (add your
`ANTHROPIC_API_KEY` as a repo secret to arm it), and sits with you to fill
in `PRINCIPLES.md`. One day of setup; it pays back on the first PR.

Before that day: just `/prd` and `/spike`. Ceremony on a throwaway is waste.

## Anti-patterns this playbook exists to prevent

- **Relay mode** — approving every reviewer suggestion without judgment. If
  you never decline a finding on product grounds, the reviewer has replaced
  your judgment rather than informed it.
- **Batched checkpoints** — "done with tasks 1–6!" Each unreviewed task
  compounds drift into the next. One task, one demonstration, one go.
- **Generated tests as proof** — the agent's tests passing proves the code
  matches the agent's understanding, which is exactly what's in question.
  Only your driving and the adversary test the understanding itself.
- **"Done" meaning "generated"** — code that has never executed is a draft,
  whatever the demo video implies.
- **Uncoordinated claims** — two workstreams silently claiming the same
  migration slot or config name merge cleanly and break later. The registry
  in `CONTEXT.md` and `/decompose`'s collision check exist for this.

## If you do read code

Everything here works at full engineering depth — `/spec` instead of `/prd`,
diff-level review instead of behavior arbitration, the same gates and loops.
[PLAYBOOK.md](PLAYBOOK.md) is the complete manual for both tracks. PMs and
engineers can run the same playbook on the same repo; only the instruments
differ.

## Philosophy in one line

Let the agent write everything — and keep three loops you own: a contract
going in, the product in your hands underneath, and an adversary you
arbitrate on the way out.

## License

MIT — fork it, strip it, rebuild it.
