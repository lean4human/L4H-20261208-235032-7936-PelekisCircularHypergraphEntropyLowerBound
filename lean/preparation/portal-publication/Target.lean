import Mathlib.Analysis.SpecialFunctions.Log.Base

/-- The edge starting at i contains r consecutive vertices of the n-cycle. -/
def PelekisCircularEntropyLowerBound.circular (n r : ℕ) : Fin n → Finset (Fin n) :=
  fun i =>
    letI : NeZero n := ⟨Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt)⟩
    (Finset.range r).image (fun j => Fin.ofNat n (i.val + j))

/-- The number of vertices chosen by at least one edge. -/
def PelekisCircularEntropyLowerBound.chosenCount {n : ℕ} (orientation : Fin n → Fin n) : ℕ :=
  (Finset.univ.image orientation).card

/-- Shannon entropy in bits for the number of vertices with positive in-degree. -/
noncomputable def PelekisCircularEntropyLowerBound.entropy (n r : ℕ) : ℝ :=
  let edges := PelekisCircularEntropyLowerBound.circular n r
  ∑ k ∈ Finset.range (n + 1),
    let p := (((Finset.univ.filter (fun o => ∀ i, o i ∈ edges i)).filter
      (fun o => PelekisCircularEntropyLowerBound.chosenCount o = k)).card : ℝ) / (r : ℝ) ^ n;
    -p * Real.logb 2 p

/-- Pelekis's Conjecture 4.1 with an offset depending only on r. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 3 ≤ r → ∃ C : ℝ, ∀ n : ℕ, r < n →
    (1 / 2 : ℝ) * Real.logb 2 ((n : ℝ) / r) - C ≤
      PelekisCircularEntropyLowerBound.entropy n r
