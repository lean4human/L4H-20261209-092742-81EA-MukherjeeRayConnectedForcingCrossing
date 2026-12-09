import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Data.Fintype.Powerset

/-- The least set containing `S` and closed under the color change rule is the whole graph. -/
def problem53IsZeroForcing {V : Type*} (G : SimpleGraph V) (S : Set V) : Prop :=
  ∀ B : Set V, S ⊆ B →
    (∀ u w : V, u ∈ B → G.Adj u w →
      (∀ x : V, G.Adj u x → x ≠ w → x ∈ B) → w ∈ B) →
    ∀ v : V, v ∈ B

def problem53ConnectedForcing {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  (G.induce (S : Set V)).Connected ∧ problem53IsZeroForcing G (S : Set V)

noncomputable def problem53Coefficient {V : Type*} [Fintype V]
    (G : SimpleGraph V) (i : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter fun S : Finset V => S.card = i ∧ problem53ConnectedForcing G S).card

noncomputable def problem53LeafCount {V : Type*} (G : SimpleGraph V) : ℕ :=
  Nat.card {v : V // Nat.card {w : V // G.Adj v w} = 1}

/-- The fixed-order assertion in Mukherjee–Ray, arXiv:2611.10985v1, Problem 5.3. -/
def wishpool_target_prop : Prop :=
  ∀ (n p q : ℕ) (V W : Type) [Fintype V] [Fintype W]
    (G : SimpleGraph V) (H : SimpleGraph W),
    G.IsTree → H.IsTree → Fintype.card V = n → Fintype.card W = n →
    problem53LeafCount G = p → problem53LeafCount H = q →
    ∃ l : ℤ, 1 ≤ l ∧ l ≤ (n : ℤ) ∧
      ∀ i : ℤ,
        (1 ≤ i ∧ i ≤ l → problem53Coefficient G i.toNat ≤ problem53Coefficient H i.toNat) ∧
        (l + 1 ≤ i ∧ i ≤ (n : ℤ) →
          problem53Coefficient H i.toNat ≤ problem53Coefficient G i.toNat)
