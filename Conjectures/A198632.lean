/-
Closed walks on a path

How do closed walks on a finite path determine the row generating function, and does the
proposed cosine truncation reproduce the count?

For a path on 2q vertices, half the total number of closed walks of length 2k equals the
kth coefficient of Jeffery’s rational generating function for row q of A185095. The Lean
proof constructs the generating function for walks between each pair of vertices,
including the two boundary vertices, and sums its diagonal. The spectral proof gives the
corrected cosine sum with q summands, one per eigenvalue pair. The printed upper limit
k+1 already fails at q=2 and k=0. A continuant identity proves that each column has zero
second differences for k<2q+1 and a generating function with denominator (1−x)². Barbero
studied the walk and cosine identities in 2014.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A198632.md
-/

module

public import Mathlib.Tactic
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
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

private noncomputable def angle (m : ℕ) (j : Fin m) : ℝ :=
  ((j.val:ℝ)+1)*Real.pi/((m:ℝ)+1)
private noncomputable def value (m : ℕ) (j : Fin m) := 2*Real.cos (angle m j)
private noncomputable def sineCol (m : ℕ) (j i : Fin m) :=
  Real.sin (((i.val:ℝ)+1)*angle m j)
private noncomputable def realJ (m : ℕ) := (J m).map (Int.castRingHom ℝ)

private lemma angle_bounds (m : ℕ) (j : Fin m) : 0< angle m j ∧ angle m j< Real.pi := by
  unfold angle
  constructor
  · positivity
  · apply (div_lt_iff₀ (by positivity)).mpr
    have hh : (j.val:ℝ)+1<(m:ℝ)+1 := by exact_mod_cast (Nat.succ_lt_succ j.isLt)
    nlinarith [mul_lt_mul_of_pos_right hh Real.pi_pos]

private lemma value_inj (m : ℕ) : Function.Injective (value m) := by
  apply StrictAnti.injective
  intro i j hij
  have ha : angle m i< angle m j := by
    apply (div_lt_div_iff_of_pos_right (by positivity)).mpr
    exact mul_lt_mul_of_pos_right (by exact_mod_cast Nat.succ_lt_succ hij) Real.pi_pos
  unfold value
  linarith [Real.cos_lt_cos_of_nonneg_of_le_pi (angle_bounds m i).1.le (angle_bounds m j).2.le ha]

private lemma eigen_column (m : ℕ) (j : Fin m) :
    Module.End.HasEigenvector (realJ m).mulVecLin (value m j) (sineCol m j) := by
  classical
  apply Module.End.hasEigenvector_iff.mpr
  constructor
  · rw [Module.End.mem_eigenspace_iff]
    ext i
    let f := fun (a : ℕ) => Real.sin ((a:ℝ)*angle m j)
    have hend : f (m+1)=0 := by
      have he : ((m+1:ℕ):ℝ)*angle m j=((j.val+1:ℕ):ℝ)*Real.pi := by
        unfold angle;push_cast;field_simp
      exact (congrArg Real.sin he).trans (Real.sin_nat_mul_pi _)
    have hh := neighbor_sum i f (by simp [f]) hend
    change ∑ s : Fin m, realJ m i s*sineCol m j s= value m j*sineCol m j i
    calc _ = ∑ s : Fin m, (if (SimpleGraph.pathGraph m).Adj i s then f (s.val+1) else 0) := by
               apply sum_congr rfl
               intro s _
               simp only [realJ,Matrix.map_apply,J,SimpleGraph.adjMatrix_apply]
               split_ifs <;> simp [f,sineCol]
         _ = _ := by
               rw [hh]
               simp only [f,sineCol,value,Nat.cast_add,Nat.cast_ofNat]
               rw [show (i.val:ℝ)*angle m j=((i.val:ℝ)+1)*angle m j-angle m j by ring,
                 show ((i.val:ℝ)+2)*angle m j=((i.val:ℝ)+1)*angle m j+angle m j by ring,
                 Real.sin_sub,Real.sin_add]
               ring
  · intro h
    have hm : 0< m := Nat.zero_lt_of_lt j.isLt
    let i : Fin m := ⟨0,hm⟩
    have he := congrFun h i
    have hh := Real.sin_pos_of_pos_of_lt_pi (angle_bounds m j).1 (angle_bounds m j).2
    simpa [sineCol,i,hh.ne'] using he

/-- Diagonalizing the ordinary path adjacency matrix gives its exact
trigonometric trace formula at every length. -/
theorem path_spectrum (m l : ℕ) :
    (w m l:ℝ)=∑ j : Fin m, (2*Real.cos (((j.val:ℝ)+1)*Real.pi/((m:ℝ)+1)))^l := by
  classical
  let U : Matrix (Fin m) (Fin m) ℝ := fun i j => sineCol m j i
  let A := realJ m
  let B := Matrix.diagonal (value m)
  have hu : IsUnit U := Matrix.linearIndependent_cols_iff_isUnit.mp
    (Module.End.eigenvectors_linearIndependent' (realJ m).mulVecLin (value m) (value_inj m) (sineCol m) (eigen_column m))
  have huAB : A*U=U*B := by
    ext i j
    have hv := congrFun (Module.End.mem_eigenspace_iff.mp (eigen_column m j).1) i
    rw [Matrix.mul_diagonal,Matrix.mul_apply]
    simpa only [A,U,Matrix.mul_apply,Matrix.mulVecLin_apply,Matrix.mulVec,Matrix.of_apply,dotProduct,
      Pi.smul_apply,smul_eq_mul,mul_comm (value m j)] using hv
  have hp : A^l*U=U*B^l := by
    induction l with
    | zero => simp
    | succ l ih => rw [pow_succ,mul_assoc,huAB,←mul_assoc,ih,mul_assoc,←pow_succ]
  obtain ⟨u,hu⟩ := hu
  have hc : A^l=(u:Matrix _ _ _)*B^l*(↑u⁻¹:Matrix _ _ _) := by
    rw [←hu] at hp
    rw [←hp,mul_assoc,Units.mul_inv,Matrix.mul_one]
  have traceA : (w m l:ℝ)=Matrix.trace (A^l) := by
    change (Int.castRingHom ℝ) (Matrix.trace ((J m)^l))=_
    rw [AddMonoidHom.map_trace]
    change Matrix.trace (((J m)^l).map (Int.castRingHom ℝ))=_
    rw [Matrix.map_pow]
    rfl
  rw [traceA,hc,Matrix.trace_units_conj]
  simp only [B,Matrix.diagonal_pow,Matrix.trace_diagonal,Pi.pow_apply,value,angle]

/-- Barbero’s corrected cosine sum runs over the q eigenvalue pairs. -/
theorem corrected_cosine (q k : ℕ) (hq : 0< q) :
    (A185095 q k:ℝ)=∑ j ∈ range q,
      (2*Real.cos (((j:ℝ)+1)*Real.pi/((2*q:ℕ)+1)))^(2*k) := by
  let f := fun j : ℕ => (2*Real.cos (((j:ℝ)+1)*Real.pi/((2*q:ℕ)+1)))^(2*k)
  have h := path_spectrum (2*q) (2*k)
  rw [Fin.sum_univ_eq_sum_range f] at h
  have hs : ∑ j ∈ range (2*q), f j=2*∑ j ∈ range q, f j := by
    rw [two_mul q,sum_range_add]
    have hrefl : (∑ j ∈ range q, f (q+j))=∑ j ∈ range q, f j := by
      rw [←Finset.sum_range_reflect (fun j => f j) q]
      apply sum_congr rfl
      intro j hj
      have hj' := mem_range.mp hj
      have ha : (((q+j:ℕ):ℝ)+1)*Real.pi/((2*q:ℕ)+1) =
          Real.pi-(((q-1-j:ℕ):ℝ)+1)*Real.pi/((2*q:ℕ)+1) := by
        rw [Nat.cast_sub (by omega : j≤ q-1),Nat.cast_sub (by omega : 1≤ q)]
        push_cast;field_simp;ring
      simp only [f,ha,Real.cos_pi_sub,mul_neg,Even.neg_pow (even_two_mul k)]
    rw [hrefl];ring
  rw [hs] at h
  have hx := congrArg (fun z : ℚ => (z:ℝ)) (path_identity q k hq)
  push_cast at hx
  linarith

private lemma cassini (n : ℕ) : K (n+2)*K n-K (n+1)^2= -PowerSeries.X^(n+1) := by
  induction n with
  | zero => rw [Kstep,K1,K0];ring
  | succ n ih =>
    calc _ = PowerSeries.X*(K (n+2)*K n-K (n+1)^2) := by
               rw [Kstep (n+1),Kstep n];ring
         _ = _ := by rw [ih,pow_succ];ring

private lemma cassiniTwo (n : ℕ) : K (n+4)*K n-K (n+2)^2= -PowerSeries.X^(n+1) := by
  rw [←cassini n,Kstep (n+2),Kstep (n+1),Kstep n]
  ring

private noncomputable def elog (f : S) := PowerSeries.X*(PowerSeries.derivative ℚ f)*f⁻¹

private lemma elog_cancel (f : S) (h : f.constantCoeff≠0) :
    elog f * f=PowerSeries.X*(PowerSeries.derivative ℚ f) := by
  rw [elog,mul_assoc,PowerSeries.inv_mul_cancel f h,mul_one]

private lemma elog_prod (a b : S) (ha : a.constantCoeff≠0) (hb : b.constantCoeff≠0) :
    elog (a*b)=elog a+elog b := by
  have hu : (a*b).constantCoeff≠0 := by rw [map_mul];exact mul_ne_zero ha hb
  have hn : a*b≠0 := fun h => hu (by rw [h,map_zero])
  apply mul_right_cancel₀ hn
  rw [elog_cancel (a*b) hu,Derivation.leibniz]
  simp only [smul_eq_mul]
  linear_combination -b*elog_cancel a ha-a*elog_cancel b hb

private lemma elog_congr (r : ℕ) (a b : S) (ha : a.constantCoeff≠0) (hb : b.constantCoeff≠0)
    (h : a-b= -PowerSeries.X^r) : PowerSeries.X^r ∣ elog a-elog b := by
  have hD : PowerSeries.X*(PowerSeries.derivative ℚ (a-b)) = -(r:S)*PowerSeries.X^r := by
    rw [h,map_neg,Derivation.leibniz_pow]
    simp only [smul_eq_mul,nsmul_eq_mul,PowerSeries.derivative_X,mul_one]
    cases r with
    | zero => simp
    | succ r => rw [Nat.add_sub_cancel,pow_succ];ring
  have h' : (elog a-elog b)*(a*b)=PowerSeries.X^r*(-(r:S)*b+PowerSeries.X*(PowerSeries.derivative ℚ b)) := by
    rw [map_sub] at hD
    linear_combination b*elog_cancel a ha-a*elog_cancel b hb+b*hD-
      PowerSeries.X*(PowerSeries.derivative ℚ b)*h
  refine ⟨(-(r:S)*b+PowerSeries.X*(PowerSeries.derivative ℚ b))*(a⁻¹*b⁻¹),?_⟩
  calc _ = (elog a-elog b)*(a*b)*(a⁻¹*b⁻¹) := by
             rw [show (elog a-elog b)*(a*b)*(a⁻¹*b⁻¹)=
               (elog a-elog b)*(a*a⁻¹)*(b*b⁻¹) by ring,
               PowerSeries.mul_inv_cancel a ha,PowerSeries.mul_inv_cancel b hb,mul_one,mul_one]
       _ = _ := by rw [h'];ring

private noncomputable def rowF (q : ℕ) := N q*(D q)⁻¹

private lemma row_elog (q : ℕ) : rowF q=(q:S)-elog (K (2*q)) := by
  rw [rowF,numerator_eq,den_eq,sub_mul,mul_assoc,PowerSeries.mul_inv_cancel _ (by simp [constantK]),mul_one,elog]

/-- Column entries have zero second difference once 2q+1 exceeds the
walk half-length k. This includes a quantitative bound on the numerator. -/
theorem column_affine (q k : ℕ) (hk : k< 2*q+1) :
    A185095 (q+2) k-2*A185095 (q+1) k+A185095 q k=0 := by
  let n := 2*q
  have h := elog_congr (n+1) (K (n+4)*K n) (K (n+2)*K (n+2))
    (by simp [constantK]) (by simp [constantK]) (by simpa [pow_two] using cassiniTwo n)
  rw [elog_prod _ _ (by simp [constantK]) (by simp [constantK]),
    elog_prod _ _ (by simp [constantK]) (by simp [constantK])] at h
  have hh := PowerSeries.X_pow_dvd_iff.mp h k hk
  simp only [map_sub,map_add] at hh
  change (rowF (q+2)).coeff k-2*(rowF (q+1)).coeff k+(rowF q).coeff k=0
  simp only [row_elog,map_sub]
  rw [show 2*(q+2)=n+4 by dsimp [n];omega,show 2*(q+1)=n+2 by dsimp [n];omega]
  have hlin : PowerSeries.coeff k ((q+2:ℕ):S)-2*PowerSeries.coeff k ((q+1:ℕ):S)+PowerSeries.coeff k (q:S)=0 := by
    push_cast
    simp only [map_add]
    have h2 : PowerSeries.coeff k (2:S)=2*PowerSeries.coeff k (1:S) := by
      rw [show (2:S)=1+1 by ring,map_add];ring
    rw [h2];ring
  change _-(PowerSeries.coeff k) (elog (K (n+4)))-2*(_-(PowerSeries.coeff k) (elog (K (n+2))))+
    (_-(PowerSeries.coeff k) (elog (K n)))=0
  linarith

/-- Jeffery's fixed-length column has a polynomial numerator above
the denominator (1-X)^2 for every k. -/
theorem column_generating_function (k : ℕ) : ∃ p : Polynomial ℚ,
    PowerSeries.mk (fun q => A185095 (q+1) k)*(1-PowerSeries.X)^2=(p:PowerSeries ℚ) := by
  let f : S := PowerSeries.mk (fun q => A185095 (q+1) k)
  let g := f*(1-PowerSeries.X)^2
  use g.trunc (k+2)
  ext j
  rw [Polynomial.coeff_coe,PowerSeries.coeff_trunc]
  split_ifs with hj
  · rfl
  · obtain ⟨s,hs⟩ : ∃ s, j=s+2 := ⟨j-2,by omega⟩
    subst j
    change g.coeff (s+2)=0
    simp only [g,pow_two,←mul_assoc,mul_sub,mul_one,map_sub,
      PowerSeries.coeff_succ_mul_X,f,PowerSeries.coeff_mk]
    have h := column_affine (s+1) k (by omega)
    linarith

end Conjectures.PathWalkArrays
