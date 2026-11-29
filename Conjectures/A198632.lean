module

public import Mathlib.Tactic
public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Hasse
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Expand
public import Mathlib.RingTheory.PowerSeries.Inverse

/-! # Closed walks on a path and Jeffery’s generating functions

The graph is the path on 2q vertices. The cosine and walk connections
were studied by Stefano Barbero in JIS 17 (2014), article 14.3.8. -/

@[expose] public section
namespace Conjectures.PathWalkArrays


/-- The adjacency matrix J_n of the path graph P_n. -/
noncomputable def J (n : ℕ) : Matrix (Fin n) (Fin n) ℤ := by
  classical exact (SimpleGraph.pathGraph n).adjMatrix ℤ

/-- w(n,l): the number of closed walks of length l on P_n, the trace of J_n^l. -/
noncomputable def w (n l : ℕ) : ℤ := Matrix.trace (J n ^ l)

/-- The numerator N_q of the g.f. of row q of A185095. -/
noncomputable def N (q : ℕ) : PowerSeries ℚ :=
  ∑ r ∈ Finset.range q,
    PowerSeries.C (((q : ℚ) - r) * (-1) ^ r * (Nat.choose (2 * q - r) r : ℚ)) * PowerSeries.X ^ r

/-- The denominator D_q of the g.f. of row q of A185095. -/
noncomputable def D (q : ℕ) : PowerSeries ℚ :=
  ∑ s ∈ Finset.range (q + 1),
    PowerSeries.C ((-1) ^ s * (Nat.choose (2 * q - s) s : ℚ)) * PowerSeries.X ^ s

/-- A185095(q,k): the coefficient of x^k in the g.f. N_q/D_q of row q. -/
noncomputable def A185095 (q k : ℕ) : ℚ := PowerSeries.coeff k (N q * (D q)⁻¹)


open Finset
open scoped PowerSeries
private abbrev S := PowerSeries ℚ

/-- The path continuants with a zero ghost entry at each boundary. -/
private def cont {R : Type*} [CommRing R] (z : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | i+2 => cont z (i+1) - z*cont z i

private lemma recCont {R : Type*} [CommRing R] (z : R) (n : ℕ) : cont z (n+2)=cont z (n+1)-z*cont z n := rfl

private lemma glue {R : Type*} [CommRing R] (z : R) (a b : ℕ) :
    cont z (a+b+1)=cont z (a+1)*cont z (b+1)-z*cont z a*cont z b := by
  induction b using Nat.twoStepInduction with
  | zero => simp [cont]
  | one => rw [recCont z a];simp [cont]
  | more b h0 h1 =>
    rw [show a+(b+2)+1=(a+b+1)+2 by omega,recCont,show a+b+1+1=a+(b+1)+1 by omega,h1,h0,
      recCont z (b+1),recCont z b]
    ring

private noncomputable def K (n : ℕ) : S := cont PowerSeries.X (n+1)

private lemma K0 : K 0=1 := rfl
private lemma K1 : K 1=1 := by simp [K,cont]
private lemma Kstep (n : ℕ) : K (n+2)=K (n+1)-PowerSeries.X*K n := rfl

private lemma coeffK (n r : ℕ) :
    (K n).coeff r=(-1)^r*((n-r).choose r:ℚ) := by
  induction n using Nat.twoStepInduction generalizing r with
  | zero =>
    cases r <;> simp [K0,PowerSeries.coeff_one]
  | one =>
    cases r with
    | zero => simp [K1]
    | succ r => rw [K1]; cases r <;> simp [PowerSeries.coeff_one]
  | more n h0 h1 =>
    rw [Kstep,map_sub]
    cases r with
    | zero => simp [h1]
    | succ r =>
      rw [PowerSeries.coeff_succ_X_mul,h1,h0]
      by_cases h : r≤ n
      · rw [show n+2-(r+1)=n-r+1 by omega,Nat.choose_succ_succ,
          show n+1-(r+1)=n-r by omega,pow_succ,Nat.cast_add]
        ring
      · have h₂ : n+2-(r+1)< r+1 := by omega
        have h₁ : n+1-(r+1)< r+1 := by omega
        have hh : n-r< r := by omega
        rw [Nat.choose_eq_zero_of_lt h₂,Nat.choose_eq_zero_of_lt h₁,Nat.choose_eq_zero_of_lt hh];simp

private lemma den_eq (q : ℕ) : D q=K (2*q) := by
  ext r
  rw [D,map_sum,coeffK]
  simp only [PowerSeries.coeff_C_mul_X_pow,Finset.sum_ite_eq,mem_range]
  split_ifs with h
  · rfl
  · simp [Nat.choose_eq_zero_of_lt (show 2*q-r< r by omega)]

private lemma numerator_eq (q : ℕ) :
    N q=(q:S)*K (2*q)-PowerSeries.X*(PowerSeries.derivative ℚ (K (2*q))) := by
  ext r
  rw [N,map_sum,map_sub]
  simp only [PowerSeries.coeff_C_mul_X_pow,Finset.sum_ite_eq,mem_range]
  rw [←map_natCast (PowerSeries.C (R:=ℚ)) q,PowerSeries.coeff_C_mul]
  cases r with
  | zero => simp [coeffK]; intro h; simp [h]
  | succ r =>
    rw [PowerSeries.coeff_succ_X_mul,PowerSeries.coeff_derivative,coeffK]
    split_ifs with h
    · push_cast;ring
    · by_cases he : q=r+1
      · subst q;push_cast;ring
      · have hz : 2*q-(r+1)< r+1 := by omega
        simp [Nat.choose_eq_zero_of_lt hz]

private noncomputable def sumCuts (m : ℕ) : S :=
  ∑ i ∈ range m, K i*K (m-1-i)

private lemma cutsStep (m : ℕ) : sumCuts (m+2)=
    K (m+1)+sumCuts (m+1)-PowerSeries.X*sumCuts m := by
  have h (i : ℕ) (hi : i∈range m) : K i*K (m+1-i) =
      K i*K (m-i)-PowerSeries.X*(K i*K (m-1-i)) := by
    have := mem_range.mp hi
    rw [show m+1-i=(m-1-i)+2 by omega,Kstep,show m-1-i+1=m-i by omega]
    ring
  simp only [sumCuts,show m+2-1=m+1 by omega,show m+1-1=m by omega,mul_sum]
  rw [sum_range_succ _ (m+1),sum_range_succ (fun i => K i*K (m+1-i)) m,
    sum_range_succ (fun i => K i*K (m-i)) m,sum_congr rfl h,sum_sub_distrib]
  simp only [Nat.sub_self,show m+1-m=1 by omega,K0,K1,mul_one]
  ring

private lemma cuts_derivative (m : ℕ) :
    sumCuts m=(m:S)*K m-2*PowerSeries.X*(PowerSeries.derivative ℚ (K m)) := by
  induction m using Nat.twoStepInduction with
  | zero => simp [sumCuts,K0]
  | one => simp [sumCuts,K0,K1]
  | more m h0 h1 =>
    rw [cutsStep,h0,h1,Kstep,map_sub,Derivation.leibniz,PowerSeries.derivative_X]
    push_cast
    simp only [smul_eq_mul]
    ring

private noncomputable def G (m i j : ℕ) : S :=
  PowerSeries.X^(max i j-min i j) *
    cont (PowerSeries.X^2) (min i j) * cont (PowerSeries.X^2) (m+1-max i j)

private lemma green_zero (m j : ℕ) : G m 0 j=0 := by simp [G,cont]
private lemma green_end (m j : ℕ) (hj : j≤ m+1) : G m (m+1) j=0 := by
  simp [G,max_eq_left hj,cont]

private lemma green_rule (m i j : ℕ) (hi : i< m) (hj : 0< j) (hjm : j≤ m) :
    G m (i+1) j=(if i+1=j then cont (PowerSeries.X^2) (m+1) else 0)+
      PowerSeries.X*(G m i j+G m (i+2) j) := by
  rcases lt_trichotomy (i+1) j with hl|he|hr
  · simp only [G,if_neg hl.ne,zero_add,
      max_eq_right (show i+1≤ j by omega),min_eq_left (show i+1≤ j by omega),
      max_eq_right (show i≤ j by omega),min_eq_left (show i≤ j by omega),
      max_eq_right (show i+2≤ j by omega),min_eq_left (show i+2≤ j by omega)]
    rw [show j-(i+1)=(j-(i+2))+1 by omega,show j-i=(j-(i+2))+2 by omega,
      pow_add,pow_succ,recCont (PowerSeries.X^2:S) i]
    ring
  · subst j
    simp only [if_true,G,max_self,min_self,Nat.sub_self,pow_zero,one_mul,
      max_eq_right (show i≤ i+1 by omega),min_eq_left (show i≤ i+1 by omega),
      max_eq_left (show i+1≤ i+2 by omega),min_eq_right (show i+1≤ i+2 by omega)]
    simp only [show i+1-i=1 by omega,show i+2-(i+1)=1 by omega,pow_one]
    let r := m-(i+1)
    have h₁ : m+1-(i+1)=r+1 := by dsimp [r];omega
    have h₂ : m+1-(i+2)=r := by dsimp [r];omega
    have hm : m+1=(i+1)+r+1 := by dsimp [r];omega
    rw [h₁,h₂,hm,glue,recCont (PowerSeries.X^2:S) i]
    ring
  · simp only [G,if_neg hr.ne',zero_add,
      max_eq_left (show j≤ i+1 by omega),min_eq_right (show j≤ i+1 by omega),
      max_eq_left (show j≤ i by omega),min_eq_right (show j≤ i by omega),
      max_eq_left (show j≤ i+2 by omega),min_eq_right (show j≤ i+2 by omega)]
    let r := m+1-(i+2)
    have h₀ : m+1-i=r+2 := by dsimp [r];omega
    have h₁ : m+1-(i+1)=r+1 := by dsimp [r];omega
    rw [h₀,h₁,show i+1-j=(i-j)+1 by omega,show i+2-j=(i-j)+2 by omega,
      pow_add,pow_succ,recCont (PowerSeries.X^2:S) r]
    change _=PowerSeries.X*(_+_*_*cont (PowerSeries.X^2) r)
    ring

private noncomputable def E := PowerSeries.expand 2 (by decide) (R:=ℚ)

private lemma expand_cont (m : ℕ) : E (cont PowerSeries.X m)=cont (PowerSeries.X^2) m := by
  induction m using Nat.twoStepInduction with
  | zero => exact map_zero _
  | one => exact map_one _
  | more m h0 h1 =>
    rw [recCont,recCont (PowerSeries.X^2),map_sub,map_mul,h0,h1]
    simp [E]

private lemma constantK (m : ℕ) : (K m).constantCoeff=1 := by
  rw [←PowerSeries.coeff_zero_eq_constantCoeff_apply,coeffK]
  simp

private noncomputable def H (m i j : ℕ) : S := G m i j*E (K m)⁻¹

private lemma H_zero (m j : ℕ) : H m 0 j=0 := by simp [H,green_zero]
private lemma H_end (m j : ℕ) (hj : j≤ m+1) : H m (m+1) j=0 := by simp [H,green_end m j hj]

private lemma H_rule (m i j : ℕ) (hi : i< m) (hj : 0< j) (hjm : j≤ m) :
    H m (i+1) j=(if i+1=j then 1 else 0)+PowerSeries.X*(H m i j+H m (i+2) j) := by
  unfold H
  rw [green_rule m i j hi hj hjm,add_mul]
  congr 1
  · split_ifs <;> try simp
    rw [←expand_cont,←map_mul]
    change E (K m*(K m)⁻¹)=1
    rw [PowerSeries.mul_inv_cancel _ (by simp [constantK]), map_one]
  · ring

open Classical in
private lemma neighbor_sum {R : Type*} [AddCommMonoid R] {m : ℕ} (i : Fin m) (f : ℕ → R)
    (h0 : f 0=0) (hm : f (m+1)=0) :
    ∑ s : Fin m, (if (SimpleGraph.pathGraph m).Adj i s then f (s.val+1) else 0) =
      f i.val+f (i.val+2) := by
  classical
  simp_rw [SimpleGraph.pathGraph_adj]
  have term (s : ℕ) : (if i.val+1=s ∨ s+1=i.val then f (s+1) else 0)=
      (if s+1=i.val then f (s+1) else 0)+(if s+1=i.val+2 then f (s+1) else 0) := by
    split_ifs <;> simp_all <;> omega
  simp_rw [term]
  rw [sum_add_distrib]
  have hit (a : ℕ) (ha : a≤ m+1) :
      (∑ s : Fin m, if s.val+1=a then f (s.val+1) else 0)=f a := by
    rw [Fin.sum_univ_eq_sum_range (fun s => if s+1=a then f (s+1) else 0)]
    have hh := sum_range_succ' (fun s => if s=a then f s else 0) m
    simp only [h0,ite_self,add_zero,sum_ite_eq',mem_range] at hh
    rw [←hh]
    split_ifs with h
    · rfl
    · have : a=m+1 := by omega
      simp [this,hm]
  rw [hit _ (by omega),hit _ (by omega)]

private lemma coefficient_walk (m k : ℕ) (i j : Fin m) :
    (H m (i.val+1) (j.val+1)).coeff k=(((J m)^k) i j:ℚ) := by
  classical
  induction k generalizing i with
  | zero =>
    rw [H_rule m i.val (j.val+1) i.isLt (by omega) (by omega),map_add,pow_zero,
      Matrix.one_apply]
    simp only [PowerSeries.coeff_zero_eq_constantCoeff_apply,map_mul,PowerSeries.constantCoeff_X,
      zero_mul,add_zero]
    by_cases h : i=j
    · subst j;simp
    · have hh : i.val+1≠j.val+1 := by intro he;apply h;exact Fin.ext (by omega)
      simp [h,hh,show i.val≠j.val from fun he => h (Fin.ext he)]
  | succ k ih =>
    rw [H_rule m i.val (j.val+1) i.isLt (by omega) (by omega),map_add,
      PowerSeries.coeff_succ_X_mul,map_add,pow_succ',Matrix.mul_apply,Int.cast_sum]
    have hz : PowerSeries.coeff (k+1) (if i.val+1=j.val+1 then (1:S) else 0)=0 := by
      split <;> simp [PowerSeries.coeff_one]
    rw [hz,zero_add]
    let f := fun s => (H m s (j.val+1)).coeff k
    have hn := neighbor_sum i f (by simp [f,H_zero]) (by simp [f,H_end m _ (show j.val+1≤ m+1 by omega)])
    rw [←hn]
    apply sum_congr rfl
    intro s _
    simp only [J,SimpleGraph.adjMatrix_apply,Int.cast_mul]
    split_ifs with h
    · simpa only [Int.cast_one,one_mul,f,J] using ih s
    · simp

private lemma trace_even (m k : ℕ) : ((w m (2*k):ℤ):ℚ) =
    PowerSeries.coeff k (sumCuts m*(K m)⁻¹) := by
  classical
  simp only [w,Matrix.trace,Matrix.diag_apply,Int.cast_sum]
  have hd (i : Fin m) : (((J m)^(2*k)) i i:ℚ)=
      PowerSeries.coeff k (K i.val*K (m-1-i.val)*(K m)⁻¹) := by
    rw [←coefficient_walk]
    have hi := i.isLt
    have he : H m (i.val+1) (i.val+1)=E (K i.val*K (m-1-i.val)*(K m)⁻¹) := by
      simp only [H,G,max_self,min_self,Nat.sub_self,pow_zero,one_mul,map_mul,K,expand_cont]
      rw [show m+1-(i.val+1)=m-1-i.val+1 by omega]
    rw [he]
    exact PowerSeries.coeff_expand_mul 2 (by decide) _ k
  simp_rw [hd]
  rw [Fin.sum_univ_eq_sum_range (fun i => PowerSeries.coeff k (K i*K (m-1-i)*(K m)⁻¹))]
  simp [sumCuts,sum_mul]

/-- The rational generating function counts closed even-length walks,
with the factor two accounting for the two sides of the path. -/
theorem path_identity (q k : ℕ) (_hq : 1≤ q) :
    ((w (2*q) (2*k):ℤ):ℚ)/2=A185095 q k := by
  rw [trace_even,cuts_derivative,A185095,numerator_eq,den_eq]
  have he : ((2*q:ℕ):S)*K (2*q)-2*PowerSeries.X*((PowerSeries.derivative ℚ) (K (2*q))) =
      PowerSeries.C 2*((q:S)*K (2*q)-PowerSeries.X*((PowerSeries.derivative ℚ) (K (2*q)))) := by
    rw [show (PowerSeries.C 2:S)=2 by exact map_ofNat _ 2];push_cast;ring
  rw [he,mul_assoc,PowerSeries.coeff_C_mul]
  ring

end Conjectures.PathWalkArrays
