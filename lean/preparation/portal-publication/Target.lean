import Mathlib

open scoped BigOperators
open Filter Asymptotics

universe u

/-- The number of increasing position selections spelling a pattern. -/
def kDeckScatteredCount {A : Type u} [DecidableEq A] : List A → List A → ℕ
  | [], _ => 1
  | _ :: _, [] => 0
  | letter :: pattern, first :: source =>
      kDeckScatteredCount (letter :: pattern) source +
        if letter = first then kDeckScatteredCount pattern source else 0

/-- The count of each pattern of exactly length k in the source word. -/
noncomputable def kDeckCounts {A : Type u} [Fintype A] (k : ℕ) (source : List A) :
    {pattern : List A // pattern.length = k} → ℕ := by
  classical
  exact fun pattern ↦ kDeckScatteredCount pattern.1 source

/-- The distinct decks attained by words of exactly length n. -/
noncomputable def kDeckImage {A : Type u} [Fintype A] (k n : ℕ) :
    Finset ({pattern : List A // pattern.length = k} → ℕ) := by
  classical
  letI : Fintype {source : List A // source.length = n} :=
    Set.Finite.fintype (List.finite_length_eq A n)
  exact Finset.univ.image
    (fun source : {source : List A // source.length = n} ↦
      kDeckCounts k source.1)

/-- A Lyndon word is nonempty and strictly precedes every nontrivial rotation. -/
def kDeckIsLyndon {A : Type u} [LinearOrder A] (word : List A) : Prop :=
  word ≠ [] ∧ ∀ left right : List A,
    left ≠ [] → right ≠ [] → word = left ++ right → word < right ++ left

def KDeckLyndonWord (A : Type u) [LinearOrder A] (length : ℕ) :=
  {word : List A // word.length = length ∧ kDeckIsLyndon word}

noncomputable instance {A : Type u} [Fintype A] [LinearOrder A] (length : ℕ) :
    Fintype (KDeckLyndonWord A length) := by
  let intoVector : KDeckLyndonWord A length → List.Vector A length :=
    fun word ↦ ⟨word.1, word.2.1⟩
  exact Fintype.ofInjective intoVector (fun x y h ↦
    Subtype.ext (congrArg (fun z : List.Vector A length ↦ z.1) h))

noncomputable def kDeckLyndonCount {A : Type u} [Fintype A] [LinearOrder A]
    (length : ℕ) : ℕ :=
  Fintype.card (KDeckLyndonWord A length)

/-- The weighted Lyndon count through length k. The degree-zero summand vanishes. -/
noncomputable def kDeckWeightedLyndonCount {A : Type u} [Fintype A] [LinearOrder A]
    (k : ℕ) : ℕ :=
  ∑ j ∈ Finset.range (k + 1), j * kDeckLyndonCount (A := A) j

/-- Nilforoushan and Parvaresh, arXiv:2609.23106v1, Conjecture 8.1, p. 20. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type u) [Fintype A] [LinearOrder A], 2 ≤ Fintype.card A →
    ∀ k : ℕ, 1 ≤ k →
      (fun n : ℕ => ((kDeckImage (A := A) k n).card : ℝ)) =Θ[atTop]
        (fun n : ℕ => (n : ℝ) ^ (kDeckWeightedLyndonCount (A := A) k - 1))
