module

public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Topology.Bases
import WeakComplexityRankRealRankImpl.WeakComplexityRankRealRank.Main

/-!
# Solution: Weak Complexity Rank One Does Not Imply Real Rank Zero

Bridges the internal proof in `WeakComplexityRankRealRankImpl.WeakComplexityRankRealRank.Main` to
the exact specification declared in `Challenge.lean`.
-/

@[expose] public section

namespace WeakComplexityRankRealRank

/-- A unital C*-algebra `A` has *weak complexity rank at most one* (Jaime–Willett, Definition 1.3). -/
def WeakComplexityRankLEOne (A : Type*) [CStarAlgebra A] : Prop :=
  ∀ (X : Finset A) (ε : ℝ), 0 < ε →
    ∃ (C D : StarSubalgebra ℂ A) (h : A),
      FiniteDimensional ℂ C ∧ FiniteDimensional ℂ D ∧ (∃ k : A, h = star k * k) ∧ ‖h‖ ≤ 1 ∧
        ∀ x ∈ X, ‖h * x - x * h‖ < ε ∧ (∃ c ∈ C, ‖h * x - c‖ < ε) ∧
          ∃ d ∈ D, ‖(1 - h) * x - d‖ < ε

/-- A unital C*-algebra `A` has *real rank zero* (Brown–Pedersen, Theorem 2.6). -/
def RealRankZero (A : Type*) [CStarAlgebra A] : Prop :=
  ∀ a : A, IsSelfAdjoint a → ∀ ε : ℝ, 0 < ε →
    ∃ b : A, IsSelfAdjoint b ∧ (spectrum ℂ b).Finite ∧ ‖a - b‖ < ε

/-- **Negative resolution of the weak complexity rank half of Jaime–Willett Question 6.5**:
there exists a separable unital C*-algebra of weak complexity rank at most one that does not
have real rank zero. -/
theorem exists_weakComplexityRankLEOne_not_realRankZero :
    ∃ (A : Type) (_ : CStarAlgebra A), TopologicalSpace.SeparableSpace A ∧
      WeakComplexityRankLEOne A ∧ ¬ RealRankZero A :=
  WeakComplexityRankRealRankImpl.WeakComplexityRankRealRank.exists_weakComplexityRankLEOne_not_realRankZero

end WeakComplexityRankRealRank
