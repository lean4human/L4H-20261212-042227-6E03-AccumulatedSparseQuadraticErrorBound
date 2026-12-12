-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.QuadraticForms.AccumulatedSparseRefutation

open scoped BigOperators
open D5.S3.QuadraticForms.AccumulatedSparseRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro bound
  unfold wishpool_target_prop at bound
  apply D5.S3.QuadraticForms.AccumulatedSparseRefutation.result
  unfold claim
  intro m hm K x hpsd hcontraction hx hunit hdiag
  obtain ⟨τSq, hmin, hsum⟩ := bound m hm K x hpsd hcontraction hx hunit hdiag
  calc
    (∑ d ∈ Finset.Icc 1 (m - 1), tauSq K x d) =
        ∑ d ∈ Finset.Icc 1 (m - 1), τSq d := by
      apply Finset.sum_congr rfl
      intro d hd
      exact (hmin d hd).csInf_eq
    _ ≤ 1 := hsum
