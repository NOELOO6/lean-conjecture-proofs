module
public import FactorCapsuleSpec
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Tactic.Ring
@[expose] public section
namespace FiroozCapsule

/-- At position i, the list supplies the binary digits of one integer, least significant first. -/
def read : List ℕ → ℕ → ℕ
  | [], _ => 0
  | a::as, i => (a.testBit i).toNat + 2 * read as i

def digit (a b c : ℕ) := a ^^^ b ^^^ c
def carry (a b c : ℕ) := (a &&& b) ||| ((a ^^^ b) &&& c)

theorem adder (a b c i : ℕ) :
    ((digit a b c).testBit i).toNat + 2*((carry a b c).testBit i).toNat =
      (a.testBit i).toNat+(b.testBit i).toNat+(c.testBit i).toNat := by
  simp only [digit,carry,Nat.testBit_xor,Nat.testBit_and,Nat.testBit_or]
  cases a.testBit i <;> cases b.testBit i <;> cases c.testBit i <;> decide

def addOne (mask : ℕ) : List ℕ → List ℕ
  | [] => [mask]
  | a::as => (a ^^^ mask)::addOne (a &&& mask) as

theorem read_add_one (a : List ℕ) (c i : ℕ) :
    read (addOne c a) i=read a i+(c.testBit i).toNat := by
  induction a generalizing c with
  | nil => simp [read,addOne]
  | cons h t ih =>
    simp only [addOne,read,ih,Nat.testBit_xor,Nat.testBit_and]
    cases h.testBit i <;> cases c.testBit i <;> simp <;> omega

def add : List ℕ → List ℕ → ℕ → List ℕ
  | [], bs, c => addOne c bs
  | a::as, [], c => addOne c (a::as)
  | a::as, b::bs, c => digit a b c :: add as bs (carry a b c)

theorem read_add (xs ys : List ℕ) (c i : ℕ) :
    read (add xs ys c) i=read xs i+read ys i+(c.testBit i).toNat := by
  induction xs generalizing ys c with
  | nil => simp [add,read,read_add_one]
  | cons a as ih =>
    cases ys with
    | nil => simp [add,read_add_one,read]
    | cons b bs =>
      have h:=adder a b c i
      simp only [add,read,ih]
      omega

def select (a : ℕ) (bs : List ℕ) := bs.map (fun b=>a &&& b)

theorem read_select (a : ℕ) (bs : List ℕ) (i : ℕ) :
    read (select a bs) i=(a.testBit i).toNat * read bs i := by
  induction bs with
  | nil => simp [select,read]
  | cons b bs ih =>
    change ((a &&& b).testBit i).toNat+2*read (select a bs) i = _
    rw [ih,Nat.testBit_and,read]
    cases a.testBit i <;> simp

def mul : List ℕ → List ℕ → List ℕ
  | [], _ => []
  | a::as, bs => add (select a bs) (0 :: mul as bs) 0

theorem read_mul (xs ys : List ℕ) (i : ℕ) :
    read (mul xs ys) i=read xs i*read ys i := by
  induction xs with
  | nil => simp [mul,read]
  | cons a as ih => simp only [mul,read_add,read_select,read,Nat.zero_testBit,Bool.toNat_false,Nat.zero_add,Nat.add_zero,ih];ring

def anyBit : List ℕ → ℕ
  | [] => 0
  | a::as => a ||| anyBit as

theorem nonzero (xs : List ℕ) (i : ℕ) : (anyBit xs).testBit i ↔ 0<read xs i := by
  induction xs with
  | nil => simp [anyBit,read]
  | cons a as ih =>
    simp only [anyBit,Nat.testBit_or,Bool.or_eq_true,ih,read]
    cases a.testBit i <;> simp <;> omega

def high (xs : List ℕ) := anyBit xs.tail

theorem high_spec (xs : List ℕ) (i : ℕ) : (high xs).testBit i ↔ 1<read xs i := by
  cases xs with
  | nil => simp [high,anyBit,read]
  | cons a as =>
    simp only [high,List.tail_cons,nonzero,read]
    cases a.testBit i <;> simp <;> omega

/-- A column whose two hinted factors exceed one represents a composite integer. -/
def composite (a b : List ℕ) := high a &&& high b

theorem composite_sound (a b : List ℕ) (i n : ℕ)
    (value : read (mul a b) i=n) (masked : (composite a b).testBit i) : ¬n.Prime := by
  have factors := (Bool.and_eq_true_iff.mp (by simpa only [composite,Nat.testBit_and] using masked))
  have ha := (high_spec a i).mp factors.1
  have hb := (high_spec b i).mp factors.2
  rw [←value,read_mul]
  exact Nat.not_prime_mul (by omega) (by omega)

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

def flags (width : ℕ) (a b : List ℕ) := (2^width-1) ^^^ composite a b

theorem covers {a b coords : List ℕ} {width start : ℕ}
    (ordinal : ∀ i<width,read coords i=wheel i)
    (bound : 30*start<2^48)
    (check : same (mul a b) (add coords (broadcast (2^width-1) 48 (30*start)) 0)=true)
     : Covers start width (flags width a b) := by
  intro i h prime
  have inside : (2^width-1).testBit i=true := by simp [Nat.testBit_two_pow_sub_one,h]
  have product := same_read check i
  rw [read_add,ordinal i h,read_broadcast inside _ _ bound] at product
  simp only [Nat.zero_testBit,Bool.toNat_false,Nat.add_zero] at product
  have val : read (mul a b) i=30*start+wheel i := by rw [product,Nat.add_comm]
  have off : (composite a b).testBit i=false := by
    cases t : (composite a b).testBit i
    · rfl
    · exact False.elim (composite_sound a b i _ val t prime)
  simp [flags,Nat.testBit_xor,inside,off]


end FiroozCapsule
#print axioms FiroozCapsule.covers
