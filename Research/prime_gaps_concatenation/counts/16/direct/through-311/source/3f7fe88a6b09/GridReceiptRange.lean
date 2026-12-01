import LedgerLookups
namespace FiroozCount

def checkGridRange (cache : ℕ→ℕ→Option ℕ) (flag : ℕ→Bool) (bound lo hi : ℕ) (r : PhiReceipt) :=
  if r.kind=3 ∧ lo<r.x ∧ r.x≤hi then gridLeaf cache flag bound r else true

theorem grid_range_value {cache : ℕ→ℕ→Option ℕ} {flag : ℕ→Bool} {bound lo hi : ℕ} {r : PhiReceipt}
    (valid : CacheSound cache) (primes : ∀ t≤bound,flag t=decide t.Prime)
    (test : checkGridRange cache flag bound lo hi r=true)
    (kind : r.kind=3) (lower : lo<r.x) (upper : r.x≤hi) :
    r.val=phi r.x r.p.factorial := by
  rw [checkGridRange,if_pos ⟨kind,lower,upper⟩] at test
  exact grid_leaf_ok valid primes test
end FiroozCount
#print axioms FiroozCount.grid_range_value
