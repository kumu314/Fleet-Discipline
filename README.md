# agent-discipline

A pack of agent discipline and verification skills, distilled from months of real multi-agent production use — every rule in here traces back to an incident that actually happened (a false success, a stale claim, a criterion that could never fail, a demo that looked alive).

It is a skill pack, not a framework: each folder is an independent `SKILL.md` you can adopt one at a time, with no runtime, no config, and no dependencies between them.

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

Copy any `skills/<name>/` folder into your agent's skills directory — Claude Code (`~/.claude/skills/`), zcode (`~/.zcode/skills/`), or any environment honoring the `SKILL.md` convention. Each folder is self-contained: 9 of 10 are a single `SKILL.md`; `status-claim-staleness` additionally ships one probe script its body references (`scripts/staleness_probe.sh`, requires `gh` authenticated).

Examples in these skills have been generalized: real machine paths, internal project and tool names, and personal identifiers were removed; measured readings and verdicts were preserved unchanged.

## Design principles

1. **Verification first.** An assertion must be made at a layer below the command's own output: read the state back, compare the hash, count the rows. Trust is a verdict, not a default.
2. **Evidence, not attitude.** Claims carry denominators, provenance, and falsifiability criteria; "it looks right" is never a verdict.
3. **Fail closed.** An unverifiable claim is reported as unverified; a guard you cannot prove fires is treated as a guard that does not exist.

## License & Attribution

MIT — see [LICENSE](LICENSE).

`two-axis-review` and `diagnosing-bugs` are adapted from [mattpocock/skills](https://github.com/mattpocock/skills) (MIT); other sources are noted in [ATTRIBUTION.md](ATTRIBUTION.md).
