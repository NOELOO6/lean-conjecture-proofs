import ClippedSweep
import ListedQueries
namespace FiroozCount.Wheel30

/-- A consecutive range of sieving primes with its own independently checked masks. -/
structure PrimePanel (width lo hi : ℕ) where
  bad : ℕ → ℕ
  restore : ℕ
  bad_ok : ∀ base i, i<width → ((bad base).testBit i = true ↔
    ∃ p, lo≤p ∧ p<hi ∧ p.Prime ∧ p∣value (base+i))
  restore_ok : ∀ i, restore.testBit i = true ↔
    lo≤value i ∧ value i<hi ∧ (value i).Prime

theorem mem_desc_exact (flag : ℕ→Bool) (lo len q : ℕ) :
    q∈desc flag lo len ↔ lo≤q ∧ q<lo+len ∧ flag q=true := by
  induction len with
  | zero => simp [desc];omega
  | succ k ih =>
    rw [desc]
    cases e : flag (lo+k) <;> simp only [Bool.false_eq_true,if_false,if_true,List.mem_cons,ih]
    · constructor
      · rintro ⟨l,h,f⟩;exact ⟨l,by omega,f⟩
      · rintro ⟨l,h,f⟩
        have ne : q≠lo+k := by rintro rfl;rw [e] at f;contradiction
        exact ⟨l,by omega,f⟩
    · constructor
      · rintro (rfl|⟨l,h,f⟩)
        · exact ⟨by omega,by omega,e⟩
        · exact ⟨l,by omega,f⟩
      · rintro ⟨l,h,f⟩
        by_cases last : q=lo+k
        · exact Or.inl last
        · exact Or.inr ⟨l,by omega,f⟩

def primePanel {width lo len : ℕ} (flag : ℕ→Bool) (big : 7≤lo) (ps : List ℕ)
    (listed : ps=desc flag lo len)
    (bit : ∀ n,lo≤n → n<lo+len → flag n=decide n.Prime)
    (rows : List SweepRow) (row_eq : rows=ps.map (sweepRow width))
    (small : ℕ) (small_eq : small=flags (ps.map slot)) : PrimePanel width lo (lo+len) := by
  have membership (p : ℕ) : p∈ps ↔ lo≤p ∧ p<lo+len ∧ p.Prime := by
    rw [listed,mem_desc_exact]
    constructor
    · rintro ⟨l,r,h⟩;exact ⟨l,r,of_decide_eq_true ((bit p l r).symm.trans h)⟩
    · rintro ⟨l,r,h⟩;exact ⟨l,r,(bit p l r).trans (decide_eq_true h)⟩
  refine ⟨fun base=>clippedSweep width base rows,small,?_,?_⟩
  · intro base i hi
    rw [clippedSweep_ok hi base rows,row_eq,sweep_spec hi ps (fun p h=>by
      have g:=(membership p).mp h
      exact ⟨g.2.2.pos,large_coprime g.2.2 (by omega)⟩)]
    constructor
    · rintro ⟨p,h,d⟩;have t:=(membership p).mp h;exact ⟨p,t.1,t.2.1,t.2.2,d⟩
    · rintro ⟨p,l,r,h,d⟩;exact ⟨p,(membership p).mpr ⟨l,r,h⟩,d⟩
  · intro i
    rw [small_eq,flags_spec,List.mem_map]
    constructor
    · rintro ⟨p,h,rfl⟩
      have ok:=(membership p).mp h
      rw [value_slot p (large_coprime ok.2.2 (by omega))]
      exact ok
    · intro h;exact ⟨value i,(membership _).mpr h,slot_value i⟩

def joinPanel {width lo mid hi : ℕ} (l : PrimePanel width lo mid) (r : PrimePanel width mid hi)
    (low : lo≤mid) (high : mid≤hi) : PrimePanel width lo hi where
  bad b := l.bad b ||| r.bad b
  restore := l.restore ||| r.restore
  bad_ok b i fit := by
    rw [Nat.testBit_or,Bool.or_eq_true,l.bad_ok b i fit,r.bad_ok b i fit]
    constructor
    · rintro (⟨p,a,c,h,d⟩|⟨p,a,c,h,d⟩) <;> exact ⟨p,by omega,by omega,h,d⟩
    · rintro ⟨p,a,c,h,d⟩;by_cases before : p<mid
      · exact Or.inl ⟨p,a,before,h,d⟩
      · exact Or.inr ⟨p,by omega,c,h,d⟩
  restore_ok i := by
    rw [Nat.testBit_or,Bool.or_eq_true,l.restore_ok,r.restore_ok]
    constructor
    · rintro (⟨a,c,h⟩|⟨a,c,h⟩) <;> exact ⟨by omega,by omega,h⟩
    · rintro ⟨a,c,h⟩;by_cases before : value i<mid
      · exact Or.inl ⟨a,before,h⟩
      · exact Or.inr ⟨by omega,c,h⟩

def PrimePanel.bits {width lo hi : ℕ} (m : PrimePanel width lo hi) (base : ℕ) :=
  let bad:=m.bad base ||| (1>>>base)
  ((2^width-1) ^^^ (bad%2^width)) ||| ((m.restore>>>base)%2^width)

theorem panel_prime {width base y i : ℕ} (m : PrimePanel width 7 (y+1)) (seven : 7≤y)
    (fit : i<width) (cap : value (base+i)<(y+1)^2) :
    (m.bits base).testBit i = true ↔ (value (base+i)).Prime := by
  let ps:=wheelPrimes (listPrimes y)
  have old := sweep_spec (base:=base) fit ps (fun p h=>by
    have g:=(mem_wheel seven).mp h;exact ⟨g.1.pos,large_coprime g.1 g.2.2⟩)
  have bad : (m.bad base).testBit i=(sweep base (ps.map (sweepRow width))).testBit i := by
    apply Bool.eq_iff_iff.mpr
    rw [m.bad_ok base i fit,old]
    constructor
    · rintro ⟨p,l,r,h,d⟩;exact ⟨p,(mem_wheel seven).mpr ⟨h,by omega,by omega⟩,d⟩
    · rintro ⟨p,h,d⟩;have g:=(mem_wheel seven).mp h
      have ne : p≠6:=by rintro rfl;exact (by decide : ¬(6:ℕ).Prime) g.1
      exact ⟨p,by omega,by omega,g.1,d⟩
  have small : m.restore.testBit (base+i)=(smallMask (listPrimes y)).testBit (base+i) := by
    apply Bool.eq_iff_iff.mpr
    rw [m.restore_ok,small_spec seven]
    constructor
    · rintro ⟨_,u,h⟩;exact ⟨h,by omega⟩
    · rintro ⟨h,u⟩
      have tab : ∀ q : Fin 7, q.val.Prime → ¬q.val.Coprime 30 := by decide +kernel
      have l : 7≤value (base+i) := by
        by_contra! less;exact tab ⟨_,less⟩ h (value_coprime _)
      exact ⟨l,by omega,h⟩
  rw [←sweep_prime seven fit cap]
  apply Bool.eq_iff_iff.mp
  change (m.bits base).testBit i = (sweepBits width base (ps.map (sweepRow width)) (smallMask (listPrimes y))).testBit i
  simp only [PrimePanel.bits,sweepBits,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,bad,small]

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.panel_prime
