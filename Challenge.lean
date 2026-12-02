module

public import Mathlib

/-!
# Erdős Problem 836: intersecting non-2-colourable hypergraphs with small intersections

Let `t ≥ 2`. If `H` is a finite intersecting family of `r`-element sets that is not
2-colourable and any two edges share at most `t` vertices, then `r ≤ 2t`. This sharpens Price's
bound `r ≤ 2t + 1`, whose equality case is the Fano plane at `t = 1`. The definitions are those of
`FormalConjecturesForMathlib/Combinatorics/Hypergraph/Finite.lean` and the statement is the one
proposed for `FormalConjectures/ErdosProblems/836.lean` (PR #8265) in google-deepmind/formal-conjectures.
-/

@[expose] public section

namespace Finset

variable {V : Type*} [DecidableEq V]

/-- Every edge has exactly `r` vertices. -/
def IsUniform (H : Finset (Finset V)) (r : ℕ) : Prop := ∀ e ∈ H, e.card = r

/-- A weak proper coloring has no monochromatic edge. -/
def IsProperHypergraphColoring (H : Finset (Finset V)) {C : Type*} (c : V → C) : Prop :=
  ∀ e ∈ H, ∃ x ∈ e, ∃ y ∈ e, c x ≠ c y

/-- The edge family admits a weak proper coloring with `k` colors. -/
def HypergraphColorable (H : Finset (Finset V)) (k : ℕ) : Prop :=
  ∃ c : V → Fin k, H.IsProperHypergraphColoring c

end Finset

namespace Erdos836

/-- `r ≤ 2t` for `t ≥ 2`. -/
theorem erdos_836.variants.r_le_two_mul_of_inter_le {V : Type*} [DecidableEq V] (r t : ℕ)
    (ht : 2 ≤ t) (H : Finset (Finset V)) (hU : H.IsUniform r)
    (hI : (H : Set (Finset V)).Intersecting) (hC : ¬ H.HypergraphColorable 2)
    (hT : (H : Set (Finset V)).Pairwise fun e f ↦ (e ∩ f).card ≤ t) :
    r ≤ 2 * t := by
  sorry

end Erdos836
