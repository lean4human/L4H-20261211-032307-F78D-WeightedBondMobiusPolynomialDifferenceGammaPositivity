import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G H : SimpleGraph (Fin n)),
      let components (J : SimpleGraph (Fin n)) : Finset (Finset (Fin n)) :=
        (Finset.univ : Finset (Fin n)).image fun v =>
          (Finset.univ : Finset (Fin n)).filter fun w => J.Reachable v w
      let bottom : Finset (Finset (Fin n) × Fin (n + 1)) :=
        (Finset.univ : Finset (Fin n)).image fun v =>
          ({v}, ⟨0, Nat.zero_lt_succ n⟩)
      let weightedPartitions (J : SimpleGraph (Fin n)) :
          Finset (Finset (Finset (Fin n) × Fin (n + 1))) :=
        (((Finset.univ : Finset (Fin n)).powerset.product
          (Finset.univ : Finset (Fin (n + 1)))).powerset).filter fun p =>
            (∀ v : Fin n, ∃! b : Finset (Fin n) × Fin (n + 1), b ∈ p ∧ v ∈ b.1) ∧
            (∀ b ∈ p, b.2.val < b.1.card ∧
              ∀ x y : (↑b.1 : Set (Fin n)),
                (J.induce (↑b.1 : Set (Fin n))).Reachable x y)
      let refines (p q : Finset (Finset (Fin n) × Fin (n + 1))) : Prop :=
        (∀ a ∈ p, ∃ b ∈ q, a.1 ⊆ b.1) ∧
        (∀ b ∈ q,
          let below := p.filter fun a => a.1 ⊆ b.1
          let total := below.sum fun a => a.2.val
          total ≤ b.2.val ∧ b.2.val + 1 ≤ total + below.card)
      let mobius (J : SimpleGraph (Fin n)) :
          ℕ → Finset (Finset (Fin n) × Fin (n + 1)) → ℤ :=
        Nat.rec (motive := fun _ => Finset (Finset (Fin n) × Fin (n + 1)) → ℤ)
          (fun p => if p = bottom then 1 else 0)
          (fun _ previous p =>
            if p = bottom then 1 else
              -(((weightedPartitions J).filter fun q =>
                p.card < q.card ∧ refines q p).sum previous))
      let mu (J : SimpleGraph (Fin n)) : Polynomial ℝ :=
        ((weightedPartitions J).filter fun p => p.image Prod.fst = components J).sum
          fun p => Polynomial.C (Int.cast (mobius J n p) : ℝ) *
            Polynomial.X ^ (p.sum fun b => b.2.val)
      let d := n - (components G).card
      H ≤ G →
      (components H).card = (components G).card →
      ∃ gamma : Fin (d / 2 + 1) → ℝ,
        (∀ j, 0 ≤ gamma j) ∧
        (-1 : Polynomial ℝ) ^ d * (mu G - mu H) =
          (Finset.univ : Finset (Fin (d / 2 + 1))).sum fun j =>
            Polynomial.C (gamma j) * Polynomial.X ^ j.val *
              (1 + Polynomial.X) ^ (d - 2 * j.val)
