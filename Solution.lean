module

public import Erdos836

@[expose] public section

namespace Erdos836

theorem erdos_836.variants.r_le_two_mul_of_inter_le {V : Type*} [DecidableEq V] (r t : ℕ)
    (ht : 2 ≤ t) (H : Finset (Finset V)) (hU : H.IsUniform r)
    (hI : (H : Set (Finset V)).Intersecting) (hC : ¬ H.HypergraphColorable 2)
    (hT : (H : Set (Finset V)).Pairwise fun e f ↦ (e ∩ f).card ≤ t) :
    r ≤ 2 * t :=
  ErdosLean.Erdos836.erdos_836.variants.r_le_two_mul_of_inter_le r t ht H hU hI hC hT

end Erdos836
