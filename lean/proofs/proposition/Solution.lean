-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Complexity.ExactDecks.Asymptotics.PositivePairExactDeckAsymptotics

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro A _ _ hq k hk
  exact D5.S1.Words.Complexity.ExactDecks.Asymptotics.PositivePairExactDeckAsymptotics.actual_exactKDeckImage_weightedLyndon_isTheta
    (A := A) hq k hk
