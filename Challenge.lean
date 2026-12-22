module

public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Topology.Bases

/-!
# Weak Complexity Rank One Does Not Imply Real Rank Zero (Jaime–Willett Question 6.5)

Specification of the two C*-algebra predicates and the main counterexample theorem resolving the
weak complexity rank half of Question 6.5 of A. Jaime and R. Willett, *Complexity rank for
C*-algebras*, Münster J. Math. 16 (2023), 51–94 (`arXiv:2205.04704`, Definition 1.3).

All underlying structures (`CStarAlgebra`, `StarSubalgebra`, `FiniteDimensional`, `IsSelfAdjoint`,
`spectrum`, `TopologicalSpace.SeparableSpace`) come directly from Mathlib.
-/

@[expose] public section

namespace WeakComplexityRankRealRank

/-- A unital C*-algebra `A` has *weak complexity rank at most one* (Jaime–Willett, Definition 1.3)
if for every finite subset `X ⊆ A` and every `ε > 0` there exist finite-dimensional unital
C*-subalgebras `C` and `D` of `A` (in Mathlib, a `StarSubalgebra ℂ A` contains `1` and any
finite-dimensional one is norm-closed) and a positive contraction `h ∈ A` (`h = k⋆ k` for some
`k : A` with `‖h‖ ≤ 1`) such that `‖h x - x h‖ < ε`, `dist (h x) C < ε`, and
`dist ((1 - h) x) D < ε` for all `x ∈ X`. -/
def WeakComplexityRankLEOne (A : Type*) [CStarAlgebra A] : Prop :=
  ∀ (X : Finset A) (ε : ℝ), 0 < ε →
    ∃ (C D : StarSubalgebra ℂ A) (h : A),
      FiniteDimensional ℂ C ∧ FiniteDimensional ℂ D ∧ (∃ k : A, h = star k * k) ∧ ‖h‖ ≤ 1 ∧
        ∀ x ∈ X, ‖h * x - x * h‖ < ε ∧ (∃ c ∈ C, ‖h * x - c‖ < ε) ∧
          ∃ d ∈ D, ‖(1 - h) * x - d‖ < ε

/-- A unital C*-algebra `A` has *real rank zero* (Brown–Pedersen, J. Funct. Anal. 99 (1991),
Theorem 2.6) if the self-adjoint elements with finite spectrum are norm-dense in the set of
self-adjoint elements of `A`. -/
def RealRankZero (A : Type*) [CStarAlgebra A] : Prop :=
  ∀ a : A, IsSelfAdjoint a → ∀ ε : ℝ, 0 < ε →
    ∃ b : A, IsSelfAdjoint b ∧ (spectrum ℂ b).Finite ∧ ‖a - b‖ < ε

/-- **Negative resolution of the weak complexity rank half of Jaime–Willett Question 6.5**:
there exists a separable unital C*-algebra of weak complexity rank at most one that does not
have real rank zero. -/
theorem exists_weakComplexityRankLEOne_not_realRankZero :
    ∃ (A : Type) (_ : CStarAlgebra A), TopologicalSpace.SeparableSpace A ∧
      WeakComplexityRankLEOne A ∧ ¬ RealRankZero A := by
  sorry

end WeakComplexityRankRealRank
