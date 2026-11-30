module

public import Mathlib.Data.Nat.Basic

@[expose] public section

namespace BitPowers

/-- The binary indices of kth powers in Karttunen's prime walk. -/
inductive Shape (k : ℕ) : ℕ → Prop
  | base : Shape k (2 ^ (k - 1))
  | odd {t : ℕ} : Shape k t → Shape k (2 * t + 1)
  | shift {t : ℕ} : Shape k t → Shape k (2 ^ k * t)

end BitPowers
