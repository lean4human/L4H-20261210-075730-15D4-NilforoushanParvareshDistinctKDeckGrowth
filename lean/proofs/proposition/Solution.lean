-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Complexity.ExactDecks.Asymptotics.PositivePairExactDeckAsymptotics

open Filter Asymptotics

/-- The target's scattered-subword count agrees with the upstream one, case by case. -/
private theorem KDeckBridge.scattered_eq {A : Type*} [Fintype A] [DecidableEq A] :
    ∀ pattern source : List A, kDeckScatteredCount pattern source =
      D5.S1.Words.Complexity.VivionBinomialConverseFails.scatteredCount pattern source
  | [], _ => by
    simp only [kDeckScatteredCount,
      D5.S1.Words.Complexity.VivionBinomialConverseFails.scatteredCount]
  | _ :: _, [] => by
    simp only [kDeckScatteredCount,
      D5.S1.Words.Complexity.VivionBinomialConverseFails.scatteredCount]
  | letter :: pattern, first :: source => by
    simp only [kDeckScatteredCount,
      D5.S1.Words.Complexity.VivionBinomialConverseFails.scatteredCount,
      KDeckBridge.scattered_eq (letter :: pattern) source,
      KDeckBridge.scattered_eq pattern source]

private theorem KDeckBridge.counts_eq {A : Type*} [Fintype A] (k : ℕ) (source : List A) :
    kDeckCounts k source =
      D5.S1.Words.Complexity.ExactDecks.Growth.ExactDeckCore.exactKDeck k source := by
  classical
  unfold kDeckCounts D5.S1.Words.Complexity.ExactDecks.Growth.ExactDeckCore.exactKDeck
  funext pattern
  exact KDeckBridge.scattered_eq _ _

private theorem KDeckBridge.image_eq {A : Type*} [Fintype A] (k n : ℕ) :
    kDeckImage (A := A) k n =
      D5.S1.Words.Complexity.ExactDecks.Growth.ExactDeckCore.exactKDeckImage k n := by
  unfold kDeckImage D5.S1.Words.Complexity.ExactDecks.Growth.ExactDeckCore.exactKDeckImage
  simp only [KDeckBridge.counts_eq]

private theorem KDeckBridge.lyndon_eq {A : Type*} [Fintype A] [LinearOrder A] (j : ℕ) :
    kDeckLyndonCount (A := A) j =
      D5.S1.Words.Complexity.PositivePairs.Digits.ActualLyndonDirections.actualLyndonCount
        (A := A) j := by
  unfold kDeckLyndonCount
    D5.S1.Words.Complexity.PositivePairs.Digits.ActualLyndonDirections.actualLyndonCount
  rw [Fintype.card_eq_nat_card, Fintype.card_eq_nat_card]
  rfl

private theorem KDeckBridge.weighted_eq {A : Type*} [Fintype A] [LinearOrder A] (k : ℕ) :
    kDeckWeightedLyndonCount (A := A) k =
      D5.S1.Words.Complexity.ExactDecks.Growth.PositiveWordBall.weightedLyndonExponent
        (A := A) k := by
  unfold kDeckWeightedLyndonCount
    D5.S1.Words.Complexity.ExactDecks.Growth.PositiveWordBall.weightedLyndonExponent
  simp only [KDeckBridge.lyndon_eq]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro A _ _ hq k hk
  rw [KDeckBridge.weighted_eq]
  simp only [KDeckBridge.image_eq]
  exact D5.S1.Words.Complexity.ExactDecks.Asymptotics.PositivePairExactDeckAsymptotics.actual_exactKDeckImage_weightedLyndon_isTheta
    (A := A) hq k hk
