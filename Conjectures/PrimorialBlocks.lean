module

public import Conjectures.PrimorialDerivatives

/-! # Counting residues on a block of mixed-radix digits -/
@[expose] public section
namespace Conjectures.PrimorialDerivative
open Finset
noncomputable section

def width (i : ℕ) : ℕ → ℕ
  | 0 => 1
  | h+1 => primeAt i * width (i+1) h

theorem width_pos (i h : ℕ) : 0 < width i h := by
  induction h generalizing i with
  | zero => simp [width]
  | succ h ih => exact Nat.mul_pos (isPrime i).pos (ih _)

theorem score_split (i h t r : ℕ) (hr : r < width i h) :
    score i (width i h*t+r)=score i r+score (i+h) t := by
  induction h generalizing i t r with
  | zero =>
    have : r=0 := by simpa [width] using hr
    subst r;simp [width,show score i 0=0 by rw [score];simp]
  | succ h ih =>
    have hp := (isPrime i).pos
    have hdiv : r/primeAt i < width (i+1) h :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by simpa [width,mul_comm] using hr)
    rw [score_step i (width i (h+1)*t+r),score_step i r]
    simp only [width,Nat.mul_assoc,Nat.mul_add_mod,Nat.mul_add_div hp]
    rw [ih (i+1) t (r/primeAt i) hdiv]
    simp [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm,add_assoc]

theorem sum_blocks (f : ℕ → ℝ) (t w b : ℕ) :
    (∑ n∈range (b*w),f (t+n)) =
    ∑ c∈range b,∑ r∈range w,f (t+c*w+r) := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.succ_mul,sum_range_add,ih,sum_range_succ]
    simp [Nat.add_assoc]

def centered (x a : ZMod 3) : ℝ := if x=a then 2 else -1

theorem centered_abs (x a : ZMod 3) : |centered x a| ≤ 2 := by
  unfold centered;split <;> norm_num

private theorem triple (u v a : ZMod 3) (hu : u≠0) :
    centered v a+centered (v+u) a+centered (v+2*u) a=0 := by
  let c (x y : ZMod 3) : ℤ := if x=y then 2 else -1
  have e : ∀ u v a : ZMod 3, u≠0 → c v a+c (v+u) a+c (v+2*u) a=0 := by decide
  have e' := congrArg (Int.cast (R:=ℝ)) (e u v a hu)
  push_cast [c] at e'
  exact e'

theorem bounded_sum {m : ℕ} (f : ℕ → ℝ) (B : ℝ) (h : ∀ j < m, |f j| ≤ B) :
    |∑ j∈range m,f j| ≤ m*B := by
  calc
    _ ≤ ∑ j∈range m, |f j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j∈range m,B := sum_le_sum (fun j hj => h j (mem_range.mp hj))
    _ = _ := by simp

theorem radix_error (p : ℕ) (u v a : ZMod 3) (hu : u≠0) :
    |∑ d∈range p,centered (v+(d:ZMod 3)*u) a| ≤ 4 := by
  let f (d : ℕ) := centered (v+(d:ZMod 3)*u) a
  have e (b : ℕ) : ∑ r∈range 3,f (b*3+r)=0 := by
    simp [f,sum_range_succ,show (3:ZMod 3)=0 by decide,triple u v a hu]
  have b := sum_blocks f 0 3 (p/3)
  simp only [zero_add] at b
  simp only [e,sum_const_zero] at b
  change |∑ d∈range p,f d| ≤ 4
  conv_lhs => arg 1;rw [show p=p/3*3+p%3 by omega,sum_range_add,b,zero_add]
  have h := bounded_sum (m:=p%3) (fun j => f (p/3*3+j)) 2 (fun _ _ => centered_abs _ _)
  have hm : ((p%3:ℕ):ℝ) ≤ 2 := by exact_mod_cast (show p%3≤2 by omega)
  linarith

theorem full_error (i h c : ℕ) (hi : 2 ≤ i) (a : ZMod 3) :
    let w := width i h
    let p := primeAt (i+h)
    |∑ n∈range (p*w), centered (score i (c*(p*w)+n)) a| ≤ w*4 := by
  dsimp only
  let w := width i h
  let p := primeAt (i+h)
  have hp := (isPrime (i+h)).pos
  have hu := prime_unit (i:=i+h) (by omega)
  rw [sum_blocks (fun n => centered (score i n) a),sum_comm]
  apply bounded_sum
  intro r hr
  have transform (d : ℕ) (hd : d < p) :
      score i (c*(p*w)+d*w+r) =
      (score i r+score (i+h+1) c)+(d:ZMod 3)*(p:ZMod 3) := by
    rw [show c*(p*w)+d*w+r=w*(p*c+d)+r by ring,score_split _ _ _ _ hr,
      score_step (i+h) (p*c+d)]
    change _+((p:ZMod 3)*((p*c+d)%p:ℕ)+score (i+h+1) ((p*c+d)/p))=_
    rw [Nat.mul_add_mod,Nat.mod_eq_of_lt hd,Nat.mul_add_div hp,Nat.div_eq_of_lt hd]
    simp;ring
  convert radix_error p (p:ZMod 3) (score i r+score (i+h+1) c) a hu using 2
  apply sum_congr rfl
  intro d hd
  rw [transform d (mem_range.mp hd)]

end
end Conjectures.PrimorialDerivative
