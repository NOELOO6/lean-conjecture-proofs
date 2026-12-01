import SieveWindow
namespace FiroozCount
open Finset

theorem ones_cut (x k rest : ℕ) : ones (x%2^k) (k+rest) = ones x k := by
  unfold ones
  rw [Finset.sum_range_add]
  have low : (∑ i ∈ range k, ((x%2^k).testBit i).toNat) =
      ∑ i ∈ range k, (x.testBit i).toNat := by
    apply Finset.sum_congr rfl
    intro i hi
    simp [Nat.testBit_mod_two_pow,Finset.mem_range.mp hi]
  have high : (∑ i ∈ range rest, ((x%2^k).testBit (k+i)).toNat) = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    simp [Nat.testBit_mod_two_pow]
  rw [low,high,Nat.add_zero]

def rankPrefix (x k : ℕ) := rank16 (x%2^k) ((k+15)/16)

theorem rankPrefix_spec (x k : ℕ) (bound : k≤524288) : rankPrefix x k = ones x k := by
  rw [rankPrefix,rank16_spec _ _ (by omega)]
  have fit : k≤16*((k+15)/16) := by omega
  obtain ⟨r,er⟩ := Nat.exists_eq_add_of_le fit
  rw [er,ones_cut]

theorem step_count (n : ℕ) : Nat.count Nat.Prime (n+1) =
    Nat.count Nat.Prime n + if n.Prime then 1 else 0 := Nat.count_succ Nat.Prime n

theorem segment_card {base width y k : ℕ} (seven : 7≤y) (above : y<base)
    (cap : base+k≤(y+1)^2) (fit : k≤width) (bound : k≤524288) :
    Nat.count Nat.Prime (base+k) + rankPrefix (mark base (rowsOf width y)) k =
      Nat.count Nat.Prime base + k := by
  rw [rankPrefix_spec _ _ bound]
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    have prev := ih (by omega) (by omega) (by omega)
    rw [show base+(k+1) = (base+k)+1 by omega,step_count]
    have mask := mark_composites seven above (i:=k) (width:=width) (by omega) (by omega)
    have one : (if (base+k).Prime then 1 else 0) +
        ((mark base (rowsOf width y)).testBit k).toNat = 1 := by
      by_cases prime : (base+k).Prime
      · have falseBit : (mark base (rowsOf width y)).testBit k = false := by
          cases eq : (mark base (rowsOf width y)).testBit k
          · rfl
          · exact (mask.mp eq prime).elim
        simp [prime,falseBit]
      · simp [prime,mask.mpr prime]
    simp only [ones,Finset.sum_range_succ] at prev ⊢
    omega

end FiroozCount
#print axioms FiroozCount.segment_card
