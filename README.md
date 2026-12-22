# Weak Complexity Rank One Does Not Imply Real Rank Zero

Standalone Lean 4 (`v4.35.0`, Mathlib `v4.35.0`) formalization under the MIT license proving that
there exists a separable unital $C^*$-algebra of weak complexity rank at most one that does not
have real rank zero.

## Mathematical Problem and Result

Question 6.5 of A. Jaime and R. Willett, *Complexity rank for $C^*$-algebras*, Münster J. Math. 16
(2023), 51–94 (`doi:10.17879/51009606099`, `arXiv:2205.04704`), asks whether (weak) complexity
rank at most one implies real rank zero in general. For complexity rank (which imposes
compatibility on intersections), Q. An and Z. Liu (*Complexity rank one implies real rank zero*,
`arXiv:2608.12089`, Theorem 4.1) proved that the answer is yes and noted in Remark 4.2 that
whether weak complexity rank at most one implies real rank zero remained open.

This repository formalizes a negative resolution of the weak complexity rank half of Question 6.5:
there exists a separable unital $C^*$-algebra $A$ of weak complexity rank at most one that does
not have real rank zero.

## Formal Specification (`Challenge.lean`)

[Challenge.lean](Challenge.lean) declares two audited predicates on Mathlib's `CStarAlgebra`
interface and one headline theorem, all verified against [Solution.lean](Solution.lean) via
[comparator.json](comparator.json):

| Declaration | Role | Mathematical meaning |
| :--- | :--- | :--- |
| `WeakComplexityRankRealRank.WeakComplexityRankLEOne` | Audited definition | Weak complexity rank at most one (Jaime–Willett, Definition 1.3): for every finite $X \subseteq A$ and $\varepsilon > 0$, there exist finite-dimensional unital $*$-subalgebras $C, D \subseteq A$ and a positive contraction $h = k^* k \in A$ ($\|h\| \le 1$) with $\|[h, x]\| < \varepsilon$, $\operatorname{dist}(hx, C) < \varepsilon$, and $\operatorname{dist}((1 - h)x, D) < \varepsilon$ for all $x \in X$. |
| `WeakComplexityRankRealRank.RealRankZero` | Audited definition | Real rank zero (Brown–Pedersen, J. Funct. Anal. 99 (1991), Theorem 2.6): norm density of self-adjoint elements with finite spectrum in $A_{\mathrm{sa}}$. |
| `WeakComplexityRankRealRank.exists_weakComplexityRankLEOne_not_realRankZero` | Audited theorem | Existence of a separable unital $C^*$-algebra $A$ (`A : Type`, `[CStarAlgebra A]`) that has weak complexity rank at most one and does not have real rank zero. |

## Scope Boundaries

- The formalized result establishes existence of a separable unital counterexample satisfying
  `WeakComplexityRankLEOne A` and `¬ RealRankZero A`.
- Literature corollaries obtained by combining this theorem with external results—such as
  non-simplicity (via Jaime–Willett's theorem for simple separable unital $C^*$-algebras) or
  failure of complexity rank one (via An–Liu's theorem)—are not formalized in this repository.
- This non-simple counterexample does not decide any case of the Universal Coefficient Theorem
  (UCT) problem.

## Repository Layout

- [Challenge.lean](Challenge.lean) — Audited definitions and theorem specification (`sorry` only in
  the specification statement).
- [Solution.lean](Solution.lean) — Exact bridge connecting `Challenge.lean` to the internal proof.
- `WeakComplexityRankRealRankImpl/WeakComplexityRankRealRank/` — Complete 6-module proof closure:
  - `Basic.lean` — `WeakComplexityRankLEOne` and `RealRankZero`.
  - `Interval.lean` — Matrix-valued interval algebras $A(W, P)$ and connecting homomorphisms.
  - `Sign.lean` — Determinant-sign obstruction ruling out approximation by invertible self-adjoint paths.
  - `Decomposition.lean` — Approximate two-subalgebra decomposition of connecting maps.
  - `Limit.lean` — Separable $C^*$-algebra limit of eventually coherent tower sequences and weak complexity rank criterion.
  - `Main.lean` — Construction of the specific tower starting from $C([0,1])$ and proof of `exists_weakComplexityRankLEOne_not_realRankZero`.
- [comparator.json](comparator.json) — Palomar Comparator specification (`permitted_axioms`: `propext`, `Quot.sound`, `Classical.choice`).
- [formalization.yaml](formalization.yaml) — Formalization metadata and provenance disclosure.

## Provenance and Verification

- Adapted from the pinned upstream Lean 4.35.0 development `TruthMines/WeakComplexityRankRealRank`
  in `tomato414941/truth-mines` at commit `a0f9e0e9c5454ee335e767c49983b07eea4f9ac0`.
- Machine-checked in Lean 4 (`v4.35.0`, Mathlib `v4.35.0`) using only the three standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` outside `Challenge.lean`
  and zero `native_decide`.
- Full mechanical verification is run via GitHub Actions using Palomar's pinned reusable workflow
  [palomar-preflight.yml](.github/workflows/palomar-preflight.yml).
