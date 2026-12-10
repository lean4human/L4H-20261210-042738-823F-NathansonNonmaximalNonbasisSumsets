import Mathlib

open scoped Pointwise

/-- The positive orders give the usual iterated sumsets. The auxiliary value at zero is empty. -/
def NathansonProblem2.sumset {S : Type*} [AddCommSemigroup S] (A : Set S) : ℕ → Set S
  | 0 => ∅
  | 1 => A
  | h + 2 => NathansonProblem2.sumset A (h + 1) + A

def NathansonProblem2.IsBasis {S : Type*} [AddCommSemigroup S] (h : ℕ) (A : Set S) : Prop :=
  NathansonProblem2.sumset A h = Set.univ

def NathansonProblem2.AsymptoticallyStrictlyDecreasing {S : Type*} (Aq : ℕ → Set S) : Prop :=
  (∀ q, Aq (q + 1) ⊆ Aq q) ∧ ∀ N, ∃ q, N ≤ q ∧ Aq q ≠ Aq (q + 1)

def wishpool_target_prop : Prop :=
  ∀ (S : Type) [AddCommSemigroup S] [Infinite S] (h : ℕ) (A : Set S), 1 ≤ h →
    ¬ NathansonProblem2.IsBasis h A →
    ¬ (¬ NathansonProblem2.IsBasis h A ∧ ∀ B : Set S, A ⊂ B → NathansonProblem2.IsBasis h B) →
      ∃ Aq : ℕ → Set S, NathansonProblem2.AsymptoticallyStrictlyDecreasing Aq ∧
        (⋂ q, Aq q) = A ∧ (⋂ q, NathansonProblem2.sumset (Aq q) h) = NathansonProblem2.sumset A h
