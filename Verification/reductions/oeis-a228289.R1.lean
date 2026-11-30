import OMAStatements.S_oeis_a228289



namespace HankelPrime
open Finset

/-- A matrix with an isolated row and column modulo p supplies two factors of p
when their common entry vanishes modulo p². -/
theorem square_dvd_det {I : Type*} [Fintype I] [DecidableEq I]
    (A : Matrix I I ℤ) (e : I) (p : ℤ)
    (hr : ∀ j, p ∣ A e j) (hc : ∀ i, p ∣ A i e) (he : p^2 ∣ A e e) :
    p^2 ∣ A.det := by
  classical
  rw [Matrix.det_apply]
  apply dvd_sum
  intro σ _
  simp only [Units.smul_def, zsmul_eq_mul]
  apply dvd_mul_of_dvd_right
  let f (i : I) := A (σ i) i
  change p^2 ∣ ∏ i, f i
  rw [←prod_erase_mul univ f (mem_univ e)]
  by_cases fix : σ e=e
  · apply dvd_mul_of_dvd_right
    simpa [f,fix] using he
  · have mem : σ.symm e ∈ univ.erase e := by
      apply mem_erase.mpr
      refine ⟨?_,mem_univ _⟩
      intro h
      exact fix ((congrArg σ h).symm.trans (σ.apply_symm_apply e))
    have hd : p ∣ f (σ.symm e) := by simpa [f] using hr (σ.symm e)
    rw [pow_two]
    exact mul_dvd_mul (hd.trans (dvd_prod_of_mem f mem)) (hc (σ e))

/-- Constant antidiagonal with zeros beyond it. This works over a commutative
ring, in particular over the integers modulo p². -/
theorem anti_det {R : Type*} [CommRing R] (n : ℕ) (A : Matrix (Fin n) (Fin n) R) (c : R)
    (hz : ∀ i j : Fin n, n ≤ i.val+j.val → A i j=0)
    (hc : ∀ i j : Fin n, i.val+j.val+1=n → A i j=c) :
    A.det=(-1)^(n.choose 2)*c^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Matrix.det_succ_row A (Fin.last n),sum_eq_single (0 : Fin (n+1))]
    · simp only [Fin.val_last,Fin.val_zero,add_zero,Fin.succAbove_last,Fin.succAbove_zero]
      rw [hc _ _ (by simp)]
      let B := A.submatrix Fin.castSucc Fin.succ
      have z (i j : Fin n) (h : n ≤ i.val+j.val) : B i j=0 := by
        apply hz; simp; omega
      have v (i j : Fin n) (h : i.val+j.val+1=n) : B i j=c := by
        apply hc; simp; omega
      rw [ih B z v, Nat.choose_succ_succ n 1, Nat.choose_one_right,pow_add,pow_succ c]
      ring
    · intro j _ hj
      have pos : 0<j.val := Nat.pos_of_ne_zero (fun h => hj (Fin.ext h))
      rw [hz _ j (by simp; omega)]; simp
    · simp

/-- Coefficients of the Rogers series after translation of the Domb moments by 4. -/
def rogersTerm (n k : ℕ) : ℕ :=
  if 2*k≤n ∧ n≤3*k then
    (2*k).choose k ^ 2 * (3*k).choose k * k.choose (n-2*k) * 4^(n-2*k)
  else 0

def centeredDomb (n : ℕ) : ℕ := ∑ k ∈ range (n/2+1), rogersTerm n k

theorem inert_row {p : ℕ} (hp : p.Prime) (hi : p%3=2) (n : ℕ)
    (low : p-1≤n) (high : n≤2*p-2) : p ∣ centeredDomb n := by
  apply dvd_sum
  intro k hk
  simp only [mem_range] at hk
  unfold rogersTerm
  split_ifs with h
  · have kp : k<p := by omega
    have triple : p≤3*k := by omega
    by_cases carry : p≤2*k
    · have d := hp.dvd_choose (a:=k) (b:=2*k) kp (by omega) carry
      exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_pow d (by decide)) _) _) _
    · have d := hp.dvd_choose (a:=k) (b:=3*k) kp (by omega) triple
      exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right d _) _) _
  · exact dvd_zero _

theorem inert_corner {p : ℕ} (hp : p.Prime) (large : 5≤p) :
    p^2 ∣ centeredDomb (2*p-2) := by
  apply dvd_sum
  intro k hk
  simp only [mem_range] at hk
  unfold rogersTerm
  split_ifs with h
  · have d := hp.dvd_choose (a:=k) (b:=2*k) (by omega) (by omega) (by omega)
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd d 2) _) _) _
  · exact dvd_zero _

def hankel (v : ℕ → ℤ) (n : ℕ) : Matrix (Fin n) (Fin n) ℤ := fun i j => v (i.val+j.val)

theorem centered_inert {p : ℕ} (hp : p.Prime) (hi : p%3=2) (large : 5≤p) :
    (p:ℤ)^2 ∣ (hankel (fun n => (centeredDomb n : ℤ)) p).det := by
  let e : Fin p := ⟨p-1,by omega⟩
  apply square_dvd_det _ e
  · intro j
    change (p:ℤ) ∣ (centeredDomb (p-1+j.val) : ℤ)
    exact_mod_cast inert_row hp hi _ (by omega) (by have := j.isLt; omega)
  · intro i
    change (p:ℤ) ∣ (centeredDomb (i.val+(p-1)) : ℤ)
    exact_mod_cast inert_row hp hi _ (by omega) (by have := i.isLt; omega)
  · change (p:ℤ)^2 ∣ (centeredDomb (p-1+(p-1)) : ℤ)
    rw [show p-1+(p-1)=2*p-2 by omega]
    exact_mod_cast inert_corner hp large

open Polynomial
open scoped Polynomial

/-- A monic polynomial change of basis preserves an integer moment determinant. -/
theorem basis_det (n : ℕ) (L : ℤ[X] →ₗ[ℤ] ℤ) (b : Fin n → ℤ[X])
    (hd : ∀ i, (b i).natDegree=i.val) (hm : ∀ i, (b i).Monic) :
    (Matrix.of fun i j => L (b i*b j)).det =
      (hankel (fun k => L (X^k)) n).det := by
  let B : Matrix (Fin n) (Fin n) ℤ := Matrix.of fun i j => (b j).coeff i
  let H := hankel (fun k => L (X^k)) n
  have basis (j : Fin n) : b j=∑ k : Fin n, C ((b j).coeff k.val)*X^k.val := by
    rw [Fin.sum_univ_eq_sum_range (fun k => C ((b j).coeff k)*X^k)]
    exact (b j).as_sum_range_C_mul_X_pow' (by rw [hd]; exact j.isLt)
  have pair (i j : Fin n) : L (b i*b j) =
      ∑ v : Fin n, ∑ u : Fin n, (b i).coeff u.val * L (X^(u.val+v.val)) * (b j).coeff v.val := by
    conv_lhs => rw [basis j,mul_sum,map_sum]
    apply sum_congr rfl
    intro v _
    conv_lhs => rw [basis i,sum_mul,map_sum]
    apply sum_congr rfl
    intro u _
    rw [show C ((b i).coeff u.val)*X^u.val*(C ((b j).coeff v.val)*X^v.val)=
        ((b i).coeff u.val*(b j).coeff v.val) • (X^(u.val+v.val) : ℤ[X]) by
      rw [smul_eq_C_mul,map_mul,pow_add]; ring,map_smul]
    simp [mul_comm,mul_left_comm,mul_assoc]
  have fact : Matrix.of (fun i j => L (b i*b j)) = B.transpose*H*B := by
    ext i j
    simpa [B,H,hankel,Matrix.mul_apply,sum_mul] using pair i j
  have detB : B.det=1 := Matrix.det_matrixOfPolynomials b hd hm
  rw [fact, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, detB, one_mul, mul_one]

theorem translate_det (n : ℕ) (L : ℤ[X] →ₗ[ℤ] ℤ) (c : ℤ) :
    (hankel (fun k => L ((X+C c)^k)) n).det = (hankel (fun k => L (X^k)) n).det := by
  let b (j : Fin n) : ℤ[X] := (X+C c)^j.val
  have hd (j : Fin n) : (b j).natDegree=j.val := by simp only [b,natDegree_pow,natDegree_X_add_C,mul_one]
  have hm (j : Fin n) : (b j).Monic := (monic_X_add_C _).pow _
  have he : hankel (fun k => L ((X+C c)^k)) n = Matrix.of (fun i j => L (b i*b j)) := by
    ext i j
    change L ((X+C c)^(i.val+j.val))=L ((X+C c)^i.val*(X+C c)^j.val)
    rw [pow_add]
  exact he ▸ basis_det n L b hd hm

/-- Pascal's rule expresses the complete row preceding a prime modulo that prime. -/
theorem choose_prime_pred {p : ℕ} (hp : p.Prime) (k : ℕ) (hk : k<p) :
    ((p-1).choose k : ZMod p) = (-1)^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have dh := hp.dvd_choose_self (k:=k+1) (by omega) hk
    have hzero := (ZMod.natCast_eq_zero_iff _ _).mpr dh
    have hp1 : p-1+1=p := by have := hp.pos; omega
    have hpas := Nat.choose_succ_succ' (p-1) k
    rw [hp1] at hpas
    rw [hpas,Nat.cast_add,ih (by omega)] at hzero
    rw [pow_succ]
    linear_combination hzero

/-- Lifting an element congruent to 1 mod p to its p-th power gives 1 mod p². -/
theorem power_lift (p : ℕ) (z : ℤ) (hz : (p:ℤ) ∣ z-1) :
    (z : ZMod (p^2))^p=1 := by
  obtain ⟨k,h⟩ := hz
  let t : ZMod (p^2) := (p:ℕ)
  have t2 : t*t=0 := by
    change (p:ZMod (p^2))*(p:ZMod (p^2))=0
    rw [←pow_two,←Nat.cast_pow,ZMod.natCast_self]
  have zform : (z:ZMod (p^2))=1+t*(k:ℤ) := by
    have eq : z=1+(p:ℤ)*k := by omega
    rw [eq]; push_cast; rfl
  have expand (i : ℕ) : (1+t*(k:ℤ))^i=1+(i:ZMod (p^2))*t*(k:ℤ) := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ (1+t*(k:ℤ)) i,ih,Nat.cast_succ]
      linear_combination (norm := ring) (i:ZMod (p^2))*(k:ℤ)^2*t2
  rw [zform,expand]
  change 1+(t*t)*(k:ℤ)=1
  rw [t2,zero_mul,add_zero]

def centeredCLF (n : ℕ) : ℤ := if n%2=0 then 2^n*(n.choose (n/2):ℤ)^2 else 0

theorem clf_high {p : ℕ} (hp : p.Prime) (n : ℕ) (h1 : p≤n) (h2 : n≤2*p-2) :
    (p:ℤ)^2 ∣ centeredCLF n := by
  unfold centeredCLF
  split_ifs with h
  · have pos := hp.pos
    have d := hp.dvd_choose (a:=n/2) (b:=n) (by omega) (by omega) h1
    have dz : (p:ℤ) ∣ (n.choose (n/2):ℤ) := by exact_mod_cast d
    exact dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd dz 2) _
  · exact dvd_zero _

theorem centered_clf {p : ℕ} (hp : p.Prime) (odd : p≠2) :
    (hankel centeredCLF p).det ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2] := by
  letI : Fact p.Prime := ⟨hp⟩
  have po : p%2=1 := by have := hp.eq_two_or_odd; omega
  have diagonal : (centeredCLF (p-1) : ZMod p)=1 := by
    have nz : (2:ZMod p)≠0 := by
      have h : ¬p ∣ 2 := fun d => odd ((Nat.dvd_prime Nat.prime_two).mp d |>.resolve_left hp.ne_one)
      exact_mod_cast (ZMod.natCast_eq_zero_iff 2 p).not.mpr h
    simp only [centeredCLF,if_pos (show (p-1)%2=0 by omega), Int.cast_mul,Int.cast_pow,
      Int.cast_ofNat,Int.cast_natCast,ZMod.pow_card_sub_one_eq_one nz,one_mul]
    rw [choose_prime_pred hp _ (by omega),←pow_mul,Nat.mul_comm,pow_mul]
    norm_num
  have zd : (p:ℤ) ∣ centeredCLF (p-1)-1 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
    simpa [diagonal]
  let M := hankel centeredCLF p
  let f := Int.castRingHom (ZMod (p^2))
  have hv (i j : Fin p) (h : p ≤ i.val+j.val) : (M.map f) i j=0 := by
    change ((centeredCLF (i.val+j.val):ℤ):ZMod (p^2))=0
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
    norm_cast
    exact clf_high hp _ h (by have := i.isLt; have := j.isLt; omega)
  have hd (i j : Fin p) (h : i.val+j.val+1=p) :
      (M.map f) i j = (centeredCLF (p-1):ZMod (p^2)) := by
    change ((centeredCLF (i.val+j.val):ℤ):ZMod (p^2))=_
    rw [show i.val+j.val=p-1 by omega]
  have hdet := anti_det p (M.map f) _ hv hd
  rw [power_lift p _ zd,mul_one] at hdet
  have hmap : f M.det=(M.map f).det := f.map_det M
  rw [←hmap] at hdet
  have idx : p.choose 2=p*((p-1)/2) := by
    rw [Nat.choose_two_right,show p-1=2*((p-1)/2) by omega]
    rw [←Nat.mul_assoc,Nat.mul_comm p 2,Nat.mul_assoc,Nat.mul_div_cancel_left _ (by decide : 0<2)]
    simp
  rw [idx,pow_mul,show (-1:ZMod (p^2))^p= -1 by
    exact (Odd.neg_one_pow ((Nat.odd_iff.mpr po)))] at hdet
  have res := (ZMod.intCast_eq_intCast_iff M.det ((-1)^((p-1)/2)) (p^2)).mp (by simpa [f] using hdet)
  simpa [M] using res

end HankelPrime

namespace HankelMoments
open Finset Polynomial
open scoped Polynomial
abbrev E := ℤ × ℤ
abbrev A := AddMonoidAlgebra ℤ E
noncomputable section

def mon (v : E) : A := AddMonoidAlgebra.single v 1

@[simp] theorem mon_mul (u v : E) : mon u*mon v=mon (u+v) := by simp [mon]
@[simp] theorem mon_pow (u : E) (k : ℕ) : mon u^k=mon (k • u) := by simp [mon]
@[simp] theorem mon_zero : mon 0=1 := rfl

def ct : A →ₗ[ℤ] ℤ := (Finsupp.lapply 0).comp (AddMonoidAlgebra.coeffLinearEquiv ℤ).toLinearMap

theorem ct_mon (v : E) : ct (mon v) = if v=0 then 1 else 0 := by
  change (AddMonoidAlgebra.single v (1:ℤ)).coeff (0:E)=_
  exact Finsupp.single_apply

theorem binomial (u : E) (m : ℕ) :
    (mon u+1)^m = ∑ i ∈ range (m+1), (m.choose i : ℤ) • mon (i • u) := by
  rw [add_pow]
  apply sum_congr rfl
  intro i _
  simp [Algebra.smul_def,mul_comm]

theorem ct_two (v u w : E) (m n : ℕ) :
    ct (mon v*(mon u+1)^m*(mon w+1)^n) =
    ∑ i ∈ range (m+1), ∑ j ∈ range (n+1),
      if v+i • u+j • w=0 then (m.choose i : ℤ)*(n.choose j : ℤ) else 0 := by
  rw [binomial,binomial]
  rw [mul_sum (range (m+1)) _ (mon v),sum_mul,map_sum]
  apply sum_congr rfl
  intro i _
  rw [mul_sum,map_sum]
  apply sum_congr rfl
  intro j _
  simp only [mul_smul_comm,smul_mul_assoc,mon_mul,map_smul,ct_mon,smul_eq_mul]
  split <;> simp [mul_comm]

def posX : E := (1,0)
def posY : E := (0,1)
def block (v : E) : A := mon (-v)*(mon v+1)^2

theorem block_pow (v : E) (k : ℕ) : block v^k=mon (k • (-v))*(mon v+1)^(2*k) := by
  rw [block,mul_pow,mon_pow,pow_mul]

theorem ct_blocks (k l : ℕ) :
    ct (block posX^k * block posY^l) = ((2*k).choose k : ℤ)*((2*l).choose l : ℤ) := by
  rw [block_pow,block_pow,show mon (k • (-posX))*(mon posX+1)^(2*k)*
      (mon (l • (-posY))*(mon posY+1)^(2*l)) =
      (mon (k • (-posX))*mon (l • (-posY)))*(mon posX+1)^(2*k)*(mon posY+1)^(2*l) by ring,
      mon_mul,ct_two]
  rw [sum_eq_single k]
  · rw [sum_eq_single l]
    · simp [posX,posY,Prod.ext_iff]
    · intro j _ hj
      rw [if_neg]; intro eq; apply hj
      have h := congrArg Prod.snd eq
      simp [posX,posY] at h; omega
    · simp [show l<2*l+1 by omega]
  · intro i _ hi
    apply sum_eq_zero
    intro j _
    rw [if_neg]; intro eq; apply hi
    have h := congrArg Prod.fst eq
    simp [posX,posY] at h; omega
  · simp [show k<2*k+1 by omega]

def cardinal (n : ℕ) : ℤ :=
  2^n * ∑ k ∈ range (n+1), (n.choose k : ℤ)*((2*k).choose k : ℤ)*((2*(n-k)).choose (n-k) : ℤ)

def raw : A := 2*(block posX+block posY)

theorem ct_raw (n : ℕ) : ct (raw^n) = cardinal n := by
  rw [raw,mul_pow,show (2:A)^n*(block posX+block posY)^n =
        ((2:ℤ)^n) • ((block posX+block posY)^n) by simp [Algebra.smul_def],
    map_smul,smul_eq_mul,cardinal]
  apply congrArg ((2:ℤ)^n*·)
  rw [add_pow,map_sum]
  apply sum_congr rfl
  intro k _
  rw [show block posX^k * block posY^(n-k) * (n.choose k:A) =
    (n.choose k : ℤ) • (block posX^k * block posY^(n-k)) by simp [Algebra.smul_def,mul_comm],
    map_smul,smul_eq_mul,ct_blocks]
  ring

def walker : A := mon posY*(mon (posX-posY)+1)*(mon (-(posX+posY))+1)

theorem block_expand (v : E) : block v=mon v+mon (-v)+2 := by
  rw [block,show (mon v+1)^2=mon v*mon v+1+(mon v+mon v) by ring]
  simp only [mul_add,mul_one,←mul_assoc,mon_mul,neg_add_cancel,mon_zero,one_mul]
  ring

theorem factor : raw=8+2*walker := by
  rw [raw,walker,block_expand,block_expand]
  simp only [mul_add,mul_one,add_mul,mon_mul]
  have a : posY+(posX-posY)=posX := by abel
  have b : posX+ -(posX+posY) = -posY := by abel
  have c : posY+ -(posX+posY) = -posX := by abel
  rw [a,b,c]
  ring

theorem ct_walker (n : ℕ) :
    ct (walker^n) = if n%2=0 then (n.choose (n/2):ℤ)^2 else 0 := by
  rw [walker,mul_pow,mul_pow,mon_pow,ct_two]
  have eqzero (i j : ℕ) : n • posY+i • (posX-posY)+j • (-(posX+posY))=0 ↔
      n%2=0 ∧ i=n/2 ∧ j=n/2 := by
    simp [posX,posY,Prod.ext_iff]
    omega
  simp_rw [eqzero]
  by_cases h : n%2=0
  · rw [if_pos h]
    simp only [h,true_and]
    rw [sum_eq_single (n/2)]
    · simp [sq,show n/2<n+1 by omega]
    · intro i _ hi
      simp [hi]
    · simp [show n/2<n+1 by omega]
  · simp [h]

def moment : ℤ[X] →ₗ[ℤ] ℤ := ct.comp (aeval (2*walker)).toLinearMap

theorem moment_shift (n : ℕ) : moment ((X+C 8)^n)=cardinal n := by
  change ct (aeval (2*walker) ((X+C 8)^n))=_
  rw [map_pow,map_add,aeval_X,aeval_C,←ct_raw,factor]
  congr 2
  simp [add_comm]

theorem moment_center (n : ℕ) :
    moment (X^n) = if n%2=0 then 2^n*(n.choose (n/2):ℤ)^2 else 0 := by
  change ct (aeval (2*walker) (X^n))=_
  rw [map_pow,aeval_X,mul_pow,
    show (2:A)^n*walker^n=((2:ℤ)^n) • walker^n by simp [Algebra.smul_def],map_smul,
    ct_walker,smul_eq_mul]
  split <;> simp

end
end HankelMoments

namespace HankelPrime
open Polynomial Finset
open scoped Polynomial

/-- The original binomial sum for the Catalan–Larcombe–French sequence. -/
theorem clf_congruence (p : ℕ) (hp : p.Prime) (odd : p≠2) :
    (hankel HankelMoments.cardinal p).det ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2] := by
  have raw : (fun k => HankelMoments.moment ((X+C 8)^k))=HankelMoments.cardinal :=
    funext HankelMoments.moment_shift
  have center : (fun k => HankelMoments.moment (X^k))=centeredCLF := funext HankelMoments.moment_center
  have det := translate_det p HankelMoments.moment 8
  rw [raw,center] at det
  rw [det]
  exact centered_clf hp odd

noncomputable def rogersFunctional : ℤ[X] →ₗ[ℤ] ℤ :=
  (basisMonomials ℤ).constr ℤ (fun k => (centeredDomb k:ℤ))

theorem rogers_X (k : ℕ) : rogersFunctional (X^k)=(centeredDomb k:ℤ) := by
  have h := (basisMonomials ℤ).constr_basis (S:=ℤ) (fun j => (centeredDomb j:ℤ)) k
  simpa only [rogersFunctional,coe_basisMonomials,monomial_one_right_eq_X_pow] using h

theorem rogers_shift (n : ℕ) :
    rogersFunctional ((X+C 4)^n)=
    ∑ k ∈ range (n+1), (n.choose k:ℤ)*4^(n-k)*(centeredDomb k:ℤ) := by
  rw [add_pow,map_sum]
  apply sum_congr rfl
  intro k _
  have poly : (X:ℤ[X])^k*C 4^(n-k)*(n.choose k:ℤ[X]) =
      ((n.choose k:ℤ)*4^(n-k)) • X^k := by
    simp [smul_eq_C_mul,mul_comm,mul_left_comm,mul_assoc]
  rw [poly,map_smul,smul_eq_mul,rogers_X]

theorem inert_from_rogers (D : ℕ → ℤ)
    (identity : ∀ n, D n=∑ k ∈ range (n+1), (n.choose k:ℤ)*4^(n-k)*(centeredDomb k:ℤ))
    {p : ℕ} (hp : p.Prime) (hi : p%3=2) (large : 5≤p) :
    (p:ℤ)^2 ∣ (hankel D p).det := by
  have raw : (fun k => rogersFunctional ((X+C 4)^k))=D := funext fun k => (rogers_shift k).trans (identity k).symm
  have det := translate_det p rogersFunctional 4
  rw [raw,show (fun k => rogersFunctional (X^k)) = (fun k => (centeredDomb k:ℤ)) from funext rogers_X] at det
  rw [det]
  exact centered_inert hp hi large

end HankelPrime
namespace OMA.R_oeis_a228289_R1
open OMA.S_oeis_a228289 Finset

/-- The truncated Domb sum evaluated by Mao and Liu. -/
noncomputable def scalarSum (p : ℕ) : ZMod (p^2) :=
  ∑ k ∈ range p, (domb k:ZMod (p^2))*(4:ZMod (p^2))⁻¹^k

/-- The remaining split-prime determinant-to-scalar comparison. -/
def H1 : Prop := ∀ p : ℕ, p.Prime → p%3=1 →
    (a p:ZMod (p^2)) = (-1)^((p-1)/2)*scalarSum p

/-- Mao–Liu's scalar supercongruence, specialized to modulus p². -/
def H2 : Prop := ∀ p : ℕ, p.Prime → p%3=1 → ∀ x y : ℤ, (p:ℤ)=x^2+3*y^2 →
    scalarSum p = ((4*x^2-2*(p:ℤ):ℤ):ZMod (p^2))

/-- Rogers's generating function after the translation u=t/(1+4t). -/
def H3 : Prop := ∀ n, domb n=∑ k ∈ range (n+1),
    (n.choose k:ℤ)*4^(n-k)*(HankelPrime.centeredDomb k:ℤ)

theorem main : H1 → H2 → H3 → type_of% @OMA.S_oeis_a228289.main := by
  intro det scalar identity
  refine ⟨?_,?_,?_⟩
  · intro p hp hi x y hxy
    have h := det p hp hi
    rw [scalar p hp hi x y hxy] at h
    have h' := (ZMod.intCast_eq_intCast_iff (a p)
        ((-1)^((p-1)/2)*(4*x^2-2*p)) (p^2)).mp (by push_cast; simpa using h)
    simpa using h'
  · intro p hp hi
    apply Int.modEq_zero_iff_dvd.mpr
    by_cases h : p=2
    · subst p
      change (2:ℤ)^2 ∣ (a 2)
      have val : a 2=12 := by norm_num [a,hankelDet,Matrix.det_fin_two,domb,Finset.sum_range_succ]
      rw [val]; decide
    · have large : 5≤p := by have := hp.two_le; omega
      exact HankelPrime.inert_from_rogers domb identity hp hi large
  · intro p hp h
    exact HankelPrime.clf_congruence p hp h
end OMA.R_oeis_a228289_R1
