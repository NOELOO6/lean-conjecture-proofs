module
public import Mathlib.RingTheory.PowerSeries.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.GCongr
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic
public import Mathlib.NumberTheory.ZetaValues
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Cubic-partition cutoff asymptotics for OEIS A391794

Alejandro Radišić proposed the sequence and its two asymptotic conjectures.
The registered statement is by @rantech-za. Its sequence definitions
and final statement appear in `cutoff_of_mauth`.

The sole analytic input to that theorem is Lukas Mauth's two-term expansion
of the cubic partition function, as given in the proof of Corollary 3.3
of *Exact formula for cubic partitions* (https://doi.org/10.1007/s11139-024-00871-0).
See also Mauth's correction (https://doi.org/10.1007/s11139-025-01060-3),
which acknowledges Václav Kotěšovec. The hypothesis `MauthExpansion`
states the expansion explicitly. The formal proof below derives the cutoff
estimates from it, including the signed finite-product identity, the
coefficient bounds, and the transfer through both finite differences.
-/

@[expose] public section

namespace A391794
noncomputable section

def geom (m : ℕ) : PowerSeries ℤ := PowerSeries.mk fun n => if m ∣ n then 1 else 0

def ordPart (n : ℕ) : ℤ := PowerSeries.coeff n (∏ k ∈ Finset.range n, geom (k+1))

def FitsA (a : ℕ → ℤ) : Prop := ∀ n : ℕ, ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
  PowerSeries.coeff n (∑ k ∈ Finset.range (2*M+1),
    (-1 : PowerSeries ℤ)^k * ∏ j ∈ Finset.range k,(geom (j+2)*geom (2*j+2))) = a n

def FitsB (b : ℕ → ℤ) : Prop := ∀ n : ℕ,
  b n = PowerSeries.coeff n (∏ k ∈ Finset.range n,(geom (k+1)*geom (2*k+2)))

/-- The integer bound from a largest-part injection and a signed parity count. -/
def PairBound : Prop := ∀ a b : ℕ → ℤ, FitsA a → FitsB b → ∀ n : ℕ, 2 ≤ n →
  |2*a n-(b n-b (n-1))| ≤ 2*|b n-2*b (n-1)+b (n-2)| + 16*(ordPart n+1)

end
end A391794

namespace A391794
open PowerSeries Finset
noncomputable section

abbrev Series := PowerSeries ℤ
def P (k : ℕ) : Series := ∏ j ∈ range k, geom (j+1)
def Sp (k : ℕ) : Series := ∏ j ∈ range k, geom (2*j+2)
def Ord (k : ℕ) : Series := ∏ j ∈ range k, geom (j+2)

@[simp] theorem P_zero : P 0 = 1 := by simp [P]
@[simp] theorem Sp_zero : Sp 0 = 1 := by simp [Sp]
@[simp] theorem Ord_zero : Ord 0 = 1 := by simp [Ord]
theorem P_succ (k : ℕ) : P (k+1) = P k * geom (k+1) := prod_range_succ _ _
theorem Sp_succ (k : ℕ) : Sp (k+1) = Sp k * geom (2*k+2) := prod_range_succ _ _
theorem Ord_succ (k : ℕ) : Ord (k+1) = Ord k * geom (k+2) := prod_range_succ _ _
theorem geom_inv {m : ℕ} (hm : 0 < m) : (1-X^m)*geom m = 1 := by
  ext n
  rw [sub_mul,one_mul,map_sub,coeff_X_pow_mul',coeff_one]
  simp only [geom,coeff_mk]
  by_cases h : m ≤ n
  · have : n≠0 := by omega
    have eq : m ∣ n-m ↔ m ∣ n := ⟨fun hd => Nat.sub_add_cancel h ▸ Nat.dvd_add hd (dvd_refl m), fun hd=>Nat.dvd_sub hd (dvd_refl m)⟩
    simp only [if_pos h,if_neg this,eq,sub_self]
  · by_cases hn : n=0
    · simp [hn,hm.ne']
    · have nd : ¬ m ∣ n := fun hd => h (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd)
      simp [h,nd,hn]

theorem Ord_eq (k : ℕ) : Ord k = (1-X)*P (k+1) := by
  induction k with
  | zero => simpa [P_succ] using (geom_inv (m:=1) (by decide)).symm
  | succ k ih => rw [Ord_succ,P_succ (k+1),ih,mul_assoc]

theorem P_double (k : ℕ) : P (2*k) = (∏ j ∈ range k, geom (2*j+1)) * Sp k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show 2*(k+1)=(2*k+1)+1 by omega,P_succ,P_succ,ih,prod_range_succ,Sp_succ]
    ring

def cutIdeal (N : ℕ) : Ideal Series := Ideal.span {X^(N+1)}
abbrev Cut (N : ℕ) := Series ⧸ cutIdeal N
def proj (N : ℕ) : Series →+* Cut N := Ideal.Quotient.mk _
theorem coeff_of_proj {N n : ℕ} (hn : n ≤ N) {f g : Series} (h : proj N f = proj N g) :
    coeff n f = coeff n g := by
  have hd := (Ideal.Quotient.eq.mp h)
  have hv := X_pow_dvd_iff.mp (Ideal.mem_span_singleton.mp hd) n (by omega : n<N+1)
  simpa [map_sub,sub_eq_zero] using hv

theorem high_zero (N m : ℕ) (hm : N < m) : (proj N X)^m = 0 := by
  rw [←map_pow]
  apply Ideal.Quotient.eq_zero_iff_mem.mpr
  apply Ideal.mem_span_singleton.mpr
  exact pow_dvd_pow _ hm

theorem high_geom (N m : ℕ) (hm : N < m) : proj N (geom m) = 1 := by
  have h := congrArg (proj N) (geom_inv (by omega : 0<m))
  simpa [map_mul,map_sub,map_pow,high_zero N m hm] using h

theorem P_stable (N k : ℕ) (h : N ≤ k) : proj N (P k) = proj N (P N) := by
  induction k,h using Nat.le_induction with
  | base => rfl
  | succ k h ih => rw [P_succ,map_mul,ih,high_geom N _ (by omega),mul_one]

theorem Sp_stable (N k : ℕ) (h : N ≤ k) : proj N (Sp k) = proj N (Sp N) := by
  induction k,h using Nat.le_induction with
  | base => rfl
  | succ k h ih => rw [Sp_succ,map_mul,ih,high_geom N _ (by omega),mul_one]

def Maj (f g : Series) : Prop := ∀ n, |coeff n f| ≤ coeff n g
namespace Maj
theorem self_of_nonneg {f : Series} (h : ∀ n, 0 ≤ coeff n f) : Maj f f :=
  fun n=>by simp [abs_of_nonneg (h n)]
theorem nonneg {f g : Series} (H : Maj f g) (n : ℕ) : 0 ≤ coeff n g := (abs_nonneg _).trans (H n)
theorem trans {f g h : Series} (F : Maj f g) (G : Maj g h) : Maj f h :=
  fun n=>(F n).trans ((le_abs_self _).trans (G n))
theorem add {f g f' g' : Series} (F : Maj f g) (G : Maj f' g') : Maj (f+f') (g+g') := by
  intro n;rw [map_add,map_add];exact (abs_add_le ..).trans (add_le_add (F _) (G _))
theorem sub {f g f' g' : Series} (F : Maj f g) (G : Maj f' g') : Maj (f-f') (g+g') := by
  intro n;rw [map_sub,map_add];exact (abs_sub ..).trans (add_le_add (F _) (G _))
theorem mul {f g f' g' : Series} (F : Maj f g) (G : Maj f' g') : Maj (f*f') (g*g') := by
  intro n;rw [coeff_mul,coeff_mul]
  apply (Finset.abs_sum_le_sum_abs ..).trans
  apply Finset.sum_le_sum
  intro t _
  rw [abs_mul]
  exact mul_le_mul (F t.1) (G t.2) (abs_nonneg _) (F.nonneg _)
theorem one : Maj 1 1 := self_of_nonneg (by intro n;simp [coeff_one];split <;> decide)
theorem prod {ι : Type*} (s : Finset ι) {f g : ι→Series} (h : ∀ i ∈ s, Maj (f i) (g i)) :
    Maj (∏ i ∈ s,f i) (∏ i ∈ s,g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using one
  | insert i s hi ih =>
    rw [Finset.prod_insert hi,Finset.prod_insert hi]
    exact (h i (by simp)).mul (ih (fun j hj=>h j (by simp [hj])))
end Maj

theorem geom_pos (m : ℕ) : Maj (geom m) (geom m) := by
  apply Maj.self_of_nonneg;intro n;simp [geom];split <;> decide
theorem P_pos (k : ℕ) : Maj (P k) (P k) := Maj.prod _ (fun i _=>geom_pos _)
theorem Sp_pos (k : ℕ) : Maj (Sp k) (Sp k) := Maj.prod _ (fun i _=>geom_pos _)
theorem Ord_pos (k : ℕ) : Maj (Ord k) (Ord k) := Maj.prod _ (fun i _=>geom_pos _)
theorem ordPart_mono : Monotone ordPart := by
  apply monotone_nat_of_le_succ
  intro n
  have h := (Ord_pos n).nonneg (n+1)
  rw [Ord_eq,sub_mul,one_mul,map_sub] at h
  have x : coeff (n+1) (X * P (n+1)) = coeff n (P (n+1)) := by
    simpa using coeff_X_pow_mul (P (n+1)) 1 n
  rw [x,coeff_of_proj (N:=n) le_rfl (P_stable n (n+1) (by omega))] at h
  exact sub_nonneg.mp h
end
end A391794

open Finset
namespace A391794.SignedAlgebra
variable {R : Type*} [CommRing R]

def hsum (x : R) (p : ℕ → R) (m j : ℕ) : R :=
  ∑ i ∈ range (m+1), (-1:R)^i * x^(j*i) * p i

theorem hstep (x : R) (p : ℕ → R) (hp : ∀ i, (1-x^(i+1))*p (i+1)=p i)
    (m j : ℕ) :
    (1+x^j)*hsum x p m j =
      hsum x p m (j+1) + (-1:R)^m*x^(j*(m+1))*p m := by
  induction m with
  | zero => simp [hsum]; ring
  | succ m ih =>
    have add (s : ℕ) : hsum x p (m+1) s = hsum x p m s +
        (-1:R)^(m+1)*x^(s*(m+1))*p (m+1) := sum_range_succ _ _
    rw [add,add,mul_add,ih]
    rw [show (j+1)*(m+1)=j*(m+1)+(m+1) by ring, pow_add x]
    rw [show j*(m+1+1)=j*(m+1)+j by ring, pow_add x (j*(m+1)) j]
    rw [pow_succ (-1:R) m,←hp m]
    ring

theorem htel (x : R) (p : ℕ → R) (hp : ∀ i, (1-x^(i+1))*p (i+1)=p i)
    (N : ℕ) (nil : ∀ m, N<m → x^m=0) (t : ℕ) :
    (∏ j ∈ range t, (1+x^(j+1)))*hsum x p N 1 = hsum x p N (t+1) := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [prod_range_succ,mul_right_comm,ih,mul_comm]
    have a:=hstep x p hp N (t+1)
    simpa [nil ((t+1)*(N+1)) (by nlinarith only [Nat.zero_le (t*N),Nat.zero_le t])] using a

theorem hlast (x : R) (p : ℕ → R) (h0 : p 0=1) (N : ℕ)
    (nil : ∀ m, N<m → x^m=0) : hsum x p N (N+1)=1 := by
  unfold hsum
  rw [sum_eq_single 0]
  · simp [h0]
  · intro b hb hn
    obtain ⟨t,rfl⟩:=Nat.exists_eq_succ_of_ne_zero hn
    rw [nil ((N+1)*(t+1)) (by nlinarith only [Nat.zero_le (N*t),Nat.zero_le t])]
    simp
  · simp

theorem prod_split (f : ℕ → R) (N : ℕ) :
    (∏ j ∈ range (2*N), f (j+1)) =
      (∏ j ∈ range N, f (2*j+1)) * (∏ j ∈ range N, f (2*j+2)) := by
  induction N with
  | zero => simp
  | succ m ih =>
    rw [show 2*(m+1)=2*m+1+1 by omega,prod_range_succ,prod_range_succ,ih,prod_range_succ,prod_range_succ]
    ring

theorem inverse_odd (x : R) (p : ℕ → R) (hp : ∀ i, (1-x^(i+1))*p (i+1)=p i)
    (h0 : p 0=1) (N : ℕ) (nil : ∀ m, N<m → x^m=0) :
    hsum x p N 1 = ∏ j ∈ range N, (1-x^(2*j+1)) := by
  let A := ∏ j ∈ range N, (1+x^(j+1))
  let D := ∏ j ∈ range N, (1-x^(j+1))
  let V := ∏ j ∈ range N, (1-x^(2*j+2))
  let O := ∏ j ∈ range N, (1-x^(2*j+1))
  have hH : A*hsum x p N 1=1 := (htel x p hp N nil N).trans (hlast x p h0 N nil)
  have cancel (K : ℕ) : (∏ j ∈ range K, (1-x^(j+1))) * p K = 1 := by
    induction K with
    | zero => simp [h0]
    | succ k ih => rw [prod_range_succ,mul_assoc,hp];exact ih
  have hD : D * p N = 1 := cancel N
  have hV : A*D=V := by
    dsimp [A,D,V]
    rw [←prod_mul_distrib]
    apply prod_congr rfl
    intro j hj
    rw [show 2*j+2=(j+1)+(j+1) by omega,pow_add]
    ring
  have hOD : O*V=D := by
    change (∏ j ∈ range N, (1-x^(2*j+1))) * (∏ j ∈ range N, (1-x^(2*j+2))) = D
    rw [←prod_split (fun j=>1-x^j) N,show 2*N=N+N by omega,prod_range_add]
    have tail : (∏ i ∈ range N, (1-x^(N+i+1)))=1 := by
      apply prod_eq_one
      intro i hi
      rw [nil _ (by omega),sub_zero]
    rw [tail,mul_one]
  have hA : O*A=1 := by
    calc O*A = (O*A)*(D*p N) := by rw [hD,mul_one]
         _ = (O*(A*D))*p N := by ring
         _ = 1 := by rw [hV,hOD,hD]
  calc hsum x p N 1 = (O*A)*hsum x p N 1 := by rw [hA,one_mul]
       _ = O := by rw [mul_assoc,hH,mul_one]

end A391794.SignedAlgebra

namespace A391794
open Finset PowerSeries
noncomputable section

def signedSum (N : ℕ) : Series :=
  ∑ m ∈ range (N+1), (-1:Series)^m * X^m * P m

def oddProduct (N : ℕ) : Series := ∏ j ∈ range N, (1-X^(2*j+1))

theorem signed_identity (N : ℕ) : proj N (signedSum N) = proj N (oddProduct N) := by
  have step (i : ℕ) : (1-(proj N X)^(i+1)) * proj N (P (i+1)) = proj N (P i) := by
    have h : (1-(X:Series)^(i+1))*P (i+1) = P i := by
      rw [P_succ,mul_left_comm,geom_inv (Nat.succ_pos i),mul_one]
    simpa only [map_mul,map_sub,map_one,map_pow] using congrArg (proj N) h
  have a := SignedAlgebra.inverse_odd (proj N X) (fun i=>proj N (P i)) step
    (by simp) N (high_zero N)
  simpa [signedSum,oddProduct,SignedAlgebra.hsum] using a

theorem odd_factor_majorant {m : ℕ} (hm : 0<m) : Maj (1-X^m) (geom m) := by
  intro n
  rw [map_sub,coeff_one,coeff_X_pow]
  simp only [geom,coeff_mk]
  by_cases h : n=0
  · subst n; simp [hm.ne,hm.ne']
  · by_cases e : n=m
    · subst n; simp [hm.ne,hm.ne']
    · simp [h,e]
      split <;> decide

theorem signed_majorant (N : ℕ) : Maj (oddProduct N*Sp N) (P (2*N)) := by
  rw [P_double]
  exact (Maj.prod (range N) (fun j _=>odd_factor_majorant (m:=2*j+1) (by omega))).mul (Sp_pos N)

theorem signed_mass (N n : ℕ) (hn : n≤N) :
    |coeff n (Sp N * signedSum N)| ≤ ordPart n := by
  have h := signed_identity N
  have c : coeff n (Sp N * signedSum N)=coeff n (oddProduct N*Sp N) := by
    apply coeff_of_proj hn
    rw [map_mul,map_mul,h,mul_comm]
  rw [c]
  have B:=signed_majorant N n
  have V:=coeff_of_proj (N:=n) le_rfl (P_stable n (2*N) (by omega))
  rwa [V] at B

theorem signed_bound (N n : ℕ) (hn : n≤N) :
    |coeff n (Sp N * (1-X:Series) * (∑ m ∈ range (N+1),(-1:Series)^m*X^m*P m))| ≤ 2*ordPart n := by
  change |coeff n (Sp N * (1-X) * signedSum N)| ≤ _
  set F := Sp N * signedSum N
  have eq : Sp N * (1-X) * signedSum N = F-X^1*F := by dsimp [F];ring
  rw [eq,map_sub,coeff_X_pow_mul']
  have A := signed_mass N n hn
  change |coeff n F| ≤ ordPart n at A
  by_cases pos : 1≤n
  · rw [if_pos pos]
    have B:=signed_mass N (n-1) (by omega)
    change |coeff (n-1) F| ≤ ordPart (n-1) at B
    have C:=ordPart_mono (Nat.sub_le n 1)
    have T:=abs_sub (coeff n F) (coeff (n-1) F)
    omega
  · rw [if_neg pos,sub_zero]
    have B := abs_nonneg (coeff n F)
    omega

end
end A391794

namespace A391794
open PowerSeries Finset
noncomputable section

theorem Xpos (k : ℕ) : Maj (X^k) (X^k) := by
  apply Maj.self_of_nonneg;intro n;rw [coeff_X_pow];split <;> decide

theorem Maj.sign {f g : Series} (h : Maj f g) (k : ℕ) : Maj ((-1:Series)^k*f) g := by
  rcases Nat.even_or_odd k with e|o
  · simpa only [e.neg_one_pow,one_mul] using h
  · intro n;simpa only [o.neg_one_pow,neg_one_mul,map_neg,abs_neg] using h n

theorem Maj.add_right_pos {f g r : Series} (h : Maj f g) (hr : Maj r r) : Maj f (g+r) := by
  intro n;rw [map_add];linarith [h n,hr.nonneg n]

theorem geom_inc {m : ℕ} (hm : 0 < m) : geom m = 1+X^m*geom m := by
  linear_combination geom_inv hm

theorem Ord_inc (k : ℕ) : Ord (k+1) = Ord k + X^(k+2)*Ord (k+1) := by
  rw [Ord_succ]
  linear_combination (Ord k) * geom_inv (by omega : 0<k+2)
theorem Sp_inc (k : ℕ) : Sp (k+1) = Sp k + X^(2*k+2)*Sp (k+1) := by
  rw [Sp_succ]
  linear_combination (Sp k) * geom_inv (by omega : 0<2*k+2)

theorem Sp_le (k K : ℕ) (h : k ≤ K) : Maj (Sp k) (Sp K) := by
  induction K,h using Nat.le_induction with
  | base => exact Sp_pos _
  | succ l h ih =>
    rw [Sp_inc]
    exact ih.add_right_pos ((Xpos _).mul (Sp_pos _))

def alt (f : ℕ → Series) : ℕ → Series
  | 0 => f 0
  | k+1 => alt f k + (-1:Series)^(k+1)*(f (k+1)-f k)
theorem alt_twice (f : ℕ → Series) (k : ℕ) :
    alt f k = 2 * (∑ j ∈ range (k+1), (-1:Series)^j * f j) - (-1:Series)^k*f k := by
  induction k with
  | zero => simp [alt];ring
  | succ k ih => rw [alt,ih,sum_range_succ _ (k+1),pow_succ];ring

theorem alt_ord_le (k : ℕ) : Maj (alt Ord k) (Ord k) := by
  induction k with
  | zero => exact Ord_pos 0
  | succ k ih =>
    have d : Ord (k+1)-Ord k=X^(k+2)*Ord (k+1) := by linear_combination Ord_inc k
    rw [alt,d]
    conv_rhs => rw [Ord_inc]
    exact ih.add (((Xpos _).mul (Ord_pos _)).sign _)

def U (k : ℕ) : Series := Ord k * Sp k
def exceptions (k : ℕ) : Series := ∑ j ∈ range k, X^(2*j+2)*Ord j
def err (k : ℕ) : Series := alt U k - alt Ord k * Sp k

theorem err_next (k : ℕ) :
    err (k+1)=err k+((-1:Series)^(k+1)*Ord k-alt Ord k)*(X^(2*k+2)*Sp (k+1)) := by
  unfold err
  rw [alt,alt]
  unfold U
  linear_combination ((-1:Series)^(k+1)*Ord k-alt Ord k) * Sp_inc k

theorem err_major (K k : ℕ) (hk : k ≤ K) :
    Maj (err k) (exceptions k * Sp K + exceptions k * Sp K) := by
  induction k with
  | zero =>
    have z : err 0=0 := by simp [err,alt,U]
    rw [z];simp only [exceptions,range_zero,sum_empty,zero_mul,add_zero]
    exact Maj.self_of_nonneg (by simp)
  | succ k ih =>
    have d := (((Ord_pos k).sign (k+1)).sub (alt_ord_le k)).mul ((Xpos (2*k+2)).mul (Sp_le _ K hk))
    have h := (ih (by omega)).add d
    rw [err_next]
    convert h using 1
    rw [exceptions,sum_range_succ]
    dsimp [exceptions]
    ring

theorem P_back (k : ℕ) : (1-X^(k+1))*P (k+1)=P k := by
  rw [P_succ,mul_left_comm,geom_inv (by omega : 0<k+1),mul_one]
theorem exceptions_closed (k : ℕ) :
    exceptions k=(1-X)^2*P k-(1-X)+(1-X)*X^(k+1)*P k := by
  induction k with
  | zero => simp [exceptions];ring
  | succ k ih =>
    rw [exceptions,sum_range_succ]
    change exceptions k+_ = _
    rw [ih,←P_back k,Ord_eq]
    rw [show 2*k+2=(k+1)+(k+1) by omega,pow_add,pow_succ X (k+1)]
    ring

theorem alt_ord_closed (k : ℕ) :
    alt Ord k=2*(1-X) - (1-X)*(∑ m ∈ range (k+2),(-1:Series)^m*X^m*P m) := by
  induction k with
  | zero =>
    simp [alt,sum_range_succ,P_succ]
    linear_combination -X * geom_inv (m:=1) (by decide)
  | succ k ih =>
    rw [alt,ih,sum_range_succ _ (k+2)]
    have d : Ord (k+1)-Ord k=X^(k+2)*Ord (k+1) := by linear_combination Ord_inc k
    rw [d,Ord_eq,pow_succ (-1:Series) (k+1)]
    ring
end
end A391794

namespace A391794
open PowerSeries Finset
noncomputable section

theorem sp_mass (k n : ℕ) (hn : n≤k) : coeff n (Sp k) ≤ ordPart n := by
  have one_geom (m : ℕ) : Maj 1 (geom m) := by
    intro t;rw [coeff_one];by_cases h : t=0
    · simp [h,geom]
    · simpa [h] using (geom_pos m).nonneg t
  have E : Maj 1 (∏ i ∈ range k,geom (2*i+1)) := by
    simpa using Maj.prod (f:=fun _ : ℕ => (1:Series)) (range k) (fun i _=>one_geom (2*i+1))
  have H := (E.mul (Sp_pos k)) n
  rw [one_mul,←P_double] at H
  have eq := coeff_of_proj (N:=n) le_rfl (P_stable n (2*k) (by omega))
  exact (le_abs_self _).trans (H.trans_eq eq)

theorem sp_difference (k n : ℕ) (hn : n≤k) :
    |coeff n ((1-X)*Sp k)| ≤ 2*ordPart n := by
  rw [show (1-X)*Sp k=Sp k-X^1*Sp k by ring,map_sub,coeff_X_pow_mul']
  have A:=sp_mass k n hn
  have p := (Sp_pos k).nonneg n
  by_cases h : 1≤n
  · have B:=sp_mass k (n-1) (by omega)
    have q:=(Sp_pos k).nonneg (n-1)
    have C:=ordPart_mono (Nat.sub_le n 1)
    rw [if_pos h,abs_le];omega
  · rw [if_neg h,sub_zero,abs_of_nonneg p];omega

theorem b_mass {b : ℕ→ℤ} (h : FitsB b) (k n : ℕ) (hn : n≤k) :
    coeff n (P k * Sp k) = b n := by
  have e : proj n (P k * Sp k) = proj n (P n * Sp n) := by
    rw [map_mul,map_mul,P_stable n k hn,Sp_stable n k hn]
  rw [coeff_of_proj le_rfl e,h]
  simp [P,Sp,prod_mul_distrib]

theorem b_diff {b : ℕ→ℤ} (h : FitsB b) (k n : ℕ) (hn : 1≤n) (hk : n≤k) :
    coeff n ((1-X)*(P k*Sp k))=b n-b (n-1) := by
  rw [show (1-X)*(P k*Sp k)=P k*Sp k-X^1*(P k*Sp k) by ring,map_sub,coeff_X_pow_mul',if_pos hn,
    b_mass h k n hk,b_mass h k (n-1) (by omega)]

theorem b_second {b : ℕ→ℤ} (h : FitsB b) (k n : ℕ) (hn : 2≤n) (hk : n≤k) :
    coeff n ((1-X)^2*(P k*Sp k)) = b n-2*b (n-1)+b (n-2) := by
  let f := P k * Sp k
  have e : (1-X)^2*f=f-(X^1*f+X^1*f)+X^2*f := by ring
  change coeff n ((1-X)^2*f)=_
  rw [e,map_add,map_sub,map_add,coeff_X_pow_mul',coeff_X_pow_mul',if_pos (by omega : 1≤n),if_pos hn]
  dsimp [f]
  rw [b_mass h k n hk,b_mass h k (n-1) (by omega),b_mass h k (n-2) (by omega)]
  ring

theorem u_diff {b : ℕ→ℤ} (h : FitsB b) (k n : ℕ) (hn : 1≤n) (hk : n≤k) :
    coeff n (U k) = b n-b (n-1) := by
  have e : proj n (U k) = proj n ((1-X)*(P k*Sp k)) := by
    simp only [U,Ord_eq,map_mul]
    rw [P_stable n (k+1) (by omega),P_stable n k hk,mul_assoc]
  rw [coeff_of_proj le_rfl e,b_diff h k n hn hk]

theorem exceptions_coeff {b : ℕ→ℤ} (h : FitsB b) (k n : ℕ) (hn : 2≤n) (hk : n≤k) :
    coeff n (exceptions k*Sp k)=b n-2*b (n-1)+b (n-2)-coeff n ((1-X)*Sp k) := by
  have e : proj n (exceptions k*Sp k)=proj n ((1-X)^2*(P k*Sp k)-(1-X)*Sp k) := by
    rw [exceptions_closed]
    simp only [map_mul,map_sub,map_add,map_pow,map_one,high_zero n (k+1) (by omega)]
    ring
  rw [coeff_of_proj le_rfl e,map_sub,b_second h k n hn hk]

theorem ideal_signed_bound (k n : ℕ) (hk : n≤k) :
    |coeff n (alt Ord k*Sp k)| ≤ 6*ordPart n := by
  let F := Sp k*(1-X)*signedSum k
  have E : proj n (alt Ord k*Sp k) = proj n ((1-X)*Sp k+((1-X)*Sp k)-F) := by
    rw [alt_ord_closed,sum_range_succ _ (k+1)]
    dsimp [F,signedSum]
    simp only [map_mul,map_pow,map_sub,map_add,high_zero n (k+1) (by omega),mul_zero,zero_mul,add_zero,map_ofNat]
    ring
  have q := signed_bound k n hk
  change |coeff n F| ≤ _ at q
  have s := sp_difference k n hk
  rw [coeff_of_proj le_rfl E,map_sub,map_add,abs_le]
  rw [abs_le] at q s
  omega

theorem pair_bound : PairBound := by
  intro a b ha hb n hn
  obtain ⟨M₀,hM⟩ := ha n
  let M := max M₀ n
  let K := 2*M
  have nk : n≤K := by dsimp [K,M];omega
  have v := hM M (le_max_left _ _)
  have st : coeff n (∑ j ∈ range (K+1), (-1:Series)^j*U j)=a n := by
    simpa only [K,U,Ord,Sp,prod_mul_distrib] using v
  have sg : (-1:Series)^K=1 := by dsimp [K];rw [pow_mul];norm_num
  have t : coeff n (alt U K)=2*a n-(b n-b (n-1)) := by
    rw [alt_twice,sg,one_mul,map_sub,two_mul,map_add,st,u_diff hb K n (by omega) nk];ring
  have e := (err_major K K le_rfl) n
  rw [err,map_sub,map_add,exceptions_coeff hb K n hn nk] at e
  have d := sp_difference K n nk
  have s := ideal_signed_bound K n nk
  rw [t,abs_le] at e
  rw [abs_le] at d s ⊢
  have g := le_abs_self (b n-2*b (n-1)+b (n-2))
  have j := abs_nonneg (coeff n (alt Ord K*Sp K))
  have h0 := (P_pos n).nonneg n
  change 0 ≤ ordPart n at h0
  omega
end
end A391794

namespace A391794
open Filter Asymptotics Real
open scoped Topology
noncomputable section

/-- The first two finite differences in the cubic-partition asymptotic expansion,
together with the ordinary-partition error. All four estimates concern b alone. -/
def CubicEstimates : Prop := ∀ b : ℕ → ℤ, FitsB b → ∃ K : ℝ, 0 < K ∧ ∀ᶠ n : ℕ in atTop,
  0 < (b n : ℝ) ∧
  |Real.log (b n) - (π * √(n:ℝ) - 5/4*Real.log n - Real.log 8)| ≤ K / √(n:ℝ) ∧
  |((b n:ℝ) - b (n-1))/(b n:ℝ) - π/(2*√(n:ℝ))| ≤ K / n ∧
  |(b n:ℝ) - 2*b (n-1) + b (n-2)| ≤ K*(b n:ℝ)/n ∧
  ((ordPart n:ℝ)+1) ≤ K*(b n:ℝ)/n

private theorem numeric {a b c d p s K : ℝ} (hb : 0 < b) (hs : 0 < s) (hk : 0 < K)
  (h : |2*a-(b-c)| ≤ 2*|b-2*c+d| + 16*(p+1))
  (hc : |(b-c)/b - π/(2*s)| ≤ K/s^2)
  (hd : |b-2*c+d| ≤ K*b/s^2) (hp : p+1 ≤ K*b/s^2) :
    |a/(π/4*b/s) - 1| ≤ (38*K/π)/s := by
  have h0 : |2*a-(b-c)| ≤ 18*K*b/s^2 := calc
    _ ≤ 2*|b-2*c+d| + 16*(p+1) := h
    _ ≤ 2*(K*b/s^2) + 16*(K*b/s^2) := by gcongr
    _ = _ := by ring
  have hx := div_le_div_of_nonneg_right h0 hb.le
  have id1 : |(2*a-(b-c))/b| ≤ 18*K/s^2 := by
    rw [abs_div,abs_of_pos hb]
    calc
      _ ≤ _ := hx
      _ = _ := by field_simp <;> ring
  have h1 := abs_add_le ((2*a-(b-c))/b) ((b-c)/b-π/(2*s))
  have h2 : |2*a/b-π/(2*s)| ≤ 19*K/s^2 := by
    rw [show (2*a-(b-c))/b+((b-c)/b-π/(2*s))=2*a/b-π/(2*s) by ring] at h1
    calc
      _ ≤ _ := h1
      _ ≤ 18*K/s^2 + K/s^2 := add_le_add id1 hc
      _ = _ := by ring
  have hpπ := Real.pi_pos
  rw [show a/(π/4*b/s)-1=(2*a/b-π/(2*s))*(2*s/π) by field_simp;ring,
    abs_mul,abs_of_pos (by positivity : 0<2*s/π)]
  calc
    _ ≤ (19*K/s^2)*(2*s/π) := mul_le_mul_of_nonneg_right h2 (by positivity)
    _ = _ := by field_simp <;> ring

private theorem log_close {v : ℝ} (h : |v-1| ≤ 1/2) : |Real.log v| ≤ 2*|v-1| := by
  have h' : |1-v| < 1 := by rw [abs_sub_comm]; linarith
  have H := Real.abs_log_sub_add_sum_range_le h' 0
  simp only [Finset.sum_range_zero,zero_add,sub_sub_cancel,zero_add,pow_one] at H
  rw [abs_sub_comm 1 v] at H
  apply H.trans
  apply (div_le_iff₀ (show 0<1-|v-1| by linarith)).mpr
  nlinarith [mul_nonneg (abs_nonneg (v-1)) (show 0≤1-2*|v-1| by linarith)]

theorem extracted (comb : PairBound) (analytic : CubicEstimates) (a b : ℕ → ℤ)
    (ha : FitsA a) (hb : FitsB b) :
    (∃ C : ℝ, (fun n : ℕ => Real.log (a n) - (π * √(n : ℝ) - 7/4*Real.log n + C))
       =O[atTop] fun n : ℕ => (n : ℝ) ^ (-(1/2 : ℝ))) ∧
    (fun n : ℕ => (a n : ℝ)) ~[atTop] fun n : ℕ => π/4*(b n : ℝ)/√(n : ℝ) := by
  obtain ⟨K,hK,hB⟩ := analytic b hb
  let M : ℝ := 38*K/π
  let v := fun n : ℕ => (a n:ℝ)/(π/4*(b n:ℝ)/√(n:ℝ))
  have ns : Tendsto (fun n:ℕ => √(n:ℝ)) atTop atTop :=
    Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
  have sm : Tendsto (fun n:ℕ => M/√(n:ℝ)) atTop (𝓝 0) := tendsto_const_nhds.div_atTop ns
  have hV : ∀ᶠ n : ℕ in atTop, |v n - 1| ≤ M/√(n:ℝ) := by
    filter_upwards [hB,eventually_ge_atTop 2] with n H hn
    obtain ⟨B,_,hc,hd,hp⟩ := H
    have pos : 0 < (n:ℝ) := by exact_mod_cast (by omega : 0<n)
    have e := comb a b ha hb n hn
    have er : |2*(a n:ℝ)-((b n:ℝ)-b (n-1))| ≤
        2*|(b n:ℝ)-2*b (n-1)+b (n-2)|+16*((ordPart n:ℝ)+1) := by exact_mod_cast e
    apply numeric B (Real.sqrt_pos.2 pos) hK er
    all_goals rw [Real.sq_sqrt pos.le] <;> assumption
  have V : Tendsto v atTop (𝓝 1) := by
    apply tendsto_iff_norm_sub_tendsto_zero.mpr
    exact squeeze_zero' (Eventually.of_forall (fun _ => norm_nonneg _)) hV sm
  constructor
  · refine ⟨Real.log (π/4) - Real.log 8,?_⟩
    apply Asymptotics.IsBigO.of_bound (2*M+K)
    filter_upwards [hB,hV,sm.eventually_lt_const (by norm_num : (0:ℝ)<1/2),
      eventually_ge_atTop 2] with n H h hn hl
    obtain ⟨B,LB,_⟩ := H
    have pos : 0<(n:ℝ) := by exact_mod_cast (by omega : 0<n)
    have sp := Real.sqrt_pos.2 pos
    have L := log_close (h.trans hn.le)
    have vp : 0<v n := by linarith [(abs_le.mp (h.trans hn.le)).1]
    have tp : 0<π/4*(b n:ℝ)/√(n:ℝ) := by positivity
    have hpπ : 0<π/4 := by positivity
    have id0 : (a n:ℝ) = v n*(π/4*(b n:ℝ)/√(n:ℝ)) := by
      dsimp [v];field_simp
    have logId : Real.log (a n) = Real.log (v n)+Real.log (π/4)+Real.log (b n)-Real.log n/2 := by
      rw [id0,Real.log_mul vp.ne' tp.ne',Real.log_div (mul_pos hpπ B).ne' sp.ne',
        Real.log_mul hpπ.ne' B.ne',Real.log_sqrt pos.le]
      ring
    rw [Real.norm_eq_abs,Real.norm_eq_abs,Real.rpow_neg pos.le,←Real.sqrt_eq_rpow,abs_of_pos (inv_pos.mpr sp)]
    rw [logId]
    rw [show Real.log (v n)+Real.log (π/4)+Real.log (b n)-Real.log n/2-
        (π*√(n:ℝ)-7/4*Real.log n+(Real.log (π/4)-Real.log 8)) =
        Real.log (v n)+(Real.log (b n)-(π*√(n:ℝ)-5/4*Real.log n-Real.log 8)) by ring]
    apply (abs_add_le _ _).trans
    rw [←div_eq_mul_inv]
    calc
      _ ≤ 2*(M/√(n:ℝ))+K/√(n:ℝ) := add_le_add (L.trans (mul_le_mul_of_nonneg_left h (by norm_num))) LB
      _ = _ := by ring
  · exact Asymptotics.isEquivalent_of_tendsto_one V
end
end A391794

namespace A391794
open Filter Topology Real PowerSeries Finset
noncomputable section

private def partitionProduct (k : ℕ) (q : ℝ) := ∏ j ∈ range k, (1-q^(j+1))⁻¹

private theorem product_pos (k : ℕ) {q : ℝ} (hq : 0<q) (hq' : q<1) : 0<partitionProduct k q :=
  prod_pos (fun j _=>inv_pos.mpr (sub_pos.mpr (pow_lt_one₀ hq.le hq' (Nat.succ_ne_zero j))))

private theorem coeff_weight_bound (k n : ℕ) {q : ℝ} (hq : 0<q) (hu : q<1) :
    ((coeff n (P k):ℤ):ℝ) * q^n ≤ partitionProduct k q := by
  induction k generalizing n with
  | zero =>
    simp only [P_zero,coeff_one,partitionProduct,range_zero,prod_empty]
    split <;> simp_all
  | succ k ih =>
    let m := k+1
    have hm : 0<m := Nat.succ_pos k
    have d : 0 < 1-q^m := sub_pos.mpr (pow_lt_one₀ hq.le hu hm.ne')
    have pc : partitionProduct (k+1) q = partitionProduct k q/(1-q^m) := by
      simp [partitionProduct,m,prod_range_succ,div_eq_mul_inv,mul_comm]
    have pe : (1-(X:Series)^m)*P (k+1) = P k := by
      rw [P_succ,mul_left_comm,geom_inv hm,mul_one]
    induction n using Nat.strong_induction_on with
    | h n inner =>
      have e := congrArg (coeff n) pe
      simp only [sub_mul,one_mul,map_sub,coeff_X_pow_mul'] at e
      rw [pc]
      have eqB := div_mul_cancel₀ (partitionProduct k q) d.ne'
      by_cases mn : m≤n
      · rw [if_pos mn] at e
        have rr : ((coeff n (P (k+1)):ℤ):ℝ) =
            ((coeff n (P k):ℤ):ℝ) + ((coeff (n-m) (P (k+1)):ℤ):ℝ) := by exact_mod_cast (by omega : coeff n (P (k+1)) = coeff n (P k) + coeff (n-m) (P (k+1)))
        rw [rr,add_mul]
        have e' := inner (n-m) (by omega)
        rw [pc] at e'
        have hqpow := mul_le_mul_of_nonneg_right e' (pow_nonneg hq.le m)
        rw [mul_assoc,←pow_add,Nat.sub_add_cancel mn] at hqpow
        linarith [ih n,eqB]
      · rw [if_neg mn,sub_zero] at e
        rw [e]
        have C := product_pos k hq hu
        have D := div_nonneg C.le d.le
        have E := mul_nonneg D (pow_nonneg hq.le m)
        linarith [ih n,eqB]

private theorem log_partition_product (N : ℕ) {t : ℝ} (ht : 0<t) :
    log (partitionProduct N (exp (-t))) ≤ (π^2/6)/t := by
  let q := exp (-t)
  have q0 : 0<q := exp_pos _
  have q1 : q<1 := by dsimp [q];rwa [Real.exp_lt_one_iff,neg_lt_zero]
  have Q (k : ℕ) : q^(k+1)<1 := pow_lt_one₀ q0.le q1 (Nat.succ_ne_zero k)
  let U := fun (n k : ℕ)=> (q^(k+1))^(n+1)/((n:ℝ)+1)
  have series (K : ℕ) : HasSum (fun n : ℕ=>∑ k ∈ range K, U n k)
      (∑ k ∈ range K, -log (1-q^(k+1))) := by
    induction K with
    | zero => simp
    | succ K ih =>
      simp only [sum_range_succ]
      exact ih.add (Real.hasSum_pow_div_log_of_abs_lt_one (by rw [abs_of_nonneg (pow_nonneg q0.le _)]; exact Q K))
  have term (n : ℕ) : ∑ k ∈ range N, U n k ≤ (1/t)*(1/((n:ℝ)+1)^2) := by
    let r := q^(n+1)
    have r0 : 0<r := pow_pos q0 _
    have r1 : r<1 := Q n
    have a : 0<(n:ℝ)+1 := by positivity
    have equ (k : ℕ) : U n k = r*r^k/((n:ℝ)+1) := by
      dsimp [U,r]
      rw [←pow_mul, Nat.mul_comm, pow_mul,pow_succ,mul_comm]
    rw [sum_congr rfl (fun k _ => equ k), ←sum_div,←mul_sum]
    have geo : (∑ k ∈ range N, r^k) *(1-r) = 1-r^N := geom_sum_mul_neg r N
    have tpos := mul_pos ht a
    have e : exp (t*((n:ℝ)+1)) * r = 1 := by
      dsimp [r,q]
      rw [←exp_nat_mul,←exp_add]
      push_cast
      ring_nf
      exact exp_zero
    have B := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (t*((n:ℝ)+1))) r0.le
    rw [e] at B
    have G : r*(∑ k ∈ range N, r^k) ≤ r/(1-r) := by
      apply (le_div_iff₀ (by linarith)).mpr
      rw [mul_assoc,geo]
      nlinarith [mul_nonneg r0.le (pow_nonneg r0.le N)]
    have T : r/(1-r) ≤ 1/(t*((n:ℝ)+1)) := by
      apply (div_le_div_iff₀ (by linarith) tpos).mpr
      nlinarith
    calc (r*(∑ k ∈ range N,r^k))/((n:ℝ)+1) ≤ (1/(t*((n:ℝ)+1)))/((n:ℝ)+1) :=
           div_le_div_of_nonneg_right (G.trans T) a.le
         _ = _ := by field_simp [ht.ne',a.ne']
  have Z : HasSum (fun n:ℕ=>1/((n:ℝ)+1)^2) (π^2/6) := by
    have h := (hasSum_nat_add_iff (f:=fun n:ℕ=>(1:ℝ)/(n:ℝ)^2) 1).mpr (by simpa using hasSum_zeta_two)
    simpa using h
  have L := (series N).tendsto_sum_nat
  have R := ((Z.mul_left (1/t))).tendsto_sum_nat
  have I := le_of_tendsto_of_tendsto' L R (fun b => sum_le_sum (fun n _=>term n))
  rw [partitionProduct,Real.log_prod (fun n _=>inv_ne_zero (sub_pos.mpr (Q n)).ne')]
  simpa [Real.log_inv,div_eq_mul_inv,mul_comm,q] using I

/-- An unconditional upper bound for the ordinary partition function sufficient
to separate it exponentially from the cubic partition function. -/
theorem ordPart_growth (n : ℕ) : (ordPart n:ℝ) ≤ exp (2*Real.sqrt (2*(n:ℝ))) := by
  rcases eq_or_ne n 0 with rfl|hn
  · norm_num [ordPart]
  have pos : (0:ℝ)<n := by exact_mod_cast Nat.pos_of_ne_zero hn
  let s := Real.sqrt (n:ℝ)
  have s0 : 0<s := Real.sqrt_pos.mpr pos
  have s2 : s^2=(n:ℝ) := Real.sq_sqrt pos.le
  let t:=1/s
  have t0 : 0<t := one_div_pos.mpr s0
  have Q : exp (-t)<1 := by rwa [exp_lt_one_iff,neg_lt_zero]
  have C := coeff_weight_bound n n (exp_pos _) Q
  change (ordPart n:ℝ)*(exp (-t))^n ≤ _ at C
  have B:=log_partition_product n t0
  have P:=product_pos n (exp_pos _) Q
  have E := Real.exp_le_exp.mpr B
  rw [Real.exp_log P] at E
  have pwr : exp (-t)^n = exp (-s) := by
    rw [←exp_nat_mul,←s2]
    congr 1
    dsimp [t]
    field_simp [s0.ne']
  have M:=mul_le_mul_of_nonneg_right (C.trans E) (exp_pos s).le
  rw [pwr,mul_assoc,←exp_add,neg_add_cancel,exp_zero,mul_one,←exp_add] at M
  apply M.trans (Real.exp_le_exp.mpr ?_)
  have pi2 : π^2 < 10 := by nlinarith only [sq_lt_sq' (by linarith [Real.pi_pos] : -(3.15:ℝ)<π) Real.pi_lt_d2]
  have sqrt2 := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  have b0 := Real.sqrt_nonneg 2
  have rt : (4/3:ℝ)≤Real.sqrt 2 := by nlinarith
  rw [Real.sqrt_mul (by norm_num : (0:ℝ)≤2)]
  change π^2/6/(1/s)+s ≤ 2*(Real.sqrt 2*s)
  rw [div_div_eq_mul_div,div_one]
  nlinarith [mul_nonneg (by linarith : 0≤10-π^2) s0.le,mul_nonneg (sub_nonneg.mpr rt) s0.le]

/-- The ordinary-partition error is absorbed by any cubic-partition sequence
satisfying this crude consequence of the leading asymptotic. -/
theorem ordPart_absorb {b : ℕ → ℝ}
    (lower : ∀ᶠ n : ℕ in atTop, exp (π*Real.sqrt n)/(16*(n:ℝ)^(5/4:ℝ)) ≤ b n) :
    ∀ᶠ n : ℕ in atTop, (ordPart n:ℝ)+1 ≤ b n/n := by
  let g := π-2*Real.sqrt 2
  have g0 : 0<g := by
    dsimp [g];nlinarith [Real.pi_gt_three,Real.sqrt_nonneg 2,Real.sq_sqrt (by norm_num : (0:ℝ)≤2)]
  have lim := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 6 g g0).comp
    (Real.tendsto_sqrt_atTop.comp (tendsto_natCast_atTop_atTop (R:=ℝ)))
  have small : ∀ᶠ n : ℕ in atTop, (Real.sqrt n)^6*exp (-g*Real.sqrt n) < 1/32 := by
    simpa [Function.comp_def] using lim.eventually_lt_const (by norm_num : (0:ℝ)<1/32)
  filter_upwards [small,lower,eventually_ge_atTop 1] with n sm hl hn
  let s := Real.sqrt (n:ℝ)
  have s0 : 0≤s := Real.sqrt_nonneg _
  have n1 : (1:ℝ)≤n := by exact_mod_cast hn
  have n0 : (0:ℝ)<n := by linarith
  have sp : s^2=(n:ℝ) := Real.sq_sqrt n0.le
  have rn : (n:ℝ)^(5/4:ℝ) ≤ (n:ℝ)^2 := by
    rw [←Real.rpow_natCast (n:ℝ) 2]
    exact Real.rpow_le_rpow_of_exponent_le n1 (by norm_num)
  have M : 32*(n:ℝ)^3 * exp (2*Real.sqrt 2*s) ≤ exp (π*s) := by
    have e : exp (-g*s)*exp (π*s) = exp (2*Real.sqrt 2*s) := by rw [←exp_add];congr 1;dsimp [g];ring
    change s^6*exp (-g*s)<1/32 at sm
    rw [←e,←sp]
    have H:=mul_le_mul_of_nonneg_right sm.le (show 0 ≤ 32*exp (π*s) by positivity)
    nlinarith only [H]
  have part := ordPart_growth n
  rw [Real.sqrt_mul (by norm_num : (0:ℝ)≤2)] at part
  have one : (1:ℝ)≤exp (2*(Real.sqrt 2*s)) := Real.one_le_exp (by positivity)
  apply (le_div_iff₀ n0).mpr
  apply le_trans _ hl
  refine (le_div_iff₀ (by positivity)).mpr ?_
  have bt : (ordPart n:ℝ)+1 ≤ 2*exp (2*Real.sqrt 2*s) := by
    rw [mul_assoc]
    change (ordPart n:ℝ) ≤ exp (2*(Real.sqrt 2*s)) at part
    linarith
  calc ((ordPart n:ℝ)+1)*n*(16*(n:ℝ)^(5/4:ℝ)) ≤
       (2*exp (2*Real.sqrt 2*s))*n*(16*(n:ℝ)^2) := by gcongr
       _ = 32*(n:ℝ)^3*exp (2*Real.sqrt 2*s) := by ring
       _ ≤ _ := M

end
end A391794

namespace A391794
open Filter Topology Real
noncomputable section

def mlog (c x : ℝ) := π*√x-5/4*log x-log 8+c/√x

/-- The two-term logarithmic form of Mauth's cubic-partition expansion.
The published coefficient is -(15/(8π)+π/16). -/
def MauthLogExpansion : Prop := ∀ b : ℕ→ℤ, FitsB b → ∃ c K : ℝ, 0<K ∧
  ∀ᶠ n : ℕ in atTop, 0<(b n:ℝ) ∧ |log (b n)-mlog c n| ≤ K/n

private theorem weighted_shift {c K x y j U V : ℝ}
    (K0 : 0≤K) (x4 : 4≤x) (j0 : 0≤j) (j2 : j≤2) (xy : y=x-j)
    (Uerr : |U-mlog c x| ≤ K/x) (Verr : |V-mlog c y| ≤ K/y) :
    |(V-U)+j*π/(2*√x)| ≤ (3*K+π+5+2*|c|)/x := by
  let s := √x
  let d := √y
  have x0 : 0<x := by linarith
  have y0 : 0<y := by linarith
  have s0 : 0<s := sqrt_pos.mpr x0
  have d0 : 0<d := sqrt_pos.mpr y0
  have sx : s^2=x := sq_sqrt x0.le
  have dy : d^2=y := sq_sqrt y0.le
  have s2 : 2≤s := by nlinarith
  have ds : d≤s := sqrt_le_sqrt (by linarith)
  have sd : s≤2*d := by nlinarith
  have hzero : 0≤s-d := sub_nonneg.mpr ds
  have hs : s*(s-d)≤2 := by nlinarith [mul_nonneg d0.le hzero]
  have h1 : s-d≤1 := by nlinarith [mul_nonneg (by linarith : 0≤s-2) hzero]
  have Bsq : |(d-s)+j/(2*s)| ≤ 1/x := by
    have alg : (d-s)+j/(2*s) = -((s-d)^2/(2*s)) := by
      field_simp [s0.ne'];nlinarith
    rw [alg,abs_neg,abs_of_nonneg (by positivity)]
    apply (div_le_div_iff₀ (by positivity) x0).mpr
    have H := mul_le_mul_of_nonneg_left h1 hzero
    have I := mul_le_mul_of_nonneg_left H s0.le
    have J : s*(s-d)^2 ≤ 2 := by nlinarith only [hs,I]
    have J' := mul_le_mul_of_nonneg_left J s0.le
    nlinarith only [J',sx]
  have Blog : |log y-log x| ≤ 4/x := by
    have le := Real.log_le_log y0 (by linarith : y≤x)
    rw [abs_of_nonpos (by linarith),neg_sub,←Real.log_div x0.ne' y0.ne']
    apply (Real.log_le_sub_one_of_pos (div_pos x0 y0)).trans
    have ee : x/y-1=j/y := by rw [div_sub_one y0.ne'];congr 1;linarith
    rw [ee]
    apply (div_le_div_iff₀ y0 x0).mpr
    nlinarith [mul_nonneg (by linarith : 0≤2-j) x0.le]
  have Binv : |1/d-1/s| ≤ 2/x := by
    have eq : 1/d-1/s=(s-d)/(s*d) := by field_simp
    rw [eq,abs_of_nonneg (by positivity)]
    apply (div_le_div_iff₀ (by positivity) x0).mpr
    have H := mul_le_mul_of_nonneg_left h1 s0.le
    rw [mul_one] at H
    have I := mul_le_mul_of_nonneg_left (H.trans sd) s0.le
    rw [←sx]
    nlinarith only [I]
  have VK : K/y ≤ 2*K/x := by
    apply (div_le_div_iff₀ y0 x0).mpr
    nlinarith [mul_nonneg K0 (by linarith : 0≤2*y-x)]
  have alg : (V-U)+j*π/(2*s) =
      (V-mlog c y) - (U-mlog c x) + π*((d-s)+j/(2*s))
      - (5/4)*(log y-log x) + c*(1/d-1/s) := by
    dsimp [mlog,s,d]
    ring
  rw [show √x=s by rfl,alg]
  have H₁ := abs_sub (V-mlog c y) (U-mlog c x)
  have H₂ := abs_add_le ((V-mlog c y)-(U-mlog c x)) (π*((d-s)+j/(2*s)))
  have H₃ := abs_sub (((V-mlog c y)-(U-mlog c x))+π*((d-s)+j/(2*s))) ((5/4)*(log y-log x))
  have H₄ := abs_add_le ((((V-mlog c y)-(U-mlog c x))+π*((d-s)+j/(2*s)))-(5/4)*(log y-log x)) (c*(1/d-1/s))
  rw [abs_mul,abs_of_pos Real.pi_pos] at H₂
  rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<5/4)] at H₃
  rw [abs_mul] at H₄
  have hB := mul_le_mul_of_nonneg_left Bsq Real.pi_pos.le
  have hC := mul_le_mul_of_nonneg_left Blog (by norm_num : (0:ℝ)≤5/4)
  have hD := mul_le_mul_of_nonneg_left Binv (abs_nonneg c)
  rw [show (3*K+π+5+2*|c|)/x=2*K/x+K/x+π*(1/x)+(5/4)*(4/x)+|c| * (2/x) by ring]
  linarith only [Uerr,Verr,VK,H₁,H₂,H₃,H₄,hB,hC,hD]

private theorem ratio_shift {c K x y j b a : ℝ} (cK : 0≤K) (x4 : 4≤x)
    (j0 : 0≤j) (j2 : j≤2) (xy : y=x-j) (b0 : 0<b) (a0 : 0<a)
    (be : |log b-mlog c x| ≤ K/x) (ae : |log a-mlog c y| ≤ K/y)
    (large : (3*K+π+5+2*|c|)+π ≤ √x) :
    |a/b-1+j*π/(2*√x)| ≤
      ((3*K+π+5+2*|c|) + ((3*K+π+5+2*|c|)+π)^2)/x := by
  let s:=√x
  let H:=3*K+π+5+2*|c|
  let u:=log a-log b
  have x0 : 0<x := by linarith
  have s0 : 0<s := sqrt_pos.mpr x0
  have ss : s^2=x := sq_sqrt x0.le
  have s1 : 1≤s := by nlinarith
  have H0 : 0≤H := by dsimp [H];positivity
  have E : |u+j*π/(2*s)|≤ H/x := weighted_shift cK x4 j0 j2 xy be ae
  have smallH : H/x ≤ H/s := by
    apply div_le_div_of_nonneg_left H0 s0
    nlinarith [mul_nonneg s0.le (sub_nonneg.mpr s1)]
  have smallj : |j*π/(2*s)| ≤ π/s := by
    rw [abs_of_nonneg (by positivity)]
    apply (div_le_div_iff₀ (by positivity) s0).mpr
    nlinarith [mul_nonneg (by linarith : 0≤2-j) (mul_nonneg Real.pi_pos.le s0.le)]
  have add := abs_sub (u+j*π/(2*s)) (j*π/(2*s))
  rw [add_sub_cancel_right] at add
  have bound : |u| ≤ (H+π)/s := by rw [add_div];linarith
  have u1 : |u|≤1 := bound.trans ((div_le_one s0).mpr large)
  have sq : u^2 ≤ (H+π)^2/x := by
    rw [←ss,←div_pow]
    simpa using pow_le_pow_left₀ (abs_nonneg u) bound 2
  have taylor := Real.norm_exp_sub_one_sub_id_le u1
  have eq : exp u = a/b := by dsimp [u]; rw [Real.exp_sub,Real.exp_log a0,Real.exp_log b0]
  simp only [Real.norm_eq_abs,sq_abs,eq] at taylor
  have T := abs_add_le (exp u-1-u) (u+j*π/(2*s))
  rw [show exp u-1-u+(u+j*π/(2*s))=exp u-1+j*π/(2*s) by ring,eq] at T
  change |a/b-1+j*π/(2*s)|≤ (H+(H+π)^2)/x
  rw [add_div]
  linarith

private theorem leading_est {c K x U : ℝ} (hK : 0≤K) (x1 : 1≤x)
    (h : |U-mlog c x| ≤ K/x) :
    |U-(π*√x-5/4*log x-log 8)| ≤ (K+|c|)/√x := by
  have x0 : 0<x := by linarith
  have ss := sq_sqrt x0.le
  have s0 := sqrt_pos.mpr x0
  have sx : √x≤x := by nlinarith [sqrt_nonneg x]
  have K' := div_le_div_of_nonneg_left hK s0 sx
  calc |U-(π*√x-5/4*log x-log 8)| =
        |(U-mlog c x)+(c/√x)| := by congr 1;dsimp [mlog];ring
       _ ≤ _ := abs_add_le _ _
       _ ≤ (K+|c|)/√x := by rw [add_div,abs_div,abs_of_pos s0];linarith

private theorem crude_lower {b : ℕ → ℤ} {c K : ℝ} (hK : 0<K)
    (he : ∀ᶠ n : ℕ in atTop, 0<(b n:ℝ) ∧ |log (b n)-mlog c n|≤K/n) :
    ∀ᶠ n : ℕ in atTop, exp (π*√(n:ℝ))/(16*(n:ℝ)^(5/4:ℝ)) ≤ (b n:ℝ) := by
  have sTop : Tendsto (fun n:ℕ=>√(n:ℝ)) atTop atTop :=
    Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
  have sm : Tendsto (fun n:ℕ=>(K+|c|)/√(n:ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop sTop
  filter_upwards [he,sm.eventually_lt_const (Real.log_pos (by norm_num : (1:ℝ)<2)),
    eventually_ge_atTop 1] with n hh hsm hn
  have n1 : (1:ℝ)≤n := by exact_mod_cast hn
  have n0 : (0:ℝ)<n := by linarith
  have h := leading_est hK.le n1 hh.2
  have B : π*√(n:ℝ)-5/4*log n-log 8-log 2 ≤ log (b n) := by
    linarith [(abs_le.mp h).1]
  have L := Real.exp_le_exp.mpr B
  rw [Real.exp_log hh.1,Real.exp_sub,Real.exp_sub,Real.exp_sub,
    Real.exp_log (by norm_num : (0:ℝ)<8),Real.exp_log (by norm_num : (0:ℝ)<2)] at L
  have powr := Real.rpow_def_of_pos n0 (5/4:ℝ)
  rw [mul_comm (5/4) (log n),←powr] at L
  convert L using 1
  ring

private theorem combine_shifts {b b1 b2 S E n : ℝ} (bp : 0<b) (sp : 0<S)
    (A : |b1/b-1+π/(2*S)|≤E/n)
    (B : |b2/b-1+2*π/(2*S)|≤E/n) :
    |(b-b1)/b-π/(2*S)|≤E/n ∧ |b-2*b1+b2|≤3*E*b/n := by
  constructor
  · rw [show (b-b1)/b-π/(2*S)= -(b1/b-1+π/(2*S)) by field_simp;ring,abs_neg]
    exact A
  · let u:=b1/b-1+π/(2*S)
    let v:=b2/b-1+2*π/(2*S)
    have src : b-2*b1+b2 = b*(v-2*u) := by dsimp [u,v];field_simp;ring
    have V:=abs_sub v (2*u)
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at V
    rw [src,abs_mul,abs_of_pos bp]
    have B' : |v-2*u|≤3*(E/n) := by change |u|≤_ at A;change |v|≤_ at B;linarith
    calc b*|v-2*u| ≤ b*(3*(E/n)) := mul_le_mul_of_nonneg_left B' bp.le
         _ = _ := by ring

theorem mauth_to_estimates (M : MauthLogExpansion) : CubicEstimates := by
  intro b hb
  obtain ⟨c,K,K0,ev⟩:=M b hb
  let H:=3*K+π+5+2*|c|
  let E:=H+(H+π)^2
  have hH : 0<H := by dsimp [H];positivity
  have E0 : 0<E := by dsimp [E];positivity
  have sTop : Tendsto (fun n:ℕ=>√(n:ℝ)) atTop atTop :=
    Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
  have absrb := ordPart_absorb (b:=fun n=>(b n:ℝ)) (crude_lower K0 ev)
  obtain ⟨N,hN⟩:=eventually_atTop.mp ev
  let F:=1+K+|c|+3*E
  have F0 : 0<F := by dsimp [F];positivity
  refine ⟨F,F0,?_⟩
  filter_upwards [eventually_ge_atTop (N+4),sTop.eventually_ge_atTop (H+π),absrb] with n hn hlarge ab
  have ne : 4≤n := by omega
  have n4 : (4:ℝ)≤n := by exact_mod_cast ne
  have n0 : (0:ℝ)<n := by linarith
  have sn0 := sqrt_pos.mpr n0
  have now := hN n (by omega)
  have prev (i:ℕ) (hi:i≤2) := hN (n-i) (by omega)
  have shifted (i:ℕ) (hi:i≤2) :
      |(b (n-i):ℝ)/(b n:ℝ)-1+(i:ℝ)*π/(2*√(n:ℝ))|≤E/n := by
    have mm := prev i hi
    have hcast := Nat.cast_sub (R:=ℝ) (by omega : i≤n)
    exact ratio_shift K0.le n4 (Nat.cast_nonneg _) (by exact_mod_cast hi) hcast now.1 mm.1 now.2 mm.2 hlarge
  have A := shifted 1 (by decide)
  simp only [Nat.cast_one,one_mul] at A
  have B := shifted 2 (by decide)
  norm_num only [Nat.cast_ofNat] at B
  obtain ⟨ec,ed⟩:=combine_shifts now.1 sn0 A B
  have Ba:=leading_est K0.le (by linarith : (1:ℝ)≤n) now.2
  have eF : E≤F := by dsimp [F];linarith [abs_nonneg c]
  have tF : 3*E≤F := by dsimp [F];linarith [abs_nonneg c]
  have jF : K+|c|≤F := by dsimp [F];linarith
  have atF : (1:ℝ)≤F := by dsimp [F];linarith [abs_nonneg c]
  refine ⟨now.1,Ba.trans (div_le_div_of_nonneg_right jF sn0.le),
    ec.trans (div_le_div_of_nonneg_right eF n0.le),?_,?_⟩
  · exact ed.trans (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right tF now.1.le) n0.le)
  · exact ab.trans (div_le_div_of_nonneg_right (by simpa using mul_le_mul_of_nonneg_right atF now.1.le) n0.le)

end
end A391794

namespace A391794
open Filter Topology Real Finset
noncomputable section

/-- The two leading terms of the asymptotic expansion in Mauth's proof of
Corollary 3.3. The constant in the 1/sqrt(n) correction need not be specified
to compare the first and second finite differences. -/
def MauthExpansion : Prop := ∀ b : ℕ→ℤ, FitsB b → ∃ c K : ℝ, 0<K ∧
  ∀ᶠ n : ℕ in atTop,
   |((b n:ℝ)*(8*(n:ℝ)^(5/4:ℝ)))/exp (π*√(n:ℝ)) - 1 - c/√(n:ℝ)| ≤ K/n

private theorem log_linear {w : ℝ} (h : |w-1|≤1/2) :
    |log w-(w-1)|≤2*(w-1)^2 := by
  have h' : |1-w|<1 := by rw [abs_sub_comm];linarith
  have v:=Real.abs_log_sub_add_sum_range_le h' 1
  simp only [sum_range_one,Nat.cast_zero,zero_add,pow_one,div_one,sub_sub_cancel,abs_sub_comm 1 w] at v
  rw [sq_abs] at v
  have C : (w-1)^2 / (1-|w-1|) ≤ 2*(w-1)^2 := by
    apply (div_le_iff₀ (by linarith)).mpr
    nlinarith [mul_nonneg (sq_nonneg (w-1)) (show 0≤1/2-|w-1| by linarith)]
  convert v.trans C using 1
  congr 1
  ring

theorem mauth_to_log (M : MauthExpansion) : MauthLogExpansion := by
  intro b hb
  obtain ⟨c,K,hK,ev⟩:=M b hb
  let H:=K+|c|
  have H0 : 0<H := by dsimp [H];positivity
  refine ⟨c,2*H^2+K,by positivity,?_⟩
  have sTop : Tendsto (fun n:ℕ=>√(n:ℝ)) atTop atTop :=
    Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
  filter_upwards [ev,eventually_ge_atTop 1,sTop.eventually_ge_atTop (2*H)] with n h hn hs
  let s:=√(n:ℝ)
  let w:=((b n:ℝ)*(8*(n:ℝ)^(5/4:ℝ)))/exp (π*s)
  have n1 : (1:ℝ)≤n := by exact_mod_cast hn
  have n0 : (0:ℝ)<n := by linarith
  have s0 : 0<s := sqrt_pos.mpr n0
  have s2 : s^2=(n:ℝ) := sq_sqrt n0.le
  have sn : s≤(n:ℝ) := by nlinarith [sqrt_nonneg (n:ℝ)]
  change |w-1-c/s|≤K/n at h
  have v := abs_add_le (w-1-c/s) (c/s)
  rw [sub_add_cancel,abs_div,abs_of_pos s0] at v
  have first : |w-1|≤H/s := by
    dsimp [H]
    rw [add_div]
    linarith [div_le_div_of_nonneg_left hK.le s0 sn]
  have small : |w-1|≤1/2 := first.trans ((div_le_iff₀ s0).mpr (by change 2*H≤s at hs;linarith))
  have wp : 0<w := by linarith [(abs_le.mp small).1]
  have bp : 0<(b n:ℝ) := by
    by_contra! h'
    have off : w≤0 := div_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg h' (by positivity)) (exp_pos _).le
    linarith
  have ex : log w-(w-1)+(w-1-c/s) = log (b n)-mlog c n := by
    rw [show log w = log (b n) + (log 8+(5/4)*log n)-π*s by
      dsimp [w];rw [Real.log_div (by positivity) (exp_pos _).ne',
        Real.log_mul bp.ne' (by positivity), Real.log_mul (by norm_num : (8:ℝ)≠0) (by positivity),
        Real.log_rpow n0,Real.log_exp]]
    dsimp [mlog,s]
    ring
  have t := abs_add_le (log w-(w-1)) (w-1-c/s)
  rw [ex] at t
  have quad : (w-1)^2≤H^2/(n:ℝ) := by
    rw [←s2,←div_pow]
    simpa using pow_le_pow_left₀ (abs_nonneg (w-1)) first 2
  refine ⟨bp,?_⟩
  rw [show (2*H^2+K)/(n:ℝ)=2*(H^2/(n:ℝ))+K/n by ring]
  linarith only [t,log_linear small,quad,h]

theorem published_to_estimates (M : MauthExpansion) : CubicEstimates :=
  mauth_to_estimates (mauth_to_log M)

end
end A391794

namespace A391794
open Filter Asymptotics Real

/-- Both registered A391794 asymptotics, conditional on Mauth's cubic-partition expansion. -/
theorem cutoff_of_mauth (h : MauthExpansion) :
    let G : ℕ → PowerSeries ℤ := fun m => PowerSeries.mk fun n => if m ∣ n then 1 else 0
    ∀ a b : ℕ → ℤ,
      (∀ n : ℕ, ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
        PowerSeries.coeff n (∑ k ∈ Finset.range (2 * M + 1),
          (-1 : PowerSeries ℤ) ^ k * ∏ j ∈ Finset.range k, (G (j + 2) * G (2 * j + 2))) = a n) →
      (∀ n : ℕ, b n = PowerSeries.coeff n (∏ k ∈ Finset.range n, (G (k + 1) * G (2 * k + 2)))) →
      (∃ C : ℝ, (fun n : ℕ => Real.log (a n) - (π * √(n : ℝ) - 7 / 4 * Real.log n + C))
          =O[atTop] fun n : ℕ => (n : ℝ) ^ (-(1 / 2 : ℝ))) ∧
      (fun n : ℕ => (a n : ℝ)) ~[atTop] fun n : ℕ => π / 4 * (b n : ℝ) / √(n : ℝ) := by
  dsimp only
  intro a b ha hb
  exact extracted pair_bound (published_to_estimates h) a b ha hb

#print axioms cutoff_of_mauth

end A391794
