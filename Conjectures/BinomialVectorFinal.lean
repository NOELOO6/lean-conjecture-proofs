import Conjectures.BinomialVectorLoop

namespace Conjectures.BinomialVector
open Finset

/-- Kurkov's vector algorithm computes the original binomial recurrence on every input. -/
theorem correct (a : ℕ → ℕ) (h0 : a 0=1) (ha : ∀ m k, a (2^m*(2*k+1)) =
    ∑ i ∈ range (m+1),(m+1).choose i*a (2^i*k)) (n : ℕ) : a n = a1 n := by
  have ho (k : ℕ) : a (2*k+1) = a k := by simpa using ha 0 k
  obtain ⟨d,b,hb⟩ := odd_node (n+1) (by omega)
  have hstrip : a n=a (2*b) := by
    have ht := drop_odd a ho d b
    rwa [←hb,Nat.add_sub_cancel] at ht
  change a n = if (n+1)/2^padicValNat 2 (n+1)-1=0 then 1 else _
  have hn : (n+1)/2^padicValNat 2 (n+1)-1=2*b := by
    rw [hb,node_val,Nat.mul_div_cancel_left _ (Nat.two_pow_pos _)]
    omega
  simp only [hn]
  by_cases hz : b=0
  · simp [hz,h0] at hstrip ⊢; exact hstrip
  rw [if_neg (by omega),hstrip]
  let N := 2*b
  let v := (vals N N).reverse
  obtain ⟨hrecon,hs,hmin⟩ := vals_spec N N le_rfl
  change a N = result (v.getD (v.length-1) 0)
    ((List.range v.length).foldl (iStep v) ((fun _ => 0),(fun _ => 0),(fun _ => 0)))
  change v.foldl grow 0=N at hrecon
  have hsort : v.Pairwise (· ≥ ·) := List.pairwise_reverse.mpr hs
  have hpos : ∀ z∈v,0<z := by
    intro z hz'
    have hh := hmin z (List.mem_reverse.mp hz')
    change padicValNat 2 (2*b)≤z at hh
    rw [padicValNat.mul (by decide) hz,padicValNat_self] at hh
    omega
  obtain ⟨e,t,hv⟩ : ∃ e t,v=e::t := by
    cases h : v with
    | nil => simp [h,N] at hrecon; omega
    | cons e t => exact ⟨e,t,rfl⟩
  have hfinal : v.getD (v.length-1) 0 = (e::t).getLastD 0 := by
    rw [hv,List.getD_eq_getElem?_getD,List.getLastD_eq_getLast?,List.getLast?_eq_getElem?]
  have hh := loop_correct a ha v t 0 e 0 ((fun _ => 0),(fun _ => 0),(fun _ => 0))
    (by simpa using hv) (by simpa [←hv] using hsort)
    (by simpa [←hv] using hpos) (by intro j _; simp [input,h0])
  rw [hfinal,List.range_eq_range']
  have hlen : v.length=t.length+1 := by simp [hv]
  rw [hlen]
  simpa only [Nat.mul_zero,←hv,hrecon] using hh.symm

/-- A total implementation of the defining binomial recurrence, independent of the vector program. -/
def original (n : ℕ) : ℕ :=
  if n=0 then 1 else
    let m := padicValNat 2 n
    let b := n/2^(m+1)
    ∑ i ∈ range (m+1), (m+1).choose i*(if h : 2^i*b<n then original (2^i*b) else 0)
termination_by n

lemma original_zero : original 0=1 := by rw [original];simp

lemma original_binomial (m k : ℕ) : original (2^m*(2*k+1)) =
    ∑ i ∈ range (m+1),(m+1).choose i*original (2^i*k) := by
  have hp := Nat.two_pow_pos m
  have hb : 2^m*(2*k+1)/2^(m+1)=k := by
    rw [pow_succ,Nat.mul_div_mul_left _ _ hp];omega
  rw [original,if_neg (by positivity),node_val]
  dsimp only
  rw [hb]
  apply sum_congr rfl
  intro i hi
  have he : i≤ m := by have := mem_range.mp hi;omega
  have hlt : 2^i*k < 2^m*(2*k+1) := lt_of_le_of_lt
    (Nat.mul_le_mul_right k (Nat.pow_le_pow_right (by decide) he))
    (Nat.mul_lt_mul_of_pos_left (by omega) hp)
  rw [dif_pos hlt]

theorem original_correct (n : ℕ) : original n = a1 n := correct original original_zero original_binomial n

end Conjectures.BinomialVector
