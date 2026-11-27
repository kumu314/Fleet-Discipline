# Changelog

All notable changes to this project are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versioning:
[SemVer](https://semver.org/).

## [0.1.0] — 2026-11-28

First public release. Batch 1: the ten highest-value skills from the
maintainer's local fleet skill library (282 skills scanned, 22 candidates
read in full, Top 10 selected by discipline-pack value).

### Added

- 10 skills (see the table in the README): silent-failure-triage,
  decision-hygiene, verify-before-trust, criterion-self-evidence-check,
  two-axis-review, status-claim-staleness, cite-verification-before-delivery,
  evidence-discipline, demo-honesty-audit, diagnosing-bugs.
- `status-claim-staleness/scripts/staleness_probe.sh` — the one probe script a
  skill body references; ships with its skill.
- Sanitization pass over all content: real machine paths, internal project
  and tool names, and personal identifiers generalized; measured readings and
  verdicts preserved unchanged. Independent verification: red-line scan 0
  hits, frontmatter lint 10/10, in-pack link check clean.
- Brand assets: `docs/assets/logo.svg` + rendered `logo-512.png` /
  `social-preview.png` (`docs/render-logo.py`, reproducible).
- ATTRIBUTION.md — mattpocock/skills (MIT) upstream credit for
  `two-axis-review` and `diagnosing-bugs`; public-domain source credit for
  `evidence-discipline`.

### Known gaps (declared, not hidden)

- `decision-hygiene` ships without its mechanical linter (`advice_lint.py`) —
  it has a known false-positive on N/N-shaped enumerations; it joins batch 2
  after the fix. The skill text honestly states the pack does not include it.
- Skills are written in Chinese; batch 2 may add English translations.
