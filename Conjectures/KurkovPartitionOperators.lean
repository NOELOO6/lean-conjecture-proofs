module

public import Conjectures.KurkovPartitionDifferences

/-! # Shift operators for restricted binary denominations -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

def sh (d : ℕ) (f : ℕ → ℚ) (x : ℕ) := pad f x d

theorem sh_add (a b : ℕ) (f : ℕ → ℚ) (x : ℕ) : sh a (sh b f) x=sh (a+b) f x := by
  simp only [sh,pad,Nat.sub_sub]
  split_ifs <;> first | rfl | omega

theorem sh_sum {ι : Type*} (a : ℕ) (S : Finset ι) (f : ι → ℕ → ℚ) (x : ℕ) :
    sh a (fun t => ∑ i∈S,f i t) x=∑ i∈S,sh a (f i) x := by
  by_cases h : a≤x <;> simp [sh,pad,h]

def coin (w : ℕ) (f : ℕ → ℚ) (x : ℕ) := ∑ d∈range (x/w+1),sh (w*d) f x

theorem coin_bound (w : ℕ) (hw : 0<w) (f : ℕ → ℚ) (x m : ℕ) (hm : x/w≤m) :
    coin w f x=∑ d∈range (m+1),sh (w*d) f x := by
  apply sum_subset_zero_on_sdiff (range_mono (by omega : x/w+1≤m+1)) _ (fun _ _ => rfl)
  intro d hd
  have h := (mem_sdiff.mp hd).2
  simp only [mem_range] at h
  have hd' : x<d*w := (Nat.div_lt_iff_lt_mul hw).mp (by omega)
  simp [sh,pad,if_neg (show ¬w*d≤x by rw [Nat.mul_comm];omega)]

theorem ways_coin (j x : ℕ) : ways (j+1) x=coin (2^(j+1)) (ways j) x := by
  apply sum_congr rfl;intro d hd
  have bound := (Nat.le_div_iff_mul_le (by positivity : 0<2^(j+1))).mp (Nat.le_of_lt_succ (mem_range.mp hd))
  simp [sh,pad,Nat.mul_comm d _ ▸ bound]

def pref (f : ℕ → ℚ) (x : ℕ) := ∑ s∈range (x+1),f s

theorem pref_shift (d : ℕ) (f : ℕ → ℚ) (x : ℕ) : pref (sh d f) x=sh d (pref f) x := by
  by_cases h : d≤x
  · rw [sh,pad,if_pos h]
    change (∑ s∈range (x+1),sh d f s)=_
    rw [show x+1=d+(x-d+1) by omega,sum_range_add,
      sum_eq_zero (fun s hs => by simp [sh,pad,Nat.not_le.mpr (mem_range.mp hs)]),zero_add]
    simp [pref,sh,pad]
  · simp only [pref,sh,pad,if_neg h]
    apply sum_eq_zero;intro s hs
    simp [if_neg (show ¬d≤s by have := mem_range.mp hs;omega)]

theorem pref_coin (w : ℕ) (hw : 0<w) (f : ℕ → ℚ) (x : ℕ) :
    pref (coin w f) x=coin w (pref f) x := by
  unfold pref
  rw [sum_congr rfl (fun s hs => coin_bound w hw f s (x/w)
    (Nat.div_le_div_right (Nat.le_of_lt_succ (mem_range.mp hs)))),sum_comm]
  exact sum_congr rfl (fun d _ => pref_shift (w*d) f x)

theorem ways_pair (j x b : ℕ) (hb : b<2) : ways (j+1) (2*x+b)=pref (ways j) x := by
  induction j generalizing x with
  | zero =>
    simp [ways,pref,show (2*x+b)/2=x by omega]
  | succ j ih =>
    let w := 2^(j+1)
    have hw : 0<w := by positivity
    have hpow : 2^(j+1+1)=2*w := by rw [pow_succ,Nat.mul_comm]
    rw [ways,hpow,←Nat.div_div_eq_div_mul,show (2*x+b)/2=x by omega]
    have hfun : ways (j+1)=coin w (ways j) := funext (ways_coin j)
    rw [hfun,pref_coin _ hw,coin]
    apply sum_congr rfl;intro d hd
    have bound := (Nat.le_div_iff_mul_le hw).mp (Nat.le_of_lt_succ (mem_range.mp hd))
    have bd : w*d≤x := by rwa [Nat.mul_comm]
    rw [sh,pad,if_pos bd,show 2*x+b-2*w*d=2*(x-w*d)+b by rw [Nat.mul_sub,Nat.mul_assoc];omega]
    rw [←hfun];exact ih _

end Conjectures.KurkovPartitions
