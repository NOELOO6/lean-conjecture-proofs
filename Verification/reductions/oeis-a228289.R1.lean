import OMAStatements.S_oeis_a228289

/-! Sun's prime-square determinant conjectures. H1 is the split-prime
determinant comparison. H2 is the known scalar theorem of Mao and Liu.
H3 comes from the Rogers series translated by 4. H4 is an exact
constant-term identity for the Catalan–Larcombe–French sequence. -/
namespace OMA.R_oeis_a228289_R1
open OMA.S_oeis_a228289 Finset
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

theorem clf_high {p : ℕ} (hp : p.Prime) (n : ℕ) (h1 : p≤n) (h2 : n≤2*p-2) :
    (p:ℤ)^2 ∣ (fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) n := by
  dsimp only
  split_ifs with h
  · have pos := hp.pos
    have d := hp.dvd_choose (a:=n/2) (b:=n) (by omega) (by omega) h1
    have dz : (p:ℤ) ∣ (n.choose (n/2):ℤ) := by exact_mod_cast d
    exact dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd dz 2) _
  · exact dvd_zero _

theorem centered_clf {p : ℕ} (hp : p.Prime) (odd : p≠2) :
    hankelDet (fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) p ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2] := by
  letI : Fact p.Prime := ⟨hp⟩
  have po : p%2=1 := by have := hp.eq_two_or_odd; omega
  have diagonal : ((fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) (p-1) : ZMod p)=1 := by
    have nz : (2:ZMod p)≠0 := by
      have h : ¬p ∣ 2 := fun d => odd ((Nat.dvd_prime Nat.prime_two).mp d |>.resolve_left hp.ne_one)
      exact_mod_cast (ZMod.natCast_eq_zero_iff 2 p).not.mpr h
    simp only [if_pos (show (p-1)%2=0 by omega), Int.cast_mul,Int.cast_pow,
      Int.cast_ofNat,Int.cast_natCast,ZMod.pow_card_sub_one_eq_one nz,one_mul]
    rw [choose_prime_pred hp _ (by omega),←pow_mul,Nat.mul_comm,pow_mul]
    norm_num
  have zd : (p:ℤ) ∣ (fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) (p-1)-1 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
    simpa [diagonal]
  let M : Matrix (Fin p) (Fin p) ℤ := Matrix.of fun i j => (fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) (i.val+j.val)
  let f := Int.castRingHom (ZMod (p^2))
  have hv (i j : Fin p) (h : p ≤ i.val+j.val) : (M.map f) i j=0 := by
    change (((fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) (i.val+j.val):ℤ):ZMod (p^2))=0
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
    rw [Nat.cast_pow]
    exact clf_high hp _ h (by have := i.isLt; have := j.isLt; omega)
  have hd (i j : Fin p) (h : i.val+j.val+1=p) :
      (M.map f) i j = ((fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) (p-1):ZMod (p^2)) := by
    change (((fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) (i.val+j.val):ℤ):ZMod (p^2))=_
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
  change M.det ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2]
  simpa only [Nat.cast_pow] using res


def H1 : Prop := ∀ p : ℕ, p.Prime → p%3=1 →
    (a p:ZMod (p^2)) = (-1)^((p-1)/2)*(∑ k ∈ range p, (domb k:ZMod (p^2))*(4:ZMod (p^2))⁻¹^k)

def H2 : Prop := ∀ p : ℕ, p.Prime → p%3=1 → ∀ x y : ℤ, (p:ℤ)=x^2+3*y^2 →
    (∑ k ∈ range p, (domb k:ZMod (p^2))*(4:ZMod (p^2))⁻¹^k) = ((4*x^2-2*(p:ℤ):ℤ):ZMod (p^2))

/-- Translating Domb moments by 4 forces the last row and column to vanish
modulo p, with one additional factor of p in the corner. -/
def H3 : Prop := ∀ p : ℕ, p.Prime → p%3=2 → 5≤p →
    let c (n : ℕ) := ∑ k ∈ range (n+1), (n.choose k:ℤ)*(-4)^(n-k)*domb k
    hankelDet c p = a p ∧
      (∀ n, p-1≤n → n≤2*p-2 → (p:ℤ) ∣ c n) ∧ (p:ℤ)^2 ∣ c (2*p-2)

/-- The exact translation by eight has zero odd moments and binomial-square
even moments, for every matrix size. -/
def H4 : Prop := ∀ p : ℕ, hankelDet clf p = hankelDet (fun n : ℕ => if n%2=0 then (2:ℤ)^n*(n.choose (n/2):ℤ)^2 else 0) p

theorem main : H1 → H2 → H3 → H4 → type_of% @OMA.S_oeis_a228289.main := by
  intro det scalar inert transform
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
      have val : a 2=12 := by norm_num [a,hankelDet,Matrix.det_fin_two,domb,Finset.sum_range_succ,Nat.choose]
      rw [val]; decide
    · have large : 5≤p := by have := hp.two_le; omega
      let e : Fin p := ⟨p-1,by omega⟩
      let c (n : ℕ) := ∑ k ∈ range (n+1), (n.choose k:ℤ)*(-4)^(n-k)*domb k
      have ⟨mat,row,corner⟩ := inert p hp hi large
      rw [←mat]
      apply square_dvd_det _ e
      · intro j; exact row (p-1+j.val) (by omega) (by have := j.isLt; omega)
      · intro i; exact row (i.val+(p-1)) (by omega) (by have := i.isLt; omega)
      · change (p:ℤ)^2 ∣ c (p-1+(p-1))
        rw [show p-1+(p-1)=2*p-2 by omega]; exact corner
  · intro p hp h
    rw [transform p]
    exact centered_clf hp h
end OMA.R_oeis_a228289_R1
