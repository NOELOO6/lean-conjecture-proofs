import Conjectures.LargeRecordData

namespace Conjectures.LargeRecords

private theorem missing_small_prime {n : ℕ} (hn : 0<n) (hb : n≤60540480) :
    ∃ p : ℕ, p.Prime ∧ p≠2 ∧ ¬p∣n ∧ p≤23 := by
  by_cases h3 : 3∣n
  swap
  · exact ⟨3,by decide,by decide,h3,by decide⟩
  by_cases h5 : 5∣n
  swap
  · exact ⟨5,by decide,by decide,h5,by decide⟩
  by_cases h7 : 7∣n
  swap
  · exact ⟨7,by decide,by decide,h7,by decide⟩
  by_cases h11 : 11∣n
  swap
  · exact ⟨11,by decide,by decide,h11,by decide⟩
  by_cases h13 : 13∣n
  swap
  · exact ⟨13,by decide,by decide,h13,by decide⟩
  by_cases h17 : 17∣n
  swap
  · exact ⟨17,by decide,by decide,h17,by decide⟩
  by_cases h19 : 19∣n
  swap
  · exact ⟨19,by decide,by decide,h19,by decide⟩
  by_cases h23 : 23∣n
  swap
  · exact ⟨23,by decide,by decide,h23,by decide⟩
  have hd : 111546435 ∣ n := (Nat.lcm_dvd (Nat.lcm_dvd (Nat.lcm_dvd (Nat.lcm_dvd (Nat.lcm_dvd (Nat.lcm_dvd (Nat.lcm_dvd h3 h5) h7) h11) h13) h17) h19) h23)
  have := Nat.le_of_dvd hn hd
  omega

theorem prefix_rep {n : ℕ} (hn : Record n) (hb : n≤60540480) : Values prefixSlots n (tau n) := by
  obtain ⟨p,hp,hp2,miss,hple⟩ := missing_small_prime hn.1 hb
  have primes : ∀ s ∈ prefixSlots, s.1.Prime := by
    intro s hs
    exact of_decide_eq_true (List.all_eq_true.mp (by decide : prefixSlots.all (fun s => decide s.1.Prime)=true) s hs)
  apply values_of_factors _ n hn.1 primes
  · intro q hq
    have hqprime := Nat.prime_of_mem_primeFactors hq
    have hsmall := prime_bound hn hp hp2 miss hqprime (Nat.dvd_of_mem_primeFactors hq)
    have bound : q≤46 := by omega
    interval_cases q <;> first | decide | norm_num at hqprime
  · intro s hs
    have hr := of_decide_eq_true (List.all_eq_true.mp
      (by decide : prefixSlots.all (fun a => decide (60540480<a.1^(a.2+1)))=true) s hs)
    by_contra! h
    have ord : s.1^(n.factorization s.1) ≤ n := Nat.ordProj_le s.1 (by have := hn.1; omega)
    have le := Nat.pow_le_pow_right (primes s hs).pos h
    omega

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_0 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 1 1 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_1 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 2 2 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_2 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 4 3 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_3 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 8 4 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_4 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 16 5 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_5 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 32 6 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_6 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 64 7 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_7 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 128 8 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_8 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 256 9 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_9 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 512 10 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_10 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 1024 11 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_11 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 2048 12 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_12 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 4096 13 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_13 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 8192 14 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_14 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 16384 15 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_15 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 32768 16 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_16 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 65536 17 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_17 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 131072 18 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_18 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 262144 19 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_19 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 524288 20 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_20 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 1048576 21 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_21 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 2097152 22 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_22 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 4194304 23 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_23 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 8388608 24 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_24 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 16777216 25 = true := by decide +kernel

set_option maxRecDepth 16384 in
set_option maxHeartbeats 4000000 in
private theorem prefix_slice_25 :
    sweep 60540480 prefixData.table.test prefixSlots.tail 33554432 26 = true := by decide +kernel

private theorem prefix_checked : sweep 60540480 prefixData.table.test prefixSlots 1 1 = true := by
  apply List.all_eq_true.mpr
  intro e he
  have h : e<26 := List.mem_range.mp he
  interval_cases e
  · exact prefix_slice_0
  · exact prefix_slice_1
  · exact prefix_slice_2
  · exact prefix_slice_3
  · exact prefix_slice_4
  · exact prefix_slice_5
  · exact prefix_slice_6
  · exact prefix_slice_7
  · exact prefix_slice_8
  · exact prefix_slice_9
  · exact prefix_slice_10
  · exact prefix_slice_11
  · exact prefix_slice_12
  · exact prefix_slice_13
  · exact prefix_slice_14
  · exact prefix_slice_15
  · exact prefix_slice_16
  · exact prefix_slice_17
  · exact prefix_slice_18
  · exact prefix_slice_19
  · exact prefix_slice_20
  · exact prefix_slice_21
  · exact prefix_slice_22
  · exact prefix_slice_23
  · exact prefix_slice_24
  · exact prefix_slice_25

theorem prefix_record_row {n : ℕ} (hn : Record n) (hb : n≤60540480) :
    (n,tau n) ∈ prefixData.table.rows := by
  have chk := verify_values (prefix_rep hn hb) hn.1 (Or.inr hb) prefix_checked
  exact Table.record_mem hn (CertifiedTable.correct prefixData_ok) chk

set_option maxRecDepth 8192 in
private theorem roster : (prefixData.table.rows.map Prod.fst).toFinset = prefixNumbers.toFinset := by decide +kernel

set_option maxRecDepth 8192 in
private theorem order_checked : prefixData.table.rows.all (fun a =>
    decide (a.1≤60540480) && prefixData.table.rows.all (fun b =>
      decide (a.1≤b.1 → a.2≤b.2))) = true := by decide +kernel

theorem prefix_iff {n : ℕ} (hb : n≤60540480) : Record n ↔ n∈prefixNumbers := by
  constructor
  · intro hn
    have h : n∈(prefixData.table.rows.map Prod.fst).toFinset := by
      apply List.mem_toFinset.mpr
      exact List.mem_map.mpr ⟨(n,tau n),prefix_record_row hn hb,rfl⟩
    rw [roster] at h
    simpa using h
  · intro hlisted
    have h : n∈(prefixData.table.rows.map Prod.fst).toFinset := by rw [roster]; simpa
    obtain ⟨row,hrow,heq⟩ := List.mem_map.mp (List.mem_toFinset.mp h)
    obtain ⟨nr,d⟩ := row
    change nr=n at heq
    subst nr
    have corr := CertifiedTable.correct prefixData_ok _ hrow
    refine ⟨corr.1,?_⟩
    intro j hj hjn
    by_contra! hd
    let S := {k : ℕ | 1≤k ∧ tau n<tau k}
    have hjS : j∈S := ⟨hj,hd⟩
    let m := sInf S
    have hm : m∈S := Nat.sInf_mem ⟨j,hjS⟩
    have hmj : m≤j := Nat.sInf_le hjS
    have hr : Record m := by
      refine ⟨hm.1,?_⟩
      intro k hk hkm
      by_contra! high
      have hkn := (show tau n<tau m from hm.2).trans high
      exact (Nat.not_le_of_lt hkm) (Nat.sInf_le (show k∈S from ⟨hk,hkn⟩))
    have hmr := prefix_record_row hr (by omega)
    have checks := List.all_eq_true.mp order_checked _ hmr
    have cmp := of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true.mp checks).2 _ hrow)
    have hd' : tau m≤d := cmp (by change m≤n; omega)
    have hstrict : tau n<tau m := hm.2
    change 0<n ∧ tau n=d at corr
    omega

end Conjectures.LargeRecords
