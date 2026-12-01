import ParallelFactors
import WheelBits
namespace FiroozCount.ParallelFactors

def same : List ℕ → List ℕ → Bool
  | [], bs => bs.all (fun b=>b==0)
  | a::as, [] => a==0 && same as []
  | a::as, b::bs => a==b && same as bs

private theorem read_zero (a : List ℕ) (h : a.all (fun n=>n==0)=true) (i : ℕ) : read a i=0 := by
  induction a with
  | nil => rfl
  | cons b bs ih =>
    simp only [List.all_cons,Bool.and_eq_true,beq_iff_eq] at h
    simp [read,h.1,ih h.2]

theorem same_read {a b : List ℕ} (h : same a b=true) (i : ℕ) : read a i=read b i := by
  induction a generalizing b with
  | nil => exact (read_zero b h i).symm
  | cons a as ih =>
    cases b with
    | nil =>
      simp only [same,Bool.and_eq_true,beq_iff_eq] at h
      simp only [read,h.1,Nat.zero_testBit,Bool.toNat_false,Nat.zero_add,ih h.2,Nat.mul_zero]
    | cons b bs =>
      simp only [same,Bool.and_eq_true,beq_iff_eq] at h
      simp only [read,h.1,ih h.2]

def broadcast (mask : ℕ) : ℕ → ℕ → List ℕ
  | 0,_ => []
  | k+1,n => (if n%2=1 then mask else 0) :: broadcast mask k (n/2)

theorem read_broadcast {mask i : ℕ} (active : mask.testBit i=true) (k n : ℕ) (bound : n<2^k) :
    read (broadcast mask k n) i=n := by
  induction k generalizing n with
  | zero =>
    have h : n=0 := by simpa using bound
    simp [broadcast,read,h]
  | succ k ih =>
    have cap : n/2<2^k := by rw [pow_succ] at bound;omega
    simp only [broadcast,read,ih _ cap]
    split <;> simp [active] <;> omega

/-- All columns share the same wheel coordinates, shifted by a common multiple of thirty. -/
theorem translated (start i : ℕ) : Wheel30.value (8*start+i) = 30*start+Wheel30.value i := by
  unfold Wheel30.value
  rw [Nat.mul_add_div (by decide : 0<8), Nat.mul_add_mod]
  omega

def flags (width : ℕ) (a b : List ℕ) := (2^width-1) ^^^ composite a b

theorem covers {a b coords : List ℕ} {width start : ℕ}
    (ordinal : ∀ i<width,read coords i=Wheel30.value i)
    (bound : 30*start<2^48)
    (check : same (mul a b) (add coords (broadcast (2^width-1) 48 (30*start)) 0)=true)
    (i : ℕ) (h : i<width) (prime : (Wheel30.value (8*start+i)).Prime) :
    (flags width a b).testBit i=true := by
  have inside : (2^width-1).testBit i=true := by simp [Nat.testBit_two_pow_sub_one,h]
  have product := same_read check i
  rw [read_add,ordinal i h,read_broadcast inside _ _ bound] at product
  simp only [Nat.zero_testBit,Bool.toNat_false,Nat.add_zero] at product
  have val : read (mul a b) i=Wheel30.value (8*start+i) := by rw [translated,product,Nat.add_comm]
  have off : (composite a b).testBit i=false := by
    cases t : (composite a b).testBit i
    · rfl
    · exact False.elim (composite_sound a b i _ val t prime)
  simp [flags,Nat.testBit_xor,inside,off]

end FiroozCount.ParallelFactors
#print axioms FiroozCount.ParallelFactors.covers
