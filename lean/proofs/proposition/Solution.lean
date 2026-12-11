-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Arith.Additive.NathansonSumsetIntersectionNonmaximal

open D5.S3.Arith.Additive
open scoped Pointwise

private theorem sumset_eq_upstream {S : Type*} [AddCommSemigroup S] (A : Set S) (h : ℕ) :
    NathansonProblem2.sumset A h = NathansonSumsetIntersectionNonmaximal.sumset A h := by
  induction h with
  | zero => rfl
  | succ h ih =>
    cases h with
    | zero => rfl
    | succ h =>
      simpa only [NathansonProblem2.sumset, NathansonSumsetIntersectionNonmaximal.sumset]
        using congrArg (fun B : Set S => B + A) ih

private theorem isBasis_iff_upstream {S : Type*} [AddCommSemigroup S] (h : ℕ) (A : Set S) :
    NathansonProblem2.IsBasis h A ↔ NathansonSumsetIntersectionNonmaximal.IsBasis h A := by
  simp only [NathansonProblem2.IsBasis, NathansonSumsetIntersectionNonmaximal.IsBasis,
    sumset_eq_upstream]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hTarget
  apply NathansonSumsetIntersectionNonmaximal.result
  intro S _ _ h A hh hNotBasis hNotMaximal
  obtain ⟨Aq, hDecreasing, hInter, hSumsetInter⟩ :=
    hTarget S h A hh
      (by simpa only [isBasis_iff_upstream] using hNotBasis)
      (by simpa only [isBasis_iff_upstream] using hNotMaximal)
  refine ⟨Aq, ?_, hInter, ?_⟩
  · simpa only [NathansonProblem2.AsymptoticallyStrictlyDecreasing,
      NathansonSumsetIntersectionNonmaximal.AsymptoticallyStrictlyDecreasing] using hDecreasing
  · simpa only [sumset_eq_upstream] using hSumsetInter
