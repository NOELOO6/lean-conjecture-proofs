import WheelSweep
import PhiDag

namespace FiroozCount.Wheel30

/-- Count the positive integers surviving the partial sieve in wheel coordinates. -/
theorem phi_wheel {f : ℕ} (covered : 30 ∣ f) (x : ℕ) :
    phi x f = Nat.count (fun i => (value i).Coprime f) (slot (x+1)) := by
  induction x with
  | zero => simp [phi_zero]; rfl
  | succ x ih =>
    rw [phi_succ, ih, slot_succ (x+1)]
    by_cases h : (x+1).Coprime 30
    · rw [if_pos h, Nat.count_succ, value_slot _ h]
    · have failed : ¬(x+1).Coprime f := fun good => h (good.coprime_dvd_right covered)
      simp [h,failed]

/-- At every represented position, the mask records coprimality with the sieve modulus. -/
def RoughTile (bits base width modulus : ℕ) :=
  ∀ i < width, bits.testBit i = true ↔ (value (base+i)).Coprime modulus

theorem rough_start (base width : ℕ) : RoughTile (2^width-1) base width 30 := by
  intro i hi
  simp [Nat.testBit_two_pow_sub_one,hi]
  exact value_coprime _

def strike (bits width base : ℕ) (r : SweepRow) :=
  bits &&& ((2^width-1) ^^^ (swept base r % 2^width))

theorem strike_ok {bits width base modulus p : ℕ} (old : RoughTile bits base width modulus)
    (hp : p.Prime) (cop : p.Coprime 30) :
    RoughTile (strike bits width base (sweepRow width p)) base width (p*modulus) := by
  intro i hi
  simp only [strike,Nat.testBit_and,Nat.testBit_xor,Nat.testBit_mod_two_pow,
    Nat.testBit_two_pow_sub_one,hi,decide_true,Bool.true_and,Bool.true_xor,
    Bool.and_eq_true,Bool.not_eq_true',Nat.coprime_mul_iff_right,old i hi]
  have sweepPrime := sweep_one (base:=base) hp.pos cop hi
  have eq : (swept base (sweepRow width p)).testBit i = false ↔ (value (base+i)).Coprime p := by
    rw [Nat.coprime_comm,hp.coprime_iff_not_dvd,←sweepPrime]
    cases (swept base (sweepRow width p)).testBit i <;> decide
  rw [eq,and_comm]

theorem tile_counts {bits base width f : ℕ} (tile : RoughTile bits base width f)
    (k : ℕ) (fit : k≤width) :
    Nat.count (fun i => (value i).Coprime f) (base+k) =
      Nat.count (fun i => (value i).Coprime f) base + ones bits k := by
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    rw [show base+(k+1)=base+k+1 by omega,Nat.count_succ,ih (by omega)]
    have chk:=tile k (by omega)
    simp only [ones,Finset.sum_range_succ]
    by_cases h : (value (base+k)).Coprime f
    · simp [h,chk.mpr h,Nat.add_assoc]
    · have b : bits.testBit k=false := by cases b : bits.testBit k <;> simp_all
      simp [h,b]

theorem prefix_at {f x base width bits k n pref : ℕ} (covered : 30 ∣ f)
    (tile : RoughTile bits base width f) (size : 16*n=width)
    (within : width<65536) (atX : slot (x+1)=base+k) (fit : k≤width)
    (tab : pref=compactWords bits n) :
    phi x f = Nat.count (fun i => (value i).Coprime f) base + rank128 bits pref k := by
  rw [phi_wheel covered,atX,tile_counts tile k fit,rank128_spec tab (by omega) (by omega)]

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.prefix_at
