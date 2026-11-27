# Contributing

This pack holds itself to its own rules — read [decision-hygiene](skills/decision-hygiene/SKILL.md) and [evidence-discipline](skills/evidence-discipline/SKILL.md) before proposing; they apply to proposals too.

## The one rule

**A skill needs an incident, not an opinion.** A proposal must trace to a failure that actually happened (a false success, a stale claim, a criterion that never fired), with the observable signature written down. Hypothetical risks make poor skills; they make checklists that never fire.

## What a proposal needs

1. **The incident** — what happened, what it cost, how it was caught.
2. **The signature** — what the artifact looks like when the failure mode occurs.
3. **The rules** — mechanical, checkable statements (not attitude).
4. **Evidence it fires** — at least one real interception or red reading from practice.

## Bar for landing

- Passes the pack's red-line sanitization scan (no real machine paths, internal tool names, or personal identifiers).
- Frontmatter valid (`name` matches the folder, `description` present); body self-contained.
- Adapted works carry upstream attribution in [ATTRIBUTION.md](./ATTRIBUTION.md).
- CI not applicable (a content pack), but the README table row and CHANGELOG entry are part of the change.

## Batch status

Batch 2 candidates are listed in the README's roadmap. Open an issue before writing a full skill — the cheapest high-value contribution is a well-documented incident.
