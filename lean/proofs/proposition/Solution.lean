-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.ZeroForcing.ConnectedForcingCrossingRefutation

open D5.S3.Combinatorics.GeneralizedPetersen.ZeroForcingThree (Black IsZeroForcing)
open D5.S3.Combinatorics.Graph.ZeroForcing.ConnectedForcingCrossingRefutation

private theorem problem53IsZeroForcing_iff {V : Type*} (G : SimpleGraph V) (S : Set V) :
    problem53IsZeroForcing G S ↔ IsZeroForcing G S := by
  constructor
  · intro h v
    refine h {x | Black G S x} ?_ ?_ v
    · intro x hx
      change Black G S x
      constructor
      exact hx
    · intro u w hu huw hrest
      exact Black.force hu huw hrest
  · intro h B hS hstep v
    have hv : Black G S v := h v
    induction hv
    · rename_i hx
      exact hS hx
    · rename_i _ huw _ ihu ihrest
      exact hstep _ _ ihu huw ihrest

private theorem problem53Coefficient_eq {V : Type*} [Fintype V]
    (G : SimpleGraph V) (i : ℕ) : problem53Coefficient G i = coefficient G i := by
  classical
  unfold problem53Coefficient coefficient
  apply congrArg Finset.card
  refine Finset.filter_congr ?_
  intro S _
  unfold problem53ConnectedForcing connectedForcing
  rw [problem53IsZeroForcing_iff G (S : Set V)]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Combinatorics.Graph.ZeroForcing.ConnectedForcingCrossingRefutation.result ?_
  simpa only [wishpool_target_prop, claim, problem53LeafCount, leafCount, problem53Coefficient_eq]
    using h
