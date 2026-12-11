import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (v : ℕ) (G : SimpleGraph (Fin v)),
      let profile : Set (ℝ × ℝ) :=
        closure {p : ℝ × ℝ | ∃ n : ℕ, 0 < n ∧ ∃ H : SimpleGraph (Fin n),
          p = ((Nat.card {ij : Fin n × Fin n // H.Adj ij.1 ij.2} : ℝ) / (n : ℝ)^2,
            (Nat.card {h : Fin v → Fin n // ∀ i j, G.Adj i j → H.Adj (h i) (h j)} : ℝ) /
              (n : ℝ)^v)}
      let f : ℝ → ℝ := fun beta => sSup {t : ℝ | (beta, t) ∈ profile}
      let tDensity : ℝ → ℝ → ℝ := fun beta q =>
        let y : ℝ := Real.sqrt beta * q
        let r : ℝ := 1 - Real.sqrt (1 - beta * (1 - q^2))
        let b : ℝ := Real.sqrt (1 - beta * (1 - q^2)) - Real.sqrt beta * q
        Finset.sum (Finset.univ : Finset (Fin v → Fin 3)) fun c =>
          if (∀ i j : Fin v, G.Adj i j → (c i).val + (c j).val ≤ 2) then
            Finset.prod (Finset.univ : Finset (Fin v)) fun i =>
              if c i = 0 then r else if c i = 1 then y else b
          else 0
      let fT : ℝ → ℝ := fun beta =>
        sSup {t : ℝ | ∃ q : ℝ, q ∈ Set.Icc 0 1 ∧ t = tDensity beta q}
      ∀ epsilon : ℝ, 0 < epsilon →
        ∃ delta : ℝ, 0 < delta ∧
          ∀ beta : ℝ, 0 < beta → beta ≤ 1 → beta < delta →
            abs (f beta / fT beta - 1) < epsilon
