<div align="center">
  <img src="docs/assets/logo.svg" width="140" alt="Fleet-Discipline logo">

  <h1>Fleet-Discipline</h1>

  <p><strong>Agent discipline &amp; verification skills, distilled from real multi-agent production.</strong><br>
  <em>Every rule in here traces to an incident that actually happened.</em></p>

  <p>
    <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="license"></a>
    <img src="https://img.shields.io/badge/skills-10-8ab4f8.svg" alt="10 skills">
    <img src="https://img.shields.io/badge/dependencies-zero-success.svg" alt="zero dependencies">
    <img src="https://img.shields.io/badge/format-SKILL.md-lightgrey.svg" alt="SKILL.md convention">
  </p>

  <p>
    <a href="#whats-inside">What's inside</a> ·
    <a href="#usage">Usage</a> ·
    <a href="#design-principles">Principles</a> ·
    <a href="#the-family">Family</a> ·
    <a href="./README.zh-CN.md">中文说明</a>
  </p>
</div>

## Why

One agent → you review everything it does, and review works. **A fleet of agents in parallel → review becomes the bottleneck**, and the same failure modes keep coming back:

- the agent **says** done — exit 0, nothing happened
- conclusions issued without their snapshot ("it's on main" — as of when?)
- criteria that can never go red (a gate that proves itself)
- the demo that looked alive
- percentages without denominators

Each skill in this pack is the **field-tested counter to one of these** — written after the incident, kept only because it fired in practice. Measured readings and verdicts are preserved verbatim; nothing here is aspirational.

## What's inside

| Skill | What it buys you |
|---|---|
| [silent-failure-triage](skills/silent-failure-triage/SKILL.md) | Handbook for false success (exit 0 but nothing happened): pipes lying about `$?`, empty output with four causes, checks that never fired. Read it before declaring done, merging, or cleaning up. |
| [decision-hygiene](skills/decision-hygiene/SKILL.md) | Output discipline for options, recommendations, and status claims: assumptions first, falsifiable assertions, rollback before irreversible actions, 14 mechanical hard rules. |
| [verify-before-trust](skills/verify-before-trust/SKILL.md) | Read the source of authority before acting; unresolved upstream markers (TODO/❌) freeze everything downstream. |
| [criterion-self-evidence-check](skills/criterion-self-evidence-check/SKILL.md) | Catch criteria that prove themselves (a gate that can never go red); two probes and three fixes, plus a technique to make a read-only audit actually fire. |
| [two-axis-review](skills/two-axis-review/SKILL.md) | Review a diff on two deliberately separate axes — Standards vs Spec — with fresh-context subagents; findings must carry citations. (Adapted from [mattpocock/skills](https://github.com/mattpocock/skills), MIT.) |
| [status-claim-staleness](skills/status-claim-staleness/SKILL.md) | Every state-dependent claim ("X exists on main", "PR #N is still DRAFT") must carry a snapshot id and be re-verified before delivery; includes a staleness probe script. |
| [cite-verification-before-delivery](skills/cite-verification-before-delivery/SKILL.md) | Pre-delivery citation audit: print every quoted line, prove absence claims both ways, rewrite bare line numbers into stable anchors. |
| [evidence-discipline](skills/evidence-discipline/SKILL.md) | Writing credibility: push every abstract judgment back to observable evidence (action, number, scene) and let readers conclude for themselves. |
| [demo-honesty-audit](skills/demo-honesty-audit/SKILL.md) | Before a demo or a rendered promo, verify every "looks like it runs" feature actually runs; sample data must never masquerade as live. |
| [diagnosing-bugs](skills/diagnosing-bugs/SKILL.md) | Feedback-loop-first debugging: build a fast, repeatable signal that goes red on *this* bug before any hypothesis. (Adapted from [mattpocock/skills](https://github.com/mattpocock/skills), MIT.) |

## Usage

Copy any `skills/<name>/` folder into your agent's skills directory:

| Host | Path |
|---|---|
| Claude Code | `~/.claude/skills/` |
| Any host honoring the `SKILL.md` convention | its skills directory |

Notes:

- Each folder is self-contained: 9 of 10 are a single `SKILL.md`; `status-claim-staleness` additionally ships one probe script its body references (`scripts/staleness_probe.sh`, requires `gh` authenticated).
- **Generalization disclosure** — real machine paths, internal project and tool names, and personal identifiers were removed before publishing; measured readings and verdicts were preserved unchanged. No skill depends on any local infrastructure.
- The skills are written in Chinese (the language they were battle-tested in); skill names and structure follow the English conventions above.

## Design principles

1. **Verification first.** An assertion must be made at a layer below the command's own output: read the state back, compare the hash, count the rows. Trust is a verdict, not a default.
2. **Evidence, not attitude.** Claims carry denominators, provenance, and falsifiability criteria; "it looks right" is never a verdict.
3. **Fail closed.** An unverifiable claim is reported as unverified; a guard you cannot prove fires is treated as a guard that does not exist.

## The pack audits itself

This pack holds itself to its own standard: a skill gets in only with a real incident behind it (not a hypothetical), proposals pass the pack's own decision-hygiene hard rules, and everything clears a sanitization scan before landing. See [CONTRIBUTING.md](./CONTRIBUTING.md).

## The family

| Repo | Layer |
|---|---|
| **[ProofDeck](https://github.com/kumu314/proofdeck)** | Runtime acceptance gates — every task must *prove* done, fail-closed, with a hash-chain evidence trail |
| **[Agent-Evals](https://github.com/kumu314/Agent-Evals)** | Offline regression evidence — capabilities scored deterministically, zero API |
| **Fleet-Discipline** (this pack) | The discipline the agents themselves carry |
| **[deid-publish-kit](https://github.com/kumu314/deid-publish-kit)** | The publishing gate — what lets real incident prose leave the building |

All four come from the same personal multi-agent fleet and tell one verification story from four layers: the gate at runtime, the regression suite offline, the skills in the agent's own head, and the redaction gate at the exit.

## Status & roadmap

`v0.1.0` — batch 1: the 10 skills above, in daily production use for months. Open directions for batch 2:

- `advice_lint` — the mechanical linter behind decision-hygiene's 14 hard rules; ships once a known false-positive (N/N-shaped enumerations) is fixed
- batch-2 skills: agent-exec-discipline, done-ledger, stale-output-layers, grilling, writing-for-agents, python-silent-data-errors, acceptance-probe-fixture-integrity

## Contributing & License

[CONTRIBUTING.md](./CONTRIBUTING.md) — one rule above all: **a skill needs an incident, not an opinion.** MIT — see [LICENSE](./LICENSE); adapted works are credited in [ATTRIBUTION.md](./ATTRIBUTION.md).
