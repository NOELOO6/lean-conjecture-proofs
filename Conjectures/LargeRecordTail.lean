import Conjectures.LargeRecordData

namespace Conjectures.LargeRecords

theorem tail_rep {n : ℕ} (hn : Record n) (h13 : ¬13 ∣ n) : Values tailSlots n (tau n) := by
  apply values_of_factors _ n hn.1
  · intro s hs
    exact of_decide_eq_true (List.all_eq_true.mp (by decide : tailSlots.all (fun a => decide a.1.Prime) = true) s hs)
  · intro q hq
    have hprime := Nat.prime_of_mem_primeFactors hq
    have hd := Nat.dvd_of_mem_primeFactors hq
    have hq13 : q ≠ 13 := by rintro rfl; exact h13 hd
    have hbound : q ≤ 26 := prime_bound hn (p:=13) (by decide) (by decide) h13 hprime hd
    interval_cases q <;> first | decide | norm_num at hprime | contradiction
  · intro s hs
    simp only [tailSlots,List.mem_cons,List.not_mem_nil,or_false] at hs
    rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Nat.le_of_lt_succ (exponent_bound (q:=2) (t:=4) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=3) (t:=3) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=5) (t:=2) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=7) (t:=2) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=11) (t:=2) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=17) (t:=1) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=19) (t:=1) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))
    · exact Nat.le_of_lt_succ (exponent_bound (q:=23) (t:=1) hn (by decide : Nat.Prime 13) h13 (by decide) (by decide))

set_option maxRecDepth 8192 in
private theorem tail_slice_0 :
    sweep 0 tailData.table.test tailSlots.tail 1 1 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_1 :
    sweep 0 tailData.table.test tailSlots.tail 2 2 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_2 :
    sweep 0 tailData.table.test tailSlots.tail 4 3 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_3 :
    sweep 0 tailData.table.test tailSlots.tail 8 4 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_4 :
    sweep 0 tailData.table.test tailSlots.tail 16 5 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_5 :
    sweep 0 tailData.table.test tailSlots.tail 32 6 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_6 :
    sweep 0 tailData.table.test tailSlots.tail 64 7 = true := by decide +kernel

set_option maxRecDepth 8192 in
private theorem tail_slice_7 :
    sweep 0 tailData.table.test tailSlots.tail 128 8 = true := by decide +kernel

private theorem tail_checked : sweep 0 tailData.table.test tailSlots 1 1 = true := by
  apply List.all_eq_true.mpr
  intro e he
  have h : e<8 := List.mem_range.mp he
  interval_cases e
  · exact tail_slice_0
  · exact tail_slice_1
  · exact tail_slice_2
  · exact tail_slice_3
  · exact tail_slice_4
  · exact tail_slice_5
  · exact tail_slice_6
  · exact tail_slice_7

set_option maxRecDepth 8192 in
private theorem neighbors_checked : tailData.table.rows.all (fun a =>
    decide (13 ∣ a.1) || (excludedNumbers.contains (a.1+56548800) &&
      (decide (a.1≤56548800) || excludedNumbers.contains (a.1-56548800)))) = true := by decide +kernel

theorem excluded_neighbors {n : ℕ} (hn : Record n) (h13 : ¬13 ∣ n) :
    (¬Record (n+56548800)) ∧ (56548800<n → ¬Record (n-56548800)) := by
  have chk := verify_values (tail_rep hn h13) hn.1 (Or.inl rfl) tail_checked
  have mem := Table.record_mem hn (CertifiedTable.correct tailData_ok) chk
  have he := List.all_eq_true.mp neighbors_checked (n,tau n) mem
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, List.contains_iff_mem] at he
  rcases he with hp|⟨hu,hd⟩
  · exact (h13 hp).elim
  · refine ⟨excluded_not_record hu, ?_⟩
    intro hlt
    rcases hd with hl|hd
    · omega
    · exact excluded_not_record hd

theorem no_separation {x : ℕ} (hx : Record x) (hy : Record (x+56548800)) : False := by
  by_cases hx13 : 13 ∣ x
  · have hy13 : ¬13 ∣ x+56548800 := by
      intro hc
      have h := (Nat.dvd_add_right hx13).mp hc
      norm_num at h
    have hlt : 56548800<x+56548800 := by have := hx.1; omega
    apply (excluded_neighbors hy hy13).2 hlt
    simpa using hx
  · exact (excluded_neighbors hx hx13).1 hy

end Conjectures.LargeRecords
