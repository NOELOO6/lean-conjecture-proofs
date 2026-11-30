import Mathlib
/-!
# Martingale bounds for the first visit to zero in a birth–death chain

Joris Bierkens asks for an upper bound on the first hitting time of zero,
including the range c ≤ 1 - 1/n. The kernel below kills the process at zero.
Iterating it on the indicator of positive states gives P_k(τ₀ > t).
Its one-step contraction on a positive function gives the associated stopped
supermartingale, an exponential tail and a uniform truncated-mean estimate.

Source: https://mathoverflow.net/questions/259331
-/
namespace OMA.S_mo_259331
noncomputable def up (n : ℕ) (c : ℝ) (k : ℕ) := (1-(k:ℝ)/n)*(1-c)
noncomputable def down (n : ℕ) (c : ℝ) (k : ℕ) := c*k/n
noncomputable def kernel (n : ℕ) (c : ℝ) (g : ℕ→ℝ) (k : ℕ) : ℝ :=
  if k=0 then 0 else up n c k*g (min (k+1) n)+down n c k*g (k-1)+(1-up n c k-down n c k)*g k
noncomputable def survival (n : ℕ) (c : ℝ) : ℕ → ℕ → ℝ
  | 0 => fun k=>if k=0 then 0 else 1
  | t+1 => kernel n c (survival n c t)
noncomputable def r (n : ℕ) (c : ℝ) := c/(2*n)
noncomputable def delta (n : ℕ) (c : ℝ) := (1-r n c)*(r n c)^n
noncomputable def potential (n : ℕ) (c : ℝ) (k : ℕ) := 1-(r n c)^k

def Problem : Prop := ∀ (n : ℕ) (c : ℝ), 0 < n → 0 < c → c < 1 →
    0 < delta n c ∧ delta n c < 1 ∧
    (∀ k ≤ n, kernel n c (potential n c) k ≤ (1-delta n c)*potential n c k) ∧
    (∀ t k, k ≤ n → (1-r n c)*survival n c t k ≤ potential n c k*(1-delta n c)^t) ∧
    (∀ T k, k ≤ n → delta n c*(1-r n c)*(∑ t ∈ Finset.range T, survival n c t k) ≤ potential n c k)
end OMA.S_mo_259331

namespace BirthDeath
open OMA.S_mo_259331 Finset
theorem barrier : OMA.S_mo_259331.Problem := by
  intro n c hn hc hc1
  let a:=r n c;let D:=delta n c;let V:=potential n c
  have nr : (1:ℝ)≤n := by exact_mod_cast hn
  have np : 0<(n:ℝ) := by positivity
  have ap : 0<a := by dsimp [a,r];positivity
  have a1 : a<1 := by dsimp [a,r];apply (div_lt_one (by positivity)).2;linarith
  have ar : 2*a=c/n := by dsimp [a,r];field_simp <;> ring
  have Dp : 0<D := mul_pos (sub_pos.mpr a1) (pow_pos ap _)
  have D1 : D<1 := by
    have H : a^n≤1 := pow_le_one₀ ap.le a1.le
    change (1-a)*a^n<1
    nlinarith [mul_le_mul_of_nonneg_left H (sub_nonneg.mpr a1.le)]
  have weights (k:ℕ) (hk:k≤n) : 0≤up n c k ∧ 0≤down n c k ∧ 0≤1-up n c k-down n c k ∧ up n c k≤1 := by
    have frac : (k:ℝ)/n≤1 := (div_le_one np).2 (by exact_mod_cast hk)
    have z : 0≤(k:ℝ)/n := by positivity
    have u : 0≤(1-(k:ℝ)/n)*(1-c) := mul_nonneg (by linarith) (by linarith)
    have d : 0≤c*((k:ℝ)/n) := by positivity
    have stay : 0≤(1-c)*((k:ℝ)/n)+c*(1-(k:ℝ)/n) := by
      apply add_nonneg <;> apply mul_nonneg <;> linarith
    unfold up down;rw [mul_div_assoc]
    exact ⟨u,d,by linarith,by linarith⟩
  have drift (k : ℕ) (hk:k≤n) : kernel n c V k ≤ (1-D)*V k := by
    cases k with
    | zero => simp [kernel,V,potential]
    | succ j =>
      let u:=up n c (j+1);let d:=down n c (j+1)
      have W:=weights (j+1) hk
      have db : 2*a≤d := by
        rw [ar];dsimp [d,down];apply div_le_div_of_nonneg_right _ np.le
        push_cast;nlinarith [show 0≤c*(j:ℝ) by positivity]
      have loss : a ≤ d-a*u := by
        have au:=mul_le_mul_of_nonneg_left W.2.2.2 ap.le
        change a*u≤a*1 at au;linarith
      have uncap : V (min (j+1+1) n) ≤ V (j+1+1) := by
        dsimp [V,potential];apply sub_le_sub_left
        exact pow_le_pow_of_le_one ap.le a1.le (min_le_left _ _)
      have jj : j+1≤n := hk
      have powers : a^n ≤ a^(j+1) := pow_le_pow_of_le_one ap.le a1.le jj
      have discount : D ≤ (1-a)*a^j*(d-a*u) := by
        calc
          D ≤ (1-a)*a^(j+1) := mul_le_mul_of_nonneg_left powers (by linarith)
          _ = (1-a)*a^j*a := by rw [pow_succ];ring
          _ ≤ _ := mul_le_mul_of_nonneg_left loss (mul_nonneg (by linarith) (pow_nonneg ap.le _))
      have cap:=mul_le_mul_of_nonneg_left uncap W.1
      change u*V _≤u*V _ at cap
      have reduction : u*V (j+1+1)+d*V j+(1-u-d)*V (j+1) =
          V (j+1)-(1-a)*a^j*(d-a*u) := by dsimp [V,potential,a];rw [pow_succ (r n c) (j+1),pow_succ];ring
      have between : kernel n c V (j+1)≤V (j+1)-D := by
        simp only [kernel,Nat.succ_ne_zero,if_false,Nat.add_one_sub_one]
        change u*V _+d*V j+(1-u-d)*V (j+1) ≤ _
        linarith
      have val : V (j+1)≤1 := by dsimp [V,potential];exact sub_le_self _ (pow_nonneg ap.le _)
      nlinarith [mul_le_mul_of_nonneg_left val Dp.le]
  have tail (t k : ℕ) (hk:k≤n) : (1-a)*survival n c t k ≤ V k*(1-D)^t := by
    induction t generalizing k with
    | zero =>
      by_cases h:k=0
      · subst k;simp [survival,V,potential]
      · simp only [survival,if_neg h,mul_one,pow_zero]
        change 1-a≤1-a^k
        have H : a^k≤a^1 := pow_le_pow_of_le_one ap.le a1.le (by omega)
        simpa using sub_le_sub_left H 1
    | succ t ih =>
      by_cases h:k=0
      · subst k;simp [survival,kernel,V,potential]
      have W:=weights k hk
      have A:=mul_le_mul_of_nonneg_left (ih (min (k+1) n) (min_le_right _ _)) W.1
      have B:=mul_le_mul_of_nonneg_left (ih (k-1) (by omega)) W.2.1
      have C:=mul_le_mul_of_nonneg_left (ih k hk) W.2.2.1
      have E:=mul_le_mul_of_nonneg_right (drift k hk) (pow_nonneg (sub_nonneg.mpr D1.le) t)
      simp only [survival,kernel,if_neg h,pow_succ] at E ⊢
      linarith only [A,B,C,E]
  refine ⟨Dp,D1,drift,tail,?_⟩
  intro T k hk
  have add:=Finset.sum_le_sum (s:=Finset.range T) (fun i _=>tail i k hk)
  rw [←Finset.mul_sum,←Finset.mul_sum] at add
  have geom : D * (∑ t ∈ Finset.range T, (1-D)^t) = 1-(1-D)^T := by
    clear add
    induction T with
    | zero => simp
    | succ T ih => rw [Finset.sum_range_succ,pow_succ,mul_add,ih];ring
  have Vp:0≤V k := sub_nonneg.mpr (pow_le_one₀ ap.le a1.le)
  change D*(1-a)*(∑ t ∈ range T,survival n c t k)≤V k
  have H:=mul_le_mul_of_nonneg_left add Dp.le
  calc
    _ ≤ V k*(D*(∑ t ∈ range T,(1-D)^t)) := by linarith only [H]
    _ ≤ V k := by rw [geom];nlinarith [mul_nonneg Vp (pow_nonneg (sub_nonneg.mpr D1.le) T)]
end BirthDeath
namespace BirthDeathMean
open OMA.S_mo_259331 Finset

/-- The expected time to pass down one level, indexed by its distance from the top. -/
noncomputable def crossing (n : ℕ) (c : ℝ) : ℕ → ℝ
  | 0 => 1/down n c n
  | s+1 => (1+up n c (n-(s+1))*crossing n c s)/down n c (n-(s+1))
noncomputable def mean (n : ℕ) (c : ℝ) (k : ℕ) : ℝ :=
  ∑ i ∈ range k, crossing n c (n-(i+1))

theorem poisson (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (k : ℕ) (hk : 0<k) (hkn : k≤n) :
    kernel n c (mean n c) k=mean n c k-1 := by
  have dp : 0<down n c k := by unfold down;positivity
  have equation : down n c k*crossing n c (n-k)=1+up n c k*crossing n c (n-(k+1)) := by
    by_cases eq:k=n
    · subst k
      simp [crossing,up,ne_of_gt (show 0<(n:ℝ) by positivity),ne_of_gt dp]
    · have idx : n-k=(n-(k+1))+1 := by omega
      rw [idx,crossing]
      rw [show n-(n-(k+1)+1)=k by omega]
      field_simp
  have succ (j : ℕ) : mean n c (j+1)=mean n c j+crossing n c (n-(j+1)) := Finset.sum_range_succ _ _
  have prev:=succ (k-1)
  rw [show k-1+1=k by omega] at prev
  simp only [kernel,if_neg (Nat.ne_of_gt hk)]
  by_cases eq:k=n
  · subst k
    have u : up n c n=0 := by simp [up,ne_of_gt (show 0<(n:ℝ) by positivity)]
    rw [u] at equation ⊢
    simp only [zero_mul,add_zero,zero_add,sub_zero] at equation ⊢
    nlinarith only [equation,congrArg (fun (x:ℝ)=>down n c n*x) prev]
  · rw [min_eq_left (by omega),succ k]
    nlinarith only [equation,congrArg (fun (x:ℝ)=>down n c k*x) prev]

theorem crossing_pos (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (hc1:c<1) (s : ℕ) (hs:s<n) :
    0 < crossing n c s := by
  induction s with
  | zero => simp only [crossing,down];positivity
  | succ s ih =>
    have p : 0 < n-(s+1) := by omega
    have uf : 0≤up n c (n-(s+1)) := by
      unfold up;apply mul_nonneg _ (by linarith)
      apply sub_nonneg.mpr
      apply (div_le_one (by positivity)).2
      exact_mod_cast Nat.sub_le _ _
    have df : 0<down n c (n-(s+1)) := by unfold down;positivity
    rw [crossing];apply div_pos _ df
    have h0:=ih (by omega);positivity
end BirthDeathMean

namespace BirthDeathMean
open OMA.S_mo_259331 Finset Filter Topology

private lemma weight_pos (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (hc1 : c<1)
    (k : ℕ) (hk : k≤n) :
    0≤up n c k ∧ 0≤down n c k ∧ 0≤1-up n c k-down n c k := by
  have R : (k:ℝ)/n≤1 := (div_le_one (by positivity)).2 (by exact_mod_cast hk)
  have z : 0≤(k:ℝ)/n := by positivity
  unfold up down
  rw [mul_div_assoc]
  refine ⟨mul_nonneg (by linarith) (by linarith),by positivity,?_⟩
  nlinarith [mul_nonneg (show 0≤1-c by linarith) z,mul_nonneg hc.le (show 0≤1-(k:ℝ)/n by linarith)]

theorem expected_time (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (hc1 : c<1)
    (k : ℕ) (hk : k≤n) : HasSum (fun t=>survival n c t k) (mean n c k) := by
  let F:=mean n c
  let P:=survival n c
  have inc (i : ℕ) (hi:i<n) : F i<F (i+1) := by
    dsimp only [F,mean];rw [sum_range_succ];apply lt_add_of_pos_right
    apply crossing_pos n c hn hc hc1;omega
  have mono (i j : ℕ) (hij:i≤j) (hj:j≤n) : F i≤F j := by
    induction j with
    | zero =>
      have eq : i=0 := by omega
      rw [eq]
    | succ j ih =>
      by_cases h:i=j+1
      · rw [h]
      · exact (ih (by omega) (by omega)).trans (inc j (by omega)).le
  have F0 : F 0=0 := by simp [F,mean]
  have nn (i : ℕ) (hi:i≤n) : 0≤F i := F0 ▸ mono 0 i (by omega) hi
  let S:=fun T i=>∑ t ∈ range T,P t i
  have firststep (T i : ℕ) (hi : i≠0) : S (T+1) i = 1+up n c i*S T (min (i+1) n)+down n c i*S T (i-1)+(1-up n c i-down n c i)*S T i := by
    dsimp only [S,P];rw [Finset.sum_range_succ']
    simp only [survival,kernel,if_neg hi,sum_add_distrib,←mul_sum];ring
  have rem (T i : ℕ) (hi:i≤n) : 0≤F i-S T i ∧ F i-S T i≤F n*P T i := by
    induction T generalizing i with
    | zero =>
      by_cases h:i=0
      · subst i;simp [S,P,survival,F0]
      · simpa [S,P,survival,h] using And.intro (nn i hi) (mono i n hi (le_refl n))
    | succ T ih =>
      by_cases h:i=0
      · subst i;have Z (t : ℕ) : P t 0=0 := by cases t <;> simp [P,survival,kernel]
        simp [S,Z,F0]
      · have W:=weight_pos n c hn hc hc1 i hi
        have Δ:=poisson n c hn hc i (by omega) hi
        change kernel n c F i=F i-1 at Δ
        simp only [kernel,if_neg h] at Δ
        have A:=ih (min (i+1) n) (min_le_right _ _)
        have B:=ih (i-1) (by omega)
        have C:=ih i hi
        rw [firststep T i h]
        change _ ∧ _ ≤ F n * kernel n c (P T) i
        rw [kernel,if_neg h]
        constructor
        · linarith only [Δ,mul_nonneg W.1 A.1,mul_nonneg W.2.1 B.1,mul_nonneg W.2.2 C.1]
        · linarith only [Δ,mul_le_mul_of_nonneg_left A.2 W.1,
            mul_le_mul_of_nonneg_left B.2 W.2.1,mul_le_mul_of_nonneg_left C.2 W.2.2]
  have nonnegative (t i : ℕ) (hi:i≤n) : 0≤P t i := by
    induction t generalizing i with
    | zero => dsimp [P,survival];split <;> norm_num
    | succ t ih =>
      change 0≤kernel n c (P t) i
      by_cases h:i=0
      · simp [kernel,h]
      · rw [kernel,if_neg h];have W:=weight_pos n c hn hc hc1 i hi
        exact add_nonneg (add_nonneg (mul_nonneg W.1 (ih _ (min_le_right _ _)))
          (mul_nonneg W.2.1 (ih _ (by omega)))) (mul_nonneg W.2.2 (ih _ hi))
  obtain ⟨d0,d1,_,tail,_⟩:=BirthDeath.barrier n c hn hc hc1
  have r1 : r n c<1 := by
    unfold r;apply (div_lt_one (by positivity)).mpr;have h : (1:ℝ)≤n := by exact_mod_cast hn
    linarith
  have a0 : 0<1-r n c := by linarith
  have tend : Tendsto (fun t=>P t k) atTop (𝓝 0) := by
    have geo:=tendsto_pow_atTop_nhds_zero_of_lt_one (sub_nonneg.mpr d1.le) (show 1-delta n c<1 by linarith)
    have L:=((geo.const_mul (potential n c k)).div_const (1-r n c))
    apply squeeze_zero (fun t=>nonnegative t k hk) _ (by simpa using L)
    intro t
    apply (le_div_iff₀ a0).2
    simpa [mul_comm] using tail t k hk
  apply (hasSum_iff_tendsto_nat_of_nonneg (fun t=>nonnegative t k hk) _).2
  have zero : Tendsto (fun t=>F k-S t k) atTop (𝓝 0) :=
    squeeze_zero (fun t=>(rem t k hk).1) (fun t=>(rem t k hk).2) (by simpa using tend.const_mul (F n))
  simpa [S,P,F] using (tendsto_const_nhds (x:=F k)).sub zero
end BirthDeathMean
namespace BirthDeathMean
open OMA.S_mo_259331 Finset
/-- Stationary mass of state k for the binomial birth–death chain. -/
noncomputable def binomialMass (n : ℕ) (c : ℝ) (k : ℕ) :=
  (1-c)^k*c^(n-k)*(n.choose k:ℝ)
private lemma balance (n k : ℕ) (c : ℝ) (hk:k<n) :
    binomialMass n c k*up n c k = binomialMass n c (k+1)*down n c (k+1) := by
  have H := Nat.choose_succ_right_eq n k
  have eq : (n.choose (k+1):ℝ)*((k:ℝ)+1)=(n.choose k:ℝ)*((n:ℝ)-k) := by
    have Q := congrArg (fun x:ℕ=>(x:ℝ)) H
    push_cast [Nat.cast_sub hk.le] at Q;exact Q
  have np : (n:ℝ)≠0 := by exact_mod_cast Nat.ne_of_gt (show 0<n by omega)
  unfold binomialMass up down
  rw [show n-k=(n-(k+1))+1 by omega,pow_succ c,pow_succ (1-c)]
  push_cast
  field_simp
  linear_combination -(1-c)^k*(1-c)*c^(n-(k+1))*c*eq

/-- The upward flow at a cut equals the stationary probability above that cut. -/
theorem cut_identity (n : ℕ) (c : ℝ) (hn : 0 < n) (hc : 0 < c)
    (m : ℕ) (hm : m ≤ n) :
    (∑ j ∈ range (m + 1), binomialMass n c j) +
      binomialMass n c m * up n c m * (mean n c (m + 1) - mean n c m) = 1 := by
  let p:=binomialMass n c;let F:=mean n c
  let J:=fun j=>p j*up n c j*(F (j+1)-F j)
  have flow (k:ℕ) (hk:0<k) (kn:k≤n) : J (k-1)-J k=p k := by
    have eq:=poisson n c hn hc k hk kn
    change kernel n c F k=F k-1 at eq
    rw [kernel,if_neg (Nat.ne_of_gt hk)] at eq
    have bal:=balance n (k-1) c (by omega)
    rw [show k-1+1=k by omega] at bal
    dsimp only [J,p];rw [show k-1+1=k by omega,bal]
    by_cases top:k=n
    · have Z : up n c k=0 := by subst k;simp [up,ne_of_gt (show 0<(n:ℝ) by positivity)]
      rw [Z] at eq ⊢;linear_combination -(binomialMass n c k)*eq
    · rw [min_eq_left (by omega)] at eq
      linear_combination -(binomialMass n c k)*eq
  have telesc (m:ℕ) (hm:m≤n) : (∑ j ∈ range m,p (j+1))=J 0-J m := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [sum_range_succ,ih (by omega)]
      have H:=flow (m+1) (by omega) hm
      simp only [Nat.add_one_sub_one] at H;linarith
  have allmass : (∑ k ∈ range (n+1),p k)=1 := by
    simpa [p,binomialMass] using (add_pow (1-c) c n).symm
  rw [sum_range_succ',telesc n (le_refl n)] at allmass
  have Z : up n c n=0 := by simp [up,ne_of_gt (show 0<(n:ℝ) by positivity)]
  have leftPrefix := telesc m hm
  change (∑ j ∈ range (m + 1), p j) + J m = 1
  rw [sum_range_succ', leftPrefix]
  have Jn : J n = 0 := by simp [J,Z]
  rw [Jn, sub_zero] at allmass
  linarith only [allmass]

/-- Even from state one the mean grows exponentially with n for fixed c. -/
theorem from_one (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (hc1 : c<1) :
    mean n c 1=(1-c^n)/((1-c)*c^n) := by
  have h := cut_identity n c hn hc 0 (Nat.zero_le n)
  simp [binomialMass, up, show mean n c 0 = 0 by simp [mean]] at h
  apply (eq_div_iff (mul_ne_zero (by linarith) (pow_ne_zero n hc.ne'))).2
  linarith only [h]

/-- A finite sum for the mean hitting time at every starting state.
Each term is a binomial upper-tail probability divided by the stationary upward flow. -/
theorem mean_closed_form (n : ℕ) (c : ℝ) (hn : 0 < n) (hc : 0 < c) (hc1 : c < 1)
    (k : ℕ) (hk : k ≤ n) :
    mean n c k = ∑ j ∈ range k,
      (1 - ∑ i ∈ range (j + 1), binomialMass n c i) / (binomialMass n c j * up n c j) := by
  induction k with
  | zero => simp [mean]
  | succ k ih =>
    have hkn : k < n := by omega
    have hmass : 0 < binomialMass n c k := by
      have choose : 0 < (n.choose k : ℝ) := by exact_mod_cast Nat.choose_pos hkn.le
      unfold binomialMass
      exact mul_pos (mul_pos (pow_pos (by linarith) _) (pow_pos hc _)) choose
    have hratio : (k : ℝ) / n < 1 :=
      (div_lt_one (by exact_mod_cast hn)).2 (by exact_mod_cast hkn)
    have hup : 0 < up n c k := mul_pos (sub_pos.mpr hratio) (sub_pos.mpr hc1)
    have flow := cut_identity n c hn hc k hkn.le
    have increment : mean n c (k+1) - mean n c k =
        (1 - ∑ i ∈ range (k+1), binomialMass n c i) / (binomialMass n c k * up n c k) := by
      apply (eq_div_iff (mul_pos hmass hup).ne').2
      linarith only [flow]
    rw [sum_range_succ, ← ih hkn.le, ← increment]
    ring

/-- Summing the survival probabilities gives the explicit finite expression. -/
theorem survival_sum_closed_form (n : ℕ) (c : ℝ) (hn : 0 < n) (hc : 0 < c)
    (hc1 : c < 1) (k : ℕ) (hk : k ≤ n) :
    HasSum (fun t => survival n c t k)
      (∑ j ∈ range k, (1 - ∑ i ∈ range (j + 1), binomialMass n c i) /
        (binomialMass n c j * up n c j)) := by
  rw [← mean_closed_form n c hn hc hc1 k hk]
  exact expected_time n c hn hc hc1 k hk

end BirthDeathMean
