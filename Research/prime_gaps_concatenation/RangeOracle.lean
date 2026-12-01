import PrimeLists
namespace FiroozCount

/-- A verified rank table for an interval with certified counts at both endpoints. -/
structure CountRange (lo hi before after : ℕ) where
  rank : ℕ→ℕ
  primeAt : ℕ→Bool
  sound : Nat.count Nat.Prime lo=before → ∀ n,lo≤n → n≤hi → rank n=Nat.count Nat.Prime n
  end_count : Nat.count Nat.Prime lo=before → Nat.count Nat.Prime hi=after
  bit_ok : ∀ n,lo≤n → n<hi → primeAt n=decide n.Prime

def joinRange {lo mid hi a b c : ℕ} (left : CountRange lo mid a b)
    (right : CountRange mid hi b c) : CountRange lo hi a c where
  rank n := if n<mid then left.rank n else right.rank n
  primeAt n := if n<mid then left.primeAt n else right.primeAt n
  sound start n lower upper := by
    split
    · rename_i h;exact left.sound start n lower h.le
    · rename_i h;exact right.sound (left.end_count start) n (by omega) upper
  end_count start := right.end_count (left.end_count start)
  bit_ok n lower upper := by
    split
    · rename_i h;exact left.bit_ok n lower h
    · rename_i h;exact right.bit_ok n (by omega) upper

theorem single_bits_rank {base w bits : ℕ}
    (good : ∀ i<w,bits.testBit i ↔ (base+i).Prime)
    (k : ℕ) (fits : k≤w) :
    Nat.count Nat.Prime (base+k)=Nat.count Nat.Prime base+ones bits k := by
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    rw [show base+(k+1)=base+k+1 by omega,Nat.count_succ,ih (by omega)]
    have bit:=good k (by omega)
    simp only [ones,Finset.sum_range_succ]
    by_cases h : (base+k).Prime
    · simp [h,bit.mpr h,Nat.add_assoc]
    · have off : bits.testBit k=false := by cases b : bits.testBit k <;> simp_all
      simp [h,off]

def makeRange {base bytes mask tab before after : ℕ}
    (bits : ∀ i<8*bytes, mask.testBit i ↔ (base+i).Prime)
    (cert : tab=bytePrefixes mask 0 bytes) (bound : 8*bytes≤524288)
    (last : before+flatQuery mask tab (8*bytes)=after) :
    CountRange base (base+8*bytes) before after where
  rank n := before+flatQuery mask tab (n-base)
  primeAt n := mask.testBit (n-base)
  sound start n lower upper := by
    have e : base+(n-base)=n := by omega
    have h := single_bits_rank bits (n-base) (by omega)
    rw [e,start] at h
    rw [flatQuery_spec cert (by omega) _ (by omega),h]
  end_count start := by
    have h := single_bits_rank bits (8*bytes) le_rfl
    rw [start,←flatQuery_spec cert (by omega) (8*bytes) le_rfl,last] at h
    exact h
  bit_ok n lower upper := by
    have h := bits (n-base) (by omega)
    rw [Nat.add_sub_of_le lower] at h
    exact Bool.eq_iff_iff.mpr (by simpa only [decide_eq_true_eq] using h)

theorem range_oracle {hi last limit : ℕ} (tree : CountRange 0 hi 0 last) (fit : limit+1≤hi) :
    ∀ n≤limit,tree.rank (n+1)=n.primeCounting := by
  intro n hn
  exact tree.sound (by rfl) _ (by omega) (by omega)

theorem range_primes {hi last y root : ℕ} (tree : CountRange 0 hi 0 last)
    (fits : root<hi) (seven : 7≤root) (low : y≤root) :
    desc tree.primeAt (y+1) (root-y)=(fastList root).filter (fun p => y<p) := by
  rw [←desc_prime seven,show root+1=(y+1)+(root-y) by omega,desc_append,
    List.filter_append,Nat.zero_add,desc_filter (y+1) (root-y) y (by omega),
    desc_filter_empty 0 (y+1) y (by omega),List.append_nil]
  apply desc_eq
  intro i hi
  exact tree.bit_ok _ (by omega) (by omega)

end FiroozCount
#print axioms FiroozCount.range_oracle
#print axioms FiroozCount.range_primes
