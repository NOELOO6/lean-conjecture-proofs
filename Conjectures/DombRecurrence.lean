import Conjectures.DombTelescoping

/-! A rational certificate telescopes each Domb summand to the same recurrence. -/
namespace DombTelescoping
open Finset

def mid (x : ℚ) := 2*(2*x-1)*(5*x*(x-1)+2)
def low (x : ℚ) := 64*(x-1)^3
def leftCert (x y : ℚ) :=
  y^3*(4*y^3-18*y^2*x+6*y^2+26*y*x^2-15*y*x-12*x^3+10*x^2)/(x^2*(2*(x-y)-1))
def rightCert (x y : ℚ) := -12*y^4*(3*x-2)/((y+x)*(y+x-1))
def lb (x y : ℚ) := (x-y)^3/(2*x^2*(2*(x-y)-1))
def ls (x y : ℚ) := (x-y)^3*(2*y+1)/((y+1)^3*(2*(x-y)-1))
def rb (x y : ℚ) := (x-2*y)/(4*(x+y))
def rs (x y : ℚ) := (2*y+1)*(x+y+1)*(x-2*y)*(x-2*y-1)/(8*(y+1)^4)

private theorem odd_den (n k : ℕ) : 2*((n:ℚ)-k)-1≠0 := by
  exact_mod_cast (show 2*((n:ℤ)-k)-1≠0 by omega)

private theorem lb_eq (n k : ℕ) : L n k=lb ((n:ℚ)+1) k*L (n+1) k := by
  have od := odd_den (n+1) k
  push_cast at od
  unfold lb
  have den : 2*((n:ℚ)+1)^2*(2*((n:ℚ)+1-k)-1)≠0 := mul_ne_zero (by positivity) od
  rw [div_mul_eq_mul_div,eq_div_iff den]
  linear_combination (norm := ring) L_back n k

private theorem ls_eq (n k : ℕ) : L n (k+1)=ls n k*L n k := by
  unfold ls
  rw [div_mul_eq_mul_div,eq_div_iff (mul_ne_zero (pow_ne_zero _ (by positivity)) (odd_den n k))]
  linear_combination (norm := ring) L_side n k

private theorem rb_eq (n k : ℕ) : R n k=rb ((n:ℚ)+1) k*R (n+1) k := by
  unfold rb
  rw [div_mul_eq_mul_div,eq_div_iff (by positivity)]
  linear_combination (norm := ring) R_back n k

private theorem rs_eq (n k : ℕ) : R n (k+1)=rs n k*R n k := by
  unfold rs
  rw [div_mul_eq_mul_div,eq_div_iff (by positivity)]
  linear_combination (norm := ring) R_side n k

set_option maxHeartbeats 1600000 in
private theorem left_identity (x y : ℚ) (hx : x≠0) (hx1 : x-1≠0) (hy : y+1≠0)
    (o : 2*(x-y)-1≠0) (p : 2*(x-y)-3≠0) :
    ls x y*leftCert x (y+1)-leftCert x y =
      x^3-mid x*lb x y+low x*lb (x-1) y*lb x y := by
  simp only [ls,leftCert,lb,mid,low]
  rw [show 2*(x-(y+1))-1=2*(x-y)-3 by ring,show 2*(x-1-y)-1=2*(x-y)-3 by ring]
  let a:=2*(x-y)-1
  let b:=2*(x-y)-3
  change _ / (_*a) * (_ / (_*b)) - _ / (_*a) =
    _ - _ * (_ / (_*a)) + _ * (_ / (_*b)) * (_ / (_*a))
  have ab : a*b≠0 := mul_ne_zero o p
  have ba : b*a≠0 := mul_ne_zero p o
  field_simp [hx,hx1,hy,show a≠0 from o,show b≠0 from p,ab,ba]
  dsimp [a,b]
  ring


set_option maxHeartbeats 1000000 in
private theorem right_identity (x y : ℚ) (p : x+y≠0) (q : x+y-1≠0)
    (r : x+y+1≠0) (hy : y+1≠0) :
    rs x y*rightCert x (y+1)-rightCert x y =
      x^3-mid x*rb x y+low x*rb (x-1) y*rb x y := by
  simp only [rs,rightCert,rb,mid,low]
  rw [show y+1+x=x+y+1 by ring,show x+y+1-1=x+y by ring,
      show y+x=x+y by ring,show x-1+y=x+y-1 by ring]
  field_simp [p,q,r,hy] <;> ring

def Step (T : ℕ → ℕ → ℚ) (C : ℚ → ℚ → ℚ) := ∀ n k : ℕ,
    ((n:ℚ)+2)^3*T (n+2) k-mid ((n:ℚ)+2)*T (n+1) k+low ((n:ℚ)+2)*T n k =
    C ((n:ℚ)+2) ((k:ℚ)+1)*T (n+2) (k+1)-C ((n:ℚ)+2) k*T (n+2) k

theorem stepL : Step L leftCert := by
  intro n k
  let x:ℚ:=(n:ℚ)+2
  have o : 2*(x-k)-1≠0 := by simpa [x] using odd_den (n+2) k
  have p : 2*(x-k)-3≠0 := by
    convert odd_den (n+1) k using 1 <;> push_cast <;> dsimp [x] <;> ring
  have h := left_identity x k (by dsimp [x]; positivity)
    (by dsimp [x]; linarith [show (0:ℚ)≤n by positivity]) (by positivity) o p
  have h1 : L (n+1) k=lb x k*L (n+2) k := by
    simpa [x,add_assoc,show (1:ℚ)+1=2 by norm_num] using lb_eq (n+1) k
  have h0 : L n k=lb (x-1) k*L (n+1) k := by
    rw [show x-1=(n:ℚ)+1 by dsimp [x];ring]; exact lb_eq n k
  have hS : L (n+2) (k+1)=ls x k*L (n+2) k := by simpa [x] using ls_eq (n+2) k
  change x^3*_ -mid x*_+low x*_=leftCert x _*_-leftCert x _*_
  rw [h0,h1,hS]
  linear_combination (norm := ring) -(L (n+2) k)*h

theorem stepR : Step R rightCert := by
  intro n k
  let x:ℚ:=(n:ℚ)+2
  have h := right_identity x k (by dsimp [x]; positivity)
    (by dsimp [x]; linarith [show (0:ℚ)≤n by positivity, show (0:ℚ)≤k by positivity])
    (by dsimp [x]; positivity) (by positivity)
  have h1 : R (n+1) k=rb x k*R (n+2) k := by
    simpa [x,add_assoc,show (1:ℚ)+1=2 by norm_num] using rb_eq (n+1) k
  have h0 : R n k=rb (x-1) k*R (n+1) k := by
    rw [show x-1=(n:ℚ)+1 by dsimp [x];ring]; exact rb_eq n k
  have hS : R (n+2) (k+1)=rs x k*R (n+2) k := by simpa [x] using rs_eq (n+2) k
  change x^3*_ -mid x*_+low x*_=rightCert x _*_-rightCert x _*_
  rw [h0,h1,hS]
  linear_combination (norm := ring) -(R (n+2) k)*h

def total (T : ℕ → ℕ → ℚ) (n : ℕ) := ∑ k ∈ range (n+1), T n k

theorem recurrence {T : ℕ → ℕ → ℚ} {C : ℚ → ℚ → ℚ} (step : Step T C)
    (support : ∀ n k, n<k → T n k=0) (edge : ∀ x, C x 0=0) (n : ℕ) :
    ((n:ℚ)+2)^3*total T (n+2)-mid ((n:ℚ)+2)*total T (n+1)+low ((n:ℚ)+2)*total T n=0 := by
  let x:ℚ:=(n:ℚ)+2
  let g (k:ℕ):=C x k*T (n+2) k
  have telescope (m:ℕ) : ∑ k ∈ range m, (g (k+1)-g k)=g m-g 0 := by
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ,ih];ring
  have s := Finset.sum_congr (s₁:=range (n+3)) rfl (fun k _ => step n k)
  have rhs : ∑ k ∈ range (n+3), (C x ((k:ℚ)+1)*T (n+2) (k+1)-C x k*T (n+2) k)=0 := by
    simpa [g,support (n+2) (n+3) (by omega),edge] using telescope (n+3)
  rw [rhs] at s
  simp only [sum_add_distrib,sum_sub_distrib,← mul_sum] at s
  have e1 : ∑ k ∈ range (n+3), T (n+1) k=total T (n+1) := by
    rw [sum_range_succ,support (n+1) (n+2) (by omega),add_zero];rfl
  have e0 : ∑ k ∈ range (n+3), T n k=total T n := by
    rw [sum_range_succ,sum_range_succ,support n (n+2) (by omega),support n (n+1) (by omega)]
    simp [total]
  rw [e1,e0] at s
  exact s

theorem totals_eq : ∀ n, total L n=total R n :=
  Nat.twoStepInduction (by norm_num [total,L,R,leftTerm,rightTerm,fac,Finset.sum_range_succ])
    (by norm_num [total,L,R,leftTerm,rightTerm,fac,Finset.sum_range_succ])
    (fun n a b => by
      have u:=recurrence stepL (fun n k h => by simp [L,show ¬k≤n by omega])
        (fun x => by simp [leftCert]) n
      have v:=recurrence stepR (fun n k h => by simp [R,show ¬2*k≤n by omega])
        (fun x => by simp [rightCert]) n
      rw [a,b] at u
      exact (mul_left_cancel₀ (show ((n:ℚ)+2)^3≠0 by positivity))
        (show ((n:ℚ)+2)^3*total L (n+2)=((n:ℚ)+2)^3*total R (n+2) by linarith))

#print axioms totals_eq
end DombTelescoping
