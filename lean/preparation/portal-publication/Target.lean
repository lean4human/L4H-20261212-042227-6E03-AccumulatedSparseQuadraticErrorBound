import Mathlib

open scoped BigOperators
open Matrix Finset

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ), 0 < m → ∀ (K : Matrix (Fin m) (Fin m) ℝ) (x : Fin m → ℝ),
    K.PosSemidef →
    (∀ y : Fin m → ℝ, (∑ i, (K *ᵥ y) i ^ 2) ≤ ∑ i, y i ^ 2) →
    (∀ i, 0 ≤ x i) → (∑ i, x i ^ 2) = 1 →
    (∀ i, K i i ≤ x i ^ 2) →
    let errors (d : ℕ) : Set ℝ :=
      {r | ∃ z : Fin m → ℝ, (univ.filter fun i => z i ≠ 0).card ≤ d ∧
        r = (x - z) ⬝ᵥ (K *ᵥ (x - z))}
    ∃ τSq : ℕ → ℝ,
      (∀ d ∈ Icc 1 (m - 1), IsLeast (errors d) (τSq d)) ∧
      (∑ d ∈ Icc 1 (m - 1), τSq d) ≤ 1
