# Fixed-radius neighborhoods do not imply unrestricted FO^4 equivalence

Research note — 2026-12-17. Status: **PAPER_PROVED for the specified finite simple graphs**. Formalization and independent novelty review: NOT_RUN / OPEN. Canonical status remains FO4_CONSTRAINT_ISOLATION_ONLY; terminal FO4CycleOverlapRankRigidityDichotomy remains OPEN_PROBLEM_REQUIRED.

Fix a nonnegative integer radius r and m>=3 with m>2r+1. Let G=C_(2m) and H=C_m disjoint union C_m. These simple undirected graphs each have 2m vertices. The induced rooted radius-r neighborhood at every vertex is the path of length 2r rooted at its midpoint (a singleton when r=0). The bound on m ensures no wrap-around edge. Hence their multisets of rooted neighborhoods agree, including multiplicities. G is connected and H disconnected.

In the equality-and-adjacency first-order language define D_0(x,y) = (x=y or E(x,y)) and recursively

    D_(k+1)(x,y) := exists z (D_k(x,z) and D_k(z,y)).

This notation uses at most three variable symbols x,y,z: in each subformula recursively rename the third bound variable to the symbol not used by its two displayed free variables. Its scope is local, so it does not capture a free endpoint of that subformula. By induction D_k holds exactly when graph distance is at most 2^k: a witness z concatenates two bounded paths; conversely a path of length at most 2^(k+1) can be split into two paths of length at most 2^k. Equality handles paths shorter than the bound.

Choose k with 2^k>=m. The FO^3 sentence

    forall x forall y D_k(x,y)

holds in G (diameter m) but fails in H (choose vertices in distinct components). Its quantifier rank is at most k+2. Consequently equality of fixed-radius rooted-neighborhood multisets does not imply unrestricted FO^3 equivalence, and therefore does not imply unrestricted FO^4 equivalence. The sentence depends on m and k; this is not a single FO sentence defining connectivity on all finite graphs.

## Scope

This is an explicit elementary separation of observation strength. A bounded variable budget is not a bounded quantifier-depth budget or a fixed-radius observation model. It is not a separation against every fixed quantifier rank, nor against all possible additional constraints. In particular the disconnected member of the pair is not a connected Cayley graph under the generating-set convention. The example does not settle the connected Cayley/local-rigidity terminal question or construct a family meeting its additional overlap/rank hypotheses.

The canonical FO4 terminal object and verifier are unchanged. No unrestricted graph rigidity, unrestricted Cayley-graph rigidity, Chronos-RR, P vs NP or Clay-problem result is asserted.

Base revision inspected: `b1a3129b24fd17f5c821552a8feb233968a51cda` (remote main at preparation; no local checkout inspected).
