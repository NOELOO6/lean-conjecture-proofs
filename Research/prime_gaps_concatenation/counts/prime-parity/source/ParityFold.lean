import PrimeParityIdentity
namespace FiroozCount.PrimeParity

/-- Balanced fixed-length sections keep the kernel stack independent of the size of the interval. -/
def divWord (x a : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => divWord x a k + x/(a+k)

theorem div_word_value (x a n : ℕ) : divWord x a n=linearSum (fun j=>x/j) a n := by
  induction n with
  | zero => rfl
  | succ k h => rw [divWord,linearSum,h]

def divTree (x a width : ℕ) : ℕ → ℕ
  | 0 => divWord x a width
  | k+1 => divTree x a width k + divTree x (a+width*2^k) width k

theorem div_tree_value (x a w k : ℕ) : divTree x a w k=linearSum (fun j=>x/j) a (w*2^k) := by
  induction k generalizing a with
  | zero => simpa [divTree] using div_word_value x a w
  | succ k ih =>
    rw [divTree,ih,ih,←linear_add,pow_succ]
    congr 1;ring

theorem start_at_one (x a n : ℕ) :
    linearSum (fun i=>x/(i+1)) a n = linearSum (fun i=>x/i) (a+1) n := by
  induction n with
  | zero => rfl
  | succ k h => rw [linearSum,linearSum,h];rw [show a+1+k=a+k+1 by omega]

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.div_tree_value
