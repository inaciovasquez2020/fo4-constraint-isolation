# FO4 Constraint Isolation

## Scoped Lean verification — 17 December 2026

**LEAN_VERIFIED (9 new theorem declarations, scoped certificate).** Lean verifies a three-variable distance-formula syntax, its exact quantifier rank and recursive semantics. The concrete C8 versus C4 disjoint union C4 pair has the same rooted radius-one path shape and vertex count, yet a rank-four three-variable sentence distinguishes the graphs.

- [Exact audited Lean source](https://github.com/inaciovasquez2020/fo4-constraint-isolation/blob/72015d9afef0298fbd9e2985e1d98ca49b19b5fa/proofs/fo3-distance/FO3Distance.lean) · [GitHub Actions compiler and axiom receipt](https://github.com/inaciovasquez2020/fo4-constraint-isolation/actions/runs/50026658477) · [Merged PR #3](https://github.com/inaciovasquez2020/fo4-constraint-isolation/pull/3).
- Verified proof revision: `72015d9afef0298fbd9e2985e1d98ca49b19b5fa`; merge commit: `bfaa94a211060c80a49a5f15ca3819669ede4d27`. The merged tree matches the audited proof tree.
- 9/9 new declarations audited. Permitted axioms only: `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. Verification ran in GitHub CI, not a fresh Mac replay.
- Audited declarations (namespace `FO4.ConstraintIsolation`): `distanceFormula_rank`, `distanceFormula_semantics`, `connectedSentence_rank`, `connectedSentence_semantics`, `cycle8_rooted_one_paths`, `twoCycle4_rooted_one_paths`, `cycle8_reach_two`, `twoCycle4_cross_not_reached`, `concrete_fo3_distinguishing_sentence`.

**Boundary:** This verifies the concrete radius-one example and general recursive formula semantics, not an all-radii graph-family certificate or connected Cayley-graph rigidity. FO4CycleOverlapRankRigidityDichotomy remains OPEN. Independent novelty and peer review are not established. This scoped result does not promote the repository-wide claim status.

Standalone boundary module for isolating the exact FO^4 constraint surface used in Cayley/local-rigidity arguments.

## Status

FO4_CONSTRAINT_ISOLATION_ONLY

## Purpose

This repository records the formal boundary:

- FO^4 is treated as a fixed finite-variable constraint surface.
- The package isolates admissible FO^4 assumptions.
- The package does not prove unrestricted graph rigidity.
- The package does not prove Chronos-RR, H4.1/FGL, UniversalFiberEntropyGap, P vs NP, or any Clay-problem result.

## Core invariant

Finite-variable soundness requires that every exported constraint remain inside the FO^4 variable budget.

## Boundary

This repository is a proof-hygiene and status-isolation layer only.

<!-- FO4_SOURCE_OF_TRUTH_BEGIN -->
## Source of Truth

This repository is the canonical public FO4 constraint-isolation package.

Canonical status: `FO4_CONSTRAINT_ISOLATION_ONLY`

Canonical artifact: `artifacts/fo4_constraint_isolation.json`

Canonical verifier: `python3 tools/verify_fo4_constraint_isolation.py`

Canonical boundary:

This repository isolates the FO^4 variable-budget constraint surface. It does not prove unrestricted graph rigidity, unrestricted Cayley-graph rigidity, Chronos-RR, H4.1/FGL, UniversalFiberEntropyGap, P vs NP, or any Clay-problem result.
<!-- FO4_SOURCE_OF_TRUTH_END -->

## FO4 Math-AI Terminal Question

Status: `OPEN_PROBLEM_REQUIRED`

Terminal object: `FO4CycleOverlapRankRigidityDichotomy`

Weakest missing object: `FO4CycleOverlapRankRigidity_or_CounterexampleFamily`

Canonical artifact: `artifacts/fo4_math_ai_terminal_question_2026_05_12.json`

Canonical verifier: `python3 tools/verify_fo4_math_ai_terminal_question.py`

Boundary: this records the full terminal question needed to move beyond FO4 constraint isolation. It does not prove unrestricted graph rigidity, unrestricted Cayley-graph rigidity, Chronos-RR, H4.1/FGL, UniversalFiberEntropyGap, P vs NP, or any Clay-problem result.
