module

public import Conjectures.StirlingComplement
public import Conjectures.FallingVandermonde
public import Conjectures.RectangularCauchyBinet

/-! The finite difference matrix factors through the evaluation nodes
1,…,n+m. Both selected minors are explicit Vandermonde determinants. -/

@[expose] public section
namespace Conjectures.StirlingMinors
open Finset Matrix Classical
noncomputable section

def powerMatrix (n k m : ℕ) : Matrix (Fin m) (Fin (n+m)) ℚ :=
  of fun i t => ((t.val+1:ℕ):ℚ)^(n+k+i.val+1)

def differenceMatrix (n m : ℕ) : Matrix (Fin (n+m)) (Fin m) ℚ :=
  of fun t j => diffWeight (n+j.val+1) (t.val+1)/((n+j.val+1).factorial:ℚ)

theorem second_factor (n k m : ℕ) :
    square m (fun i j => secondBlock n (k+i) j)=powerMatrix n k m*differenceMatrix n m := by
  ext i j
  let h:=n+j.val+1
  let r:=n+k+i.val+1
  let f (s : ℕ) := diffWeight h s*(s:ℚ)^r
  have hl : h ≤ n+m := by dsimp [h];have:=j.isLt;omega
  have zero : f 0=0 := by simp [f,r]
  have add : (∑ s∈range (n+m+1),f s)=∑ s∈range (h+1),f s := by
    apply (sum_subset (range_mono (by omega)) (fun s _ hs => ?_)).symm
    have lt : h<s := by simp only [mem_range,not_lt] at hs;omega
    simp [f,diffWeight,Nat.choose_eq_zero_of_lt lt]
  rw [sum_range_succ',zero,add_zero] at add
  rw [mul_apply]
  simp only [square,of_apply,secondBlock,powerMatrix,differenceMatrix,second]
  rw [show n+(k+i.val)+1=n+k+i.val+1 by omega]
  change (∑ s∈range (h+1),f s)/(h.factorial:ℚ)=
    ∑ t : Fin (n+m),((t.val+1:ℕ):ℚ)^r*(diffWeight h (t.val+1)/(h.factorial:ℚ))
  rw [←add,sum_div,Fin.sum_univ_eq_sum_range (fun t => ((t+1:ℕ):ℚ)^r*(diffWeight h (t+1)/(h.factorial:ℚ))) (n+m)]
  apply sum_congr rfl;intro s _;dsimp [f];ring

theorem power_minor (n k m : ℕ) (e : Fin m → Fin (n+m)) :
    ((powerMatrix n k m).submatrix id e).det=
      (∏ i : Fin m,((e i).val+1:ℚ)^(n+k+1))*delta (fun i => (e i).val+1) := by
  let s (i : Fin m) : ℚ := (e i).val+1
  have eq : (powerMatrix n k m).submatrix id e=of (fun i j : Fin m =>
      s j^(n+k+1)*(vandermonde s).transpose i j) := by
    ext i j
    simp only [powerMatrix,submatrix_apply,id_eq,of_apply,s,Nat.cast_add,Nat.cast_one,transpose_apply,vandermonde_apply]
    rw [←pow_add];congr 1;omega
  rw [eq,det_mul_row,det_transpose,det_vandermonde]
  rfl

theorem parity_shift (h s : ℕ) (lt : s≤h) :
    (-1:ℚ)^(h-s)=(-1:ℚ)^h*(-1:ℚ)^s := by
  nth_rw 2 [← Nat.sub_add_cancel lt]
  rw [pow_add,mul_assoc,←mul_pow];simp

theorem difference_entry {L h s : ℕ} (hh : h≤L) (hs : s≤L) :
    diffWeight h s/(h.factorial:ℚ) =
      ((-1:ℚ)^s/((s.factorial:ℚ)*(L-s).factorial))*
      ((-1:ℚ)^h*((L-s).descFactorial (L-h):ℚ)) := by
  by_cases sh : s≤h
  · have fst : (h.choose s:ℚ)*s.factorial*(h-s).factorial=h.factorial := by
      exact_mod_cast Nat.choose_mul_factorial_mul_factorial sh
    have d : L-h≤L-s := by omega
    have snd : ((h-s).factorial:ℚ)*(L-s).descFactorial (L-h)=(L-s).factorial := by
      have e:=Nat.factorial_mul_descFactorial d
      rw [show L-s-(L-h)=h-s by omega] at e
      exact_mod_cast e
    rw [diffWeight,parity_shift h s sh]
    field_simp
    linear_combination -(h.choose s:ℚ)*(s.factorial:ℚ)*snd
      + ((L-s).descFactorial (L-h):ℚ)*fst
  · have gt : L-s<L-h := by omega
    simp [diffWeight,Nat.choose_eq_zero_of_lt (lt_of_not_ge sh),Nat.descFactorial_eq_zero_iff_lt.mpr gt]

theorem difference_minor (n m : ℕ) (e : Fin m → Fin (n+m)) :
    ((differenceMatrix n m).submatrix e id).det=
      (∏ i : Fin m,(-1:ℚ)^((e i).val+1)/((((e i).val+1).factorial:ℚ)*(n+m-((e i).val+1)).factorial))*
      (∏ j : Fin m,(-1:ℚ)^(n+j.val+1))*delta (fun i => (e i).val+1) := by
  let L:=n+m
  let s (i : Fin m):ℕ:=(e i).val+1
  let t (i : Fin m):ℕ:=L-s i
  let h (j : Fin m):ℕ:=n+j.val+1
  let v (i : Fin m):ℚ:=(-1:ℚ)^(s i)/((s i).factorial*(t i).factorial:ℚ)
  let w (j : Fin m):ℚ:=(-1:ℚ)^(h j)
  have hs (i) : s i≤L := (e i).isLt
  have hh (j) : h j≤L := by dsimp [h,L];have:=j.isLt;omega
  let B : Matrix (Fin m) (Fin m) ℚ := of fun i j => w j*fallingMatrix t i j
  have eq : (differenceMatrix n m).submatrix e id=of (fun i j => v i*B i j) := by
    ext i j
    have z:=difference_entry (hh j) (hs i)
    have je : L-h j=j.rev.val := by simp [L,h,Fin.val_rev];omega
    rw [je] at z
    exact z
  rw [eq,det_mul_column]
  change (∏ i,v i)*(of (fun i j : Fin m => w j * fallingMatrix t i j)).det=_
  rw [det_mul_row,complement_falling_det s hs]
  simp only [s,v,t,L,w,h,Nat.cast_add,Nat.cast_one]
  ring

end
end Conjectures.StirlingMinors
