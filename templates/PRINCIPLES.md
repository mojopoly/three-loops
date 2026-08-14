# PRINCIPLES.md — the project's standing rules

<!-- Template. This is the one governance file a non-coding operator authors
     and owns entirely. Written once, in plain language; every agent session
     reads it, and the PR reviewer enforces it ("violates Principles §3" is
     a valid finding). Keep it to a page. -->

## Product principles

The qualities every change must preserve, stated so a reviewer can cite them:

- {{e.g. Never publish on a user's behalf at a time they didn't choose —
  when in doubt, fail visibly and offer retry.}}
- {{e.g. Plain words in the UI: no jargon the target user wouldn't say.}}
- {{e.g. Every failure state names what happened AND what to do next.}}

## Quality bar

- {{e.g. The core flow (sign up → connect → publish) must never regress;
  it is driven live before every release.}}
- {{e.g. New logic that handles time, money, or permissions ships with
  tests. No exceptions.}}

## Ask-first list

Actions the agent must stop and ask a human about, every time, regardless
of confidence:

- schema migrations and anything destructive to data
- sending anything to real users (email, push, posts)
- spending money or changing billing
- security- or privacy-relevant changes
- {{project-specific additions}}

## Decide-freely list

Where the agent should NOT interrupt: naming, layout details within the
design system, refactors that change no behavior, test structure,
{{additions}}. Silence here is a feature — the checkpoint protocol
(`/build-supervised`) covers the reporting.

## Risk posture

{{One paragraph: what kind of project this is. "Prototype — optimize for
learning speed, breakage is cheap" vs "Production with real users — slow is
fine, wrong is expensive." Agents calibrate ceremony to this.}}
