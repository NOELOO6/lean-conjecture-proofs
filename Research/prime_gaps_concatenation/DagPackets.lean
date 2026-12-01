import PhiDag
namespace FiroozCount

def readField (z offset width : ℕ) := (z>>>offset)%(1<<<width)

def decodeNode (z : ℕ) : PhiNode :=
  ⟨readField z 0 56, readField z 56 24,readField z 80 24,readField z 104 56,
   readField z 160 32,readField z 192 32⟩

def pagedNode (page : ℕ→ℕ) (size i : ℕ) : PhiNode := decodeNode
  ((page (i/size))>>>(224*(i%size)))

/-- A batch has logarithmic recursion depth. Its leaves only compare small
numbers or consult previously established lookup tables. -/
def batchCheck (test : ℕ→Bool) (lo : ℕ) : ℕ→Bool
  | 0 => true
  | 1 => test lo
  | n+2 =>
    let k:=(n+2)/2
    batchCheck test lo k && batchCheck test (lo+k) (n+2-k)
termination_by n=>n

theorem batchCheck_ok (test : ℕ→Bool) (lo n : ℕ) (ok : batchCheck test lo n=true)
    (j : ℕ) (left : lo≤j) (right : j<lo+n) : test j=true := by
  induction n using Nat.strong_induction_on generalizing lo with
  | h n ih =>
    match n with
    | 0 => omega
    | 1 =>
      have eq : j=lo:=by omega
      subst j
      simpa only [batchCheck] using ok
    | k+2 =>
      rw [batchCheck,Bool.and_eq_true] at ok
      by_cases side : j<lo+(k+2)/2
      · exact ih _ (by omega) _ ok.1 left side
      · exact ih _ (by omega) _ ok.2 (by omega) (by omega)

theorem check_join {f : ℕ→Bool} {lo mid hi : ℕ}
    (l : (i : ℕ) → (lo ≤ i) → (i < mid) → f i=true) (r : (i : ℕ) → (mid ≤ i) → (i < hi) → f i=true) :
    (i : ℕ) → (lo ≤ i) → (i < hi) → f i=true := by
  intro i low high;by_cases cut : i < mid
  · exact l i low cut
  · exact r i (by omega) high

end FiroozCount
#print axioms FiroozCount.batchCheck_ok
