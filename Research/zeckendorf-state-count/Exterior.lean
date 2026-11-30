import CarryGeometry
import Mathlib.Tactic.GCongr

namespace A372846.Exterior
open A372846.SmallAutomata A372846.CarryGeometry A372846.SuffixValues
open scoped goldenRatio

noncomputable def m : Bool → ℝ | false => 1 | true => -ψ
noncomputable def mConj : Bool → ℝ | false => 1 | true => -φ

theorem binet_capacity (b : Bool) (r : ℕ) :
    Real.sqrt 5*(Nat.fib (r+2-b.toNat):ℝ)=
      φ^(r+2)*m b-ψ^(r+2)*mConj b := by
  have nz : Real.sqrt 5 ≠ 0 := by positivity
  have cap := (eq_div_iff nz).mp (Real.coe_fib_eq (r+2-b.toNat))
  rw [mul_comm,cap]
  cases b with
  | false =>
    simp [m,mConj]
  | true =>
    simp only [Bool.toNat_true,show r+2-1=r+1 by omega,m,mConj]
    rw [show r+2=(r+1)+1 by omega,pow_succ,pow_succ]
    linear_combination (φ^(r+1)-ψ^(r+1))*Real.goldenRatio_mul_goldenConj

private theorem power_bound (r : ℕ) : |ψ^(r+2)|≤1/2 := by
  have h := Real.goldenConj_neg
  have hg := Real.neg_one_lt_goldenConj
  have sq := Real.goldenConj_sq
  have hs := Real.sq_sqrt (by norm_num : (0:ℝ)≤5)
  have gp := Real.goldenRatio_add_goldenConj
  have diff := Real.goldenRatio_sub_goldenConj
  have hr := Real.sqrt_nonneg (5:ℝ)
  have hroot : (2:ℝ)<Real.sqrt 5 := by nlinarith
  rw [abs_pow,pow_add]
  have p : |ψ|^r≤1 := pow_le_one₀ (abs_nonneg _) (by rw [abs_of_neg h]; linarith)
  calc
    _ ≤ 1 * |ψ|^2 := mul_le_mul_of_nonneg_right p (sq_nonneg _)
    _ ≤ 1 / 2 := by rw [abs_of_neg h]; nlinarith

private theorem cap_conj (b : Bool) : |mConj b| ≤ φ := by
  cases b <;> simp [mConj,abs_of_pos Real.goldenRatio_pos,Real.one_lt_goldenRatio.le]

theorem conjugate_bound {n : ℕ} {s : Raw}
    (h : ∃ a b : Bool, ∃ x y : ℝ,
      window a x ∧ window b y ∧ embed ψ s=y-(n:ℝ)*x) :
    |embed ψ s| ≤ φ*((n:ℝ)+1) := by
  obtain ⟨a,b,x,y,hx,hy,e⟩ := h
  have wide {p : Bool} {z : ℝ} (h : window p z) : |z|≤φ := by
    have w := window_wide h
    rw [abs_le]
    constructor <;> linarith [w.1,w.2,Real.one_lt_goldenRatio]
  rw [e]
  calc
    _ ≤ |y|+|(n:ℝ)*x| := abs_sub _ _
    _ ≤ φ+(n:ℝ)*φ := by
      simp only [abs_mul,abs_of_nonneg (show (0:ℝ)≤(n:ℝ) from Nat.cast_nonneg _)]
      exact add_le_add (wide hy) (mul_le_mul_of_nonneg_left (wide hx) (Nat.cast_nonneg _))
    _ = _ := by ring

/-- Outside the lower real-coordinate edge, every accepted continuation has zero input. -/
theorem input_zero_of_exterior (n r u v : ℕ) (b : Bool) (s : Raw) (hn : 2≤n)
    (hphysical : embed φ s < -m b) (hwindow : |embed ψ s| ≤ φ*((n:ℝ)+1))
    (hcap : v < Nat.fib (r+2-b.toNat))
    (heq : fibCarry s.d s.e r=(n:ℤ)*u-v) : u=0 := by
  by_contra hu
  have hu' : 1≤u := by omega
  have hnat : n+v<n*u+Nat.fib (r+2-b.toNat) := by nlinarith
  have hnat' : (n:ℝ)+v<n*u+Nat.fib (r+2-b.toNat) := by exact_mod_cast hnat
  have hd := binet_carry s r
  have he : (fibCarry s.d s.e r:ℝ)=(n:ℝ)*u-v := by exact_mod_cast heq
  have hp : 0<Real.sqrt 5 := by positivity
  have hg : 0<φ^(r+2) := pow_pos Real.goldenRatio_pos _
  have hh : Real.sqrt 5*(n:ℝ) <
      φ^(r+2)*(embed φ s+m b)-ψ^(r+2)*(embed ψ s+mConj b) := by
    have e := (eq_div_iff hp.ne').mp hd
    have f := binet_capacity b r
    have lt := mul_lt_mul_of_pos_left (show (n:ℝ)<(fibCarry s.d s.e r:ℝ)+
      Nat.fib (r+2-b.toNat) by linarith) hp
    nlinarith only [lt,e,f]
  have hneg := mul_neg_of_pos_of_neg hg (show embed φ s+m b<0 by linarith)
  have hsum : |embed ψ s+mConj b| ≤ φ*((n:ℝ)+1)+φ :=
    (abs_add_le _ _).trans (add_le_add hwindow (cap_conj b))
  have herr : |ψ^(r+2)*(embed ψ s+mConj b)| ≤ (1/2)*(φ*((n:ℝ)+1)+φ) := by
    rw [abs_mul]
    exact mul_le_mul (power_bound r) hsum (abs_nonneg _) (by norm_num)
  have bound := (abs_le.mp herr).1
  have hr := Real.sq_sqrt (by norm_num : (0:ℝ)≤5)
  have rp := Real.sqrt_nonneg (5:ℝ)
  have hs : (2:ℝ)<Real.sqrt 5 := by nlinarith
  have ng : (n:ℝ)≥2 := by exact_mod_cast hn
  have gap := mul_lt_mul_of_pos_right Real.goldenRatio_lt_two (show 0<(n:ℝ)+2 by linarith)
  have gap' := mul_lt_mul_of_pos_right hs (show 0<(n:ℝ) by linarith)
  nlinarith only [hh,hneg,bound,gap,gap',ng]


/-- The upper real-coordinate edge excludes every accepting suffix. -/
theorem below_upper_of_accept (n r u v : ℕ) (a : Bool) (s : Raw) (hn : 5≤n)
    (hwindow : |embed ψ s| ≤ φ*((n:ℝ)+1)) (hcap : u < Nat.fib (r+2-a.toNat))
    (heq : fibCarry s.d s.e r=(n:ℤ)*u-v) : embed φ s < (n:ℝ)*m a := by
  by_contra! hz
  have hu : u+1≤Nat.fib (r+2-a.toNat) := by omega
  have hn' : (5:ℝ)≤n := by exact_mod_cast hn
  have hu' : (u:ℝ)+1≤Nat.fib (r+2-a.toNat) := by exact_mod_cast hu
  have hp : 0<Real.sqrt 5 := by positivity
  have hg : 0<φ^(r+2) := pow_pos Real.goldenRatio_pos _
  have hd := (eq_div_iff hp.ne').mp (binet_carry s r)
  have he : (fibCarry s.d s.e r:ℝ)=(n:ℝ)*u-v := by exact_mod_cast heq
  have hval := mul_le_mul_of_nonneg_left hu' (Nat.cast_nonneg n : 0≤(n:ℝ))
  have hv : (0:ℝ)≤v := Nat.cast_nonneg _
  have hdv : (fibCarry s.d s.e r:ℝ)-(n:ℝ)*Nat.fib (r+2-a.toNat) ≤ -(n:ℝ) := by
    nlinarith only [hval,he,hv]
  have hreal := mul_nonneg hg.le (sub_nonneg.mpr hz)
  have hc := binet_capacity a r
  have elim : φ^(r+2)*(embed φ s-(n:ℝ)*m a)-ψ^(r+2)*(embed ψ s-(n:ℝ)*mConj a)
      ≤ -(Real.sqrt 5*(n:ℝ)) := by
    have h := mul_le_mul_of_nonneg_left hdv hp.le
    linear_combination h - hd + (n:ℝ)*hc
  have hsum : |embed ψ s-(n:ℝ)*mConj a| ≤ φ*((n:ℝ)+1)+(n:ℝ)*φ := by
    calc _ ≤ |embed ψ s|+|(n:ℝ)*mConj a| := abs_sub _ _
         _ ≤ _ := by
           simp only [abs_mul,abs_of_nonneg (show (0:ℝ)≤(n:ℝ) from Nat.cast_nonneg _)]
           exact add_le_add hwindow (mul_le_mul_of_nonneg_left (cap_conj a) (Nat.cast_nonneg _))
  have herr : |ψ^(r+2)*(embed ψ s-(n:ℝ)*mConj a)| ≤ (1/2)*(φ*((n:ℝ)+1)+(n:ℝ)*φ) := by
    rw [abs_mul]
    exact mul_le_mul (power_bound r) hsum (abs_nonneg _) (by norm_num)
  have bound := (abs_le.mp herr).2
  have hr := Real.sq_sqrt (by norm_num : (0:ℝ)≤5)
  have rp := Real.sqrt_nonneg (5:ℝ)
  have hs : (11/5:ℝ)<Real.sqrt 5 := by nlinarith
  have gap := mul_lt_mul_of_pos_right Real.goldenRatio_lt_two (show 0<2*(n:ℝ)+1 by linarith)
  have gap' := mul_lt_mul_of_pos_right hs (show 0<(n:ℝ) by linarith)
  nlinarith only [elim,hreal,bound,gap,gap',hn']


/-- Exact strip condition behind the geometric phase count. Multiplication by
the positive real power avoids division, including for an empty continuation. -/
theorem suffix_strip (r v : ℕ) (b : Bool) (s : Raw)
    (hv : v < Nat.fib (r+2-b.toNat)) (he : fibCarry s.d s.e r=-(v:ℤ)) :
    0 ≤ φ^(r+2)*(-embed φ s)+ψ^(r+2)*embed ψ s ∧
    φ^(r+2)*(-embed φ s)+ψ^(r+2)*embed ψ s < φ^(r+2)*m b := by
  have hp : 0<Real.sqrt 5 := by positivity
  have hd := (eq_div_iff hp.ne').mp (binet_carry s r)
  have he' : (fibCarry s.d s.e r:ℝ)=-(v:ℝ) := by exact_mod_cast he
  have eq : φ^(r+2)*(-embed φ s)+ψ^(r+2)*embed ψ s = Real.sqrt 5*v := by
    rw [he'] at hd
    linarith only [hd]
  rw [eq]
  refine ⟨mul_nonneg hp.le (Nat.cast_nonneg _),?_⟩
  have hs := binet_capacity b r
  have hv' : (v:ℝ)+1≤Nat.fib (r+2-b.toNat) := by
    exact_mod_cast (show v+1≤Nat.fib (r+2-b.toNat) by omega)
  have hk := mul_le_mul_of_nonneg_left hv' hp.le
  have err : |ψ^(r+2)*mConj b| ≤ 1/2*φ := by
    rw [abs_mul]
    exact mul_le_mul (power_bound r) (cap_conj b) (abs_nonneg _) (by norm_num)
  have low := (abs_le.mp err).1
  have root := Real.sq_sqrt (by norm_num : (0:ℝ)≤5)
  have gap : (1:ℝ)<Real.sqrt 5 := by nlinarith [Real.sqrt_nonneg (5:ℝ)]
  nlinarith only [hs,hk,low,Real.goldenRatio_lt_two,gap]

theorem exterior_sign (r v : ℕ) (b : Bool) (s : Raw)
    (hx : embed φ s < -m b) (hv : v < Nat.fib (r+2-b.toNat))
    (he : fibCarry s.d s.e r=-(v:ℤ)) : ψ^(r+2)*embed ψ s<0 := by
  have lt := (suffix_strip r v b s hv he).2
  have mg := mul_lt_mul_of_pos_left (show m b < -embed φ s by linarith)
    (pow_pos Real.goldenRatio_pos (r+2))
  linarith


/-- Two elements of a geometric sequence in the accepted strip force its
physical width bound. The smaller magnitude can be at most q times the larger. -/
theorem two_lengths_width {w m q small large : ℝ} (hq : 0≤q) (hq' : q<1)
    (hsmall : w-m≤small) (hlarge : large≤w) (hgap : small≤q*large) :
    w≤m/(1-q) := by
  apply (le_div_iff₀ (sub_pos.mpr hq')).mpr
  have bound := mul_le_mul_of_nonneg_left hlarge hq
  nlinarith only [hsmall,hgap,bound]

/-- When the largest available magnitude is at most s*m, the narrow
phase-bin cover has width q*s*m. -/
theorem narrow_phase_width {w m q s small large : ℝ} (hq : 0≤q)
    (hsmall : w-m≤small) (hlarge : large≤s*m) (hgap : small≤q*large) :
    w≤m+q*s*m := by
  have bound := mul_le_mul_of_nonneg_left hlarge hq
  nlinarith only [hsmall,hgap,bound]

end A372846.Exterior
