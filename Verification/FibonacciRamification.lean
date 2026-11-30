import Mathlib.RingTheory.ZMod.UnitsCyclic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Data.Nat.Totient
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-! The Cassini invariant for Fibonacci cycles, including its lift at the
ramified prime 5. The classical sign change is discussed by R. C. Johnson,
Fibonacci numbers and matrices, §5.4.1. -/
namespace FibonacciNorm

def norm {R : Type*} [CommRing R] (x y : R) := y^2-x*y-x^2

theorem norm_step {R : Type*} [CommRing R] (x y : R) :
    norm y (x+y) = -norm x y := by unfold norm; ring

theorem norm_change {R : Type*} [CommRing R] (x y h a b : R) :
    norm (x+h*a) (y+h*b) = norm x y +
      h*((-y-2*x)*a+(2*y-x)*b) + h^2*norm a b := by unfold norm; ring

/-- The divided invariant has no choice of lift when the reduction lies on
the line y = 3x in characteristic 5. -/
theorem lift_independent (x k a b m : ℤ) :
    25*m ∣ norm (x+5*m*a) (3*x+5*k+5*m*b) - norm x (3*x+5*k) := by
  use (-x-k)*a+(x+2*k)*b+m*norm a b
  unfold norm
  ring

theorem ramified_value (x k : ℤ) : norm x (3*x+5*k) = 5*(x^2+5*x*k+5*k^2) := by
  unfold norm; ring

theorem ramified_step (x k : ℤ) :
    (3*x+5*k)^2+5*(3*x+5*k)*(-x-2*k)+5*(-x-2*k)^2 = -(x^2+5*x*k+5*k^2) := by ring

open Polynomial in
theorem norm_surjective_prime (p : ℕ) [hp : Fact p.Prime] (p5 : p ≠ 5) :
    Function.Surjective (fun a : ZMod p × ZMod p => norm a.1 a.2) := by
  classical
  rcases hp.out.eq_two_or_odd with rfl | odd
  · decide
  intro u
  have five : (5 : ZMod p) ≠ 0 := by
    change ((5:ℕ) : ZMod p) ≠ 0
    exact fun h => p5 ((Nat.prime_dvd_prime_iff_eq hp.out (by decide)).mp ((ZMod.natCast_eq_zero_iff 5 p).mp h))
  have two : (2 : ZMod p) ≠ 0 := by
    change ((2:ℕ) : ZMod p) ≠ 0
    exact fun h => (hp.out.coprime_iff_not_dvd.mp (Nat.odd_iff.mpr odd).coprime_two_left.symm) ((ZMod.natCast_eq_zero_iff 2 p).mp h)
  let f : (ZMod p)[X] := X^2-C (4*u)
  let g : (ZMod p)[X] := C (-5)*X^2
  have fdeg : f.degree = 2 := degree_X_pow_sub_C (by decide) _
  have gdeg : g.degree = 2 := by rw [show g = C (-5)*X^2 from rfl, degree_C_mul (neg_ne_zero.mpr five),degree_X_pow]; rfl
  obtain ⟨z,x,h⟩ := FiniteField.exists_root_sum_quadratic fdeg gdeg (by simpa [ZMod.card] using odd)
  simp only [f,g,eval_mul,eval_sub,eval_pow,eval_X,eval_C] at h
  refine ⟨(x,(z+x)/2),?_⟩
  dsimp [norm]
  field_simp
  linear_combination h

/-- A unit value cannot have both partial derivatives vanish away from 5. -/
theorem nonsingular (p : ℕ) [hp : Fact p.Prime] (p5 : p ≠ 5)
    {x y : ZMod p} (hu : norm x y ≠ 0) : -y-2*x ≠ 0 ∨ 2*y-x ≠ 0 := by
  by_contra! h
  have five : (5 : ZMod p) ≠ 0 := by
    change ((5:ℕ) : ZMod p) ≠ 0
    exact fun h => p5 ((Nat.prime_dvd_prime_iff_eq hp.out (by decide)).mp ((ZMod.natCast_eq_zero_iff 5 p).mp h))
  have eq : 5*y=0 := by linear_combination -h.1+2*h.2
  have ey := (mul_eq_zero.mp eq).resolve_left five
  have ex : x=0 := by simpa [ey] using h.2
  simp [norm,ex,ey] at hu

end FibonacciNorm

namespace FibonacciNorm

private theorem cast_norm (p : ℕ) (x y : ℤ) :
    ((norm x y : ℤ) : ZMod p) = norm (x : ZMod p) (y : ZMod p) := by
  unfold norm
  push_cast
  rfl

private theorem linear_correction {p : ℕ} [Fact p.Prime] (D E t : ℤ)
    (unit : (D : ZMod p) ≠ 0 ∨ (E : ZMod p) ≠ 0) :
    ∃ a b : ℤ, (p : ℤ) ∣ t+D*a+E*b := by
  obtain h | h := unit
  · let z : ZMod p := -(t : ZMod p) / (D : ZMod p)
    refine ⟨z.val,0,(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp ?_⟩
    push_cast
    rw [ZMod.natCast_zmod_val]
    dsimp [z]
    field_simp
    ring
  · let z : ZMod p := -(t : ZMod p) / (E : ZMod p)
    refine ⟨0,z.val,(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp ?_⟩
    push_cast
    rw [ZMod.natCast_zmod_val]
    dsimp [z]
    field_simp
    ring

/-- Every integer prime to p is a value of the Cassini norm modulo every
positive power of p, for all primes p other than five. -/
theorem unit_at_prime_power (p : ℕ) [hp : Fact p.Prime] (p5 : p ≠ 5)
    (u : ℤ) (hu : (u : ZMod p) ≠ 0) (j : ℕ) :
    ∃ x y : ℤ, (p:ℤ)^(j+1) ∣ norm x y-u := by
  induction j with
  | zero =>
    obtain ⟨⟨x,y⟩,eq⟩ := norm_surjective_prime p p5 (u : ZMod p)
    refine ⟨x.val,y.val,?_⟩
    rw [zero_add,pow_one,←ZMod.intCast_zmod_eq_zero_iff_dvd]
    rw [Int.cast_sub,cast_norm]
    simpa using sub_eq_zero.mpr eq
  | succ j ih =>
    obtain ⟨x,y,t,h⟩ := ih
    let q : ℤ := (p:ℤ)^(j+1)
    have pq : (p:ℤ) ∣ q := ⟨(p:ℤ)^j,by dsimp [q]; rw [pow_succ]; ring⟩
    have same : norm (x : ZMod p) (y : ZMod p) = (u : ZMod p) := by
      apply sub_eq_zero.mp
      rw [←cast_norm,←Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd,h]
      exact dvd_mul_of_dvd_left pq _
    have unit := nonsingular p p5 (same ▸ hu)
    have unit' : ((-y-2*x : ℤ) : ZMod p) ≠ 0 ∨ ((2*y-x : ℤ) : ZMod p) ≠ 0 := by
      push_cast
      exact unit
    obtain ⟨a,b,v,hv⟩ := linear_correction (-y-2*x) (2*y-x) t unit'
    refine ⟨x+q*a,y+q*b, v+(p:ℤ)^j*norm a b,?_⟩
    change norm (x+q*a) (y+q*b)-u = q*p*(v+(p:ℤ)^j*norm a b)
    rw [norm_change]
    change norm x y-u = q*t at h
    have qp : (p:ℤ)^j*p = q := (pow_succ ..).symm
    linear_combination h + q*hv - q*norm a b*qp

end FibonacciNorm

namespace FibonacciNorm

private theorem map_norm {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (x y : R) :
    f (norm x y) = norm (f x) (f y) := by simp [norm]

private theorem prime_power_unit (p j : ℕ) [h : Fact p.Prime] (h5 : p ≠ 5)
    (u : (ZMod (p^(j+1)))ˣ) :
    ∃ x y : ZMod (p^(j+1)), norm x y = u := by
  let d := p^(j+1)
  have hd : p ∣ d := dvd_pow_self _ (by omega)
  let f : ZMod d →+* ZMod p := ZMod.castHom hd _
  let t := (u : ZMod d).val
  have val : (t : ZMod d) = u := ZMod.natCast_zmod_val _
  have reduced : (t : ZMod p) = f u := by rw [←val,map_natCast]
  have nonzero : ((t:ℤ) : ZMod p) ≠ 0 := by
    rw [Int.cast_natCast,reduced]
    exact (u.isUnit.map f).ne_zero
  obtain ⟨x,y,div⟩ := unit_at_prime_power p h5 t nonzero j
  refine ⟨x,y,?_⟩
  rw [←val,←cast_norm]
  apply sub_eq_zero.mp
  rw [←Int.cast_natCast t,←Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd]
  exact_mod_cast div

/-- Away from 5 every unit residue occurs as the norm of a pair. -/
theorem unit_at_coprime_modulus (d : ℕ) (hd : 0 < d) (h5 : ¬5 ∣ d) (u : (ZMod d)ˣ) :
    ∃ x y : ZMod d, norm x y = u := by
  induction d using Nat.recOnPrimeCoprime with
  | zero => omega
  | prime_pow p j hp =>
    cases j with
    | zero =>
      letI : Subsingleton (ZMod (p^0)) := by rw [pow_zero]; infer_instance
      exact ⟨0,0,Subsingleton.elim _ _⟩
    | succ j =>
      letI : Fact p.Prime := ⟨hp⟩
      exact prime_power_unit p j (fun e => h5 (e ▸ dvd_pow_self _ (by omega))) u
  | coprime a b ha hb coprime ihA ihB =>
    let f := ZMod.chineseRemainder coprime
    let g := (RingHom.fst (ZMod a) (ZMod b)).comp f.toRingHom
    let h := (RingHom.snd (ZMod a) (ZMod b)).comp f.toRingHom
    obtain ⟨xa,ya,ea⟩ := ihA (by omega) (fun v => h5 (dvd_mul_of_dvd_left v b)) (Units.map g.toMonoidHom u)
    obtain ⟨xb,yb,eb⟩ := ihB (by omega) (fun v => h5 (dvd_mul_of_dvd_right v a)) (Units.map h.toMonoidHom u)
    let x := f.symm (xa,xb)
    let y := f.symm (ya,yb)
    refine ⟨x,y,f.injective ?_⟩
    apply Prod.ext
    · change g (norm x y) = g u
      rw [map_norm]
      simpa [g,x,y] using ea
    · change h (norm x y) = h u
      rw [map_norm]
      simpa [h,x,y] using eb

end FibonacciNorm

namespace FibonacciNorm

def fibPerm (R : Type*) [AddCommGroup R] : Equiv.Perm (R × R) where
  toFun v := (v.2,v.1+v.2)
  invFun v := (v.2-v.1,v.1)
  left_inv := by rintro ⟨x,y⟩; simp
  right_inv := by rintro ⟨x,y⟩; simp

def Primitive {R : Type*} [CommRing R] (v : R × R) : Prop :=
  ∃ a b, a*v.1 + b*v.2 = 1

theorem primitive_of_norm {R : Type*} [CommRing R] {x y : R} (hu : IsUnit (norm x y)) :
    Primitive (x,y) := by
  obtain ⟨u,hu⟩ := hu
  refine ⟨(↑(u⁻¹):R)*(-x-y),(↑(u⁻¹):R)*y,?_⟩
  change _*x+_*y=1
  calc
    _ = (↑(u⁻¹):R)*norm x y := by unfold norm; ring
    _ = 1 := by rw [←hu]; simp

def PrimVec (R : Type*) [CommRing R] := {v : R × R // Primitive v}

def primPerm (R : Type*) [CommRing R] : Equiv.Perm (PrimVec R) where
  toFun v := ⟨fibPerm R v.val,by
    obtain ⟨a,b,h⟩ := v.property
    refine ⟨b-a,a,?_⟩
    change (b-a)*v.val.2+a*(v.val.1+v.val.2)=1
    linear_combination h⟩
  invFun v := ⟨(fibPerm R).symm v.val,by
    obtain ⟨a,b,h⟩ := v.property
    refine ⟨b,a+b,?_⟩
    change b*(v.val.2-v.val.1)+(a+b)*v.val.1=1
    linear_combination h⟩
  left_inv v := Subtype.ext ((fibPerm R).left_inv v.val)
  right_inv v := Subtype.ext ((fibPerm R).right_inv v.val)

abbrev PrimCycle (d : ℕ) := Quotient (Equiv.Perm.SameCycle.setoid (primPerm (ZMod d)))

instance (d : ℕ) [NeZero d] : Finite (PrimVec (ZMod d)) := by unfold PrimVec; infer_instance

def energy {R : Type*} [CommRing R] (v : PrimVec R) := norm v.val.1 v.val.2

theorem energy_step {R : Type*} [CommRing R] (v : PrimVec R) :
    energy (primPerm R v) = -energy v := norm_step _ _

theorem energy_pow {R : Type*} [CommRing R] (v : PrimVec R) (k : ℕ) :
    energy ((primPerm R ^ k) v) = energy v ∨ energy ((primPerm R ^ k) v) = -energy v := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ',Equiv.Perm.mul_apply,energy_step]
    obtain h | h := ih <;> simp [h]

theorem energy_same {d : ℕ} [NeZero d] {v w : PrimVec (ZMod d)}
    (h : (primPerm (ZMod d)).SameCycle v w) :
    energy w = energy v ∨ energy w = -energy v := by
  obtain ⟨k,rfl⟩ := h.exists_nat_pow_eq
  exact energy_pow v k

/-- If each fibre of a labelling is contained in a pair determined by one
of its members, there are at most twice as many labels as fibres. -/
theorem card_by_two {A B V : Type*} [Finite A] [Finite B] (f : A → B)
    (tag : A → V) (hinj : Function.Injective tag) (s : V → V)
    (fibres : ∀ i j, f i=f j → tag i=tag j ∨ tag i=s (tag j)) :
    Nat.card A ≤ 2*Nat.card B := by
  classical
  let pick (y : Set.range f) : A := y.property.choose
  let rep (a : A) := pick ⟨f a,⟨a,rfl⟩⟩
  have same (a : A) : f (rep a) = f a := (show ∃ t, f t=f a from ⟨a,rfl⟩).choose_spec
  have equiv {a b} (h : f a = f b) : rep a = rep b := by
    apply congrArg pick
    exact Subtype.ext h
  let code (a : A) : B × Bool := (f a, decide (tag a = tag (rep a)))
  have inj : Function.Injective code := by
    intro a b eq
    have hab : f a = f b := congrArg Prod.fst eq
    have repEq := equiv hab
    have bits : decide (tag a=tag (rep a)) = decide (tag b=tag (rep b)) := congrArg Prod.snd eq
    rw [←repEq] at bits
    apply hinj
    by_cases ha : tag a = tag (rep a)
    · have hb : tag b = tag (rep a) := by simpa [ha] using bits.symm
      exact ha.trans hb.symm
    · have hb : tag b ≠ tag (rep a) := by simpa [ha] using bits.symm
      have left := (fibres a (rep a) (same a).symm).resolve_left ha
      have right := (fibres b (rep a) (hab.symm.trans (same a).symm)).resolve_left hb
      exact left.trans right.symm
  simpa [Nat.card_prod,Nat.mul_comm] using Nat.card_le_card_of_injective code inj

theorem unramified_cycle_bound (d : ℕ) [NeZero d] (h5 : ¬5 ∣ d) :
    d.totient ≤ 2*Nat.card (PrimCycle d) := by
  classical
  have seeds (u : (ZMod d)ˣ) : ∃ v : PrimVec (ZMod d), energy v=u := by
    obtain ⟨x,y,h⟩ := unit_at_coprime_modulus d (NeZero.pos _) h5 u
    refine ⟨⟨(x,y),primitive_of_norm (h ▸ u.isUnit)⟩,h⟩
  let f (u : (ZMod d)ˣ) : PrimCycle d := Quotient.mk _ (seeds u).choose
  have bound := card_by_two f (fun u : (ZMod d)ˣ => (u : ZMod d)) Units.val_injective Neg.neg (by
    intro i j eq
    have same := energy_same (Quotient.exact (show f j=f i from eq.symm))
    simpa only [(seeds i).choose_spec,(seeds j).choose_spec] using same)
  simpa only [Nat.card_eq_fintype_card (α := (ZMod d)ˣ),ZMod.card_units_eq_totient] using bound

end FibonacciNorm

namespace FibonacciNorm

/-- The elementary Bezout condition defining primitive pairs forces full
additive order, including at composite moduli. -/
theorem primitive_order (d : ℕ) (v : PrimVec (ZMod d)) : addOrderOf v.val = d := by
  obtain ⟨a,b,bez⟩ := v.property
  apply Nat.dvd_antisymm
  · apply addOrderOf_dvd_iff_nsmul_eq_zero.mpr
    apply Prod.ext <;> simp [nsmul_eq_mul]
  · rw [←ZMod.natCast_eq_zero_iff]
    let k := addOrderOf v.val
    have zero : k • v.val = 0 := addOrderOf_nsmul_eq_zero _
    have hx : (k:ZMod d)*v.val.1 = 0 := by simpa [nsmul_eq_mul] using congrArg Prod.fst zero
    have hy : (k:ZMod d)*v.val.2 = 0 := by simpa [nsmul_eq_mul] using congrArg Prod.snd zero
    change (k : ZMod d) = 0
    linear_combination a*hx+b*hy-(k:ZMod d)*bez

/-- Multiplication by the complementary divisor embeds the additive
group of residues modulo d into the residues modulo n. -/
theorem scale_exists {d n : ℕ} (hn : 0 < n) (hd : d ∣ n) :
    ∃ f : ZMod d →+ ZMod n, Function.Injective f := by
  obtain ⟨k,rfl⟩ := hd
  have kpos : 0 < k := Nat.pos_of_mul_pos_left hn
  let F : ℤ →+ ZMod (d*k) := {
    toFun := fun z => (z:ZMod (d*k))*(k:ZMod (d*k))
    map_zero' := by simp
    map_add' := by intros; push_cast; ring }
  have vanish : F d = 0 := by
    change ((d:ℤ):ZMod (d*k))*(k:ZMod (d*k))=0
    rw [Int.cast_natCast,←Nat.cast_mul,ZMod.natCast_self]
  refine ⟨ZMod.lift d ⟨F,vanish⟩,(ZMod.lift_injective d).mpr ?_⟩
  intro z hz
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
  change (z:ZMod (d*k))*(k:ZMod (d*k))=0 at hz
  have raw : ((d*k:ℕ):ℤ) ∣ z*(k:ℤ) := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (by
    simpa only [Int.cast_mul,Int.cast_natCast] using hz)
  rw [Nat.cast_mul] at raw
  exact (mul_dvd_mul_iff_right (by exact_mod_cast kpos.ne' : (k:ℤ)≠0)).mp raw

def fibAdd (R : Type*) [AddCommGroup R] : (R × R) ≃+ (R × R) where
  toEquiv := fibPerm R
  map_add' := by rintro ⟨x,y⟩ ⟨a,b⟩; apply Prod.ext <;> simp [fibPerm] <;> abel

theorem same_order {R : Type*} [AddCommGroup R] [Finite R] {v w : R × R}
    (h : (fibPerm R).SameCycle v w) : addOrderOf v = addOrderOf w := by
  obtain ⟨k,rfl⟩ := h.exists_nat_pow_eq
  clear h
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ',Equiv.Perm.mul_apply]
    exact ih.trans ((fibAdd R).addOrderOf_eq _).symm

end FibonacciNorm

namespace FibonacciNorm

theorem fib_map {R S : Type*} [AddCommGroup R] [AddCommGroup S] (f : R →+ S)
    (v : R × R) (k : ℕ) :
    (f.prodMap f) (((fibPerm R)^k) v) = ((fibPerm S)^k) ((f.prodMap f) v) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ' (fibPerm R),pow_succ' (fibPerm S),Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,←ih]
    apply Prod.ext
    · rfl
    · exact f.map_add _ _

def pairNorm {R : Type*} [CommRing R] (v : R × R) := norm v.1 v.2

theorem norm_on_orbit {R : Type*} [CommRing R] (v : R × R) (k : ℕ) :
    pairNorm (((fibPerm R)^k) v) = (-1:R)^k*pairNorm v := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ' (fibPerm R),Equiv.Perm.mul_apply]
    change norm _ (_+_) = _
    rw [norm_step]
    change -pairNorm (((fibPerm R)^k) v) = _
    rw [ih,pow_succ]
    ring

theorem tangent_transport (m : ℕ) (a b : ℤ) (k : ℕ)
    (h : (fibPerm (ZMod (5*m))^k) ((a:ZMod (5*m)),3*(a:ZMod (5*m))) =
      ((b:ZMod (5*m)),3*(b:ZMod (5*m)))) :
    (b:ZMod (5*m))^2 = (-1:ZMod (5*m))^k * (a:ZMod (5*m))^2 := by
  let v := (fibPerm ℤ ^ k) (a,3*a)
  let red := Int.castAddHom (ZMod (5*m))
  have endp : (red.prodMap red) v = (red b,red (3*b)) := by
    change (red.prodMap red) ((fibPerm ℤ ^ k) (a,3*a)) = _
    rw [fib_map]
    simpa [red,AddMonoidHom.prodMap] using h
  have hx : (b:ZMod (5*m)) = (v.1:ZMod (5*m)) := (congrArg Prod.fst endp).symm
  have hy : ((3*b:ℤ):ZMod (5*m)) = (v.2:ZMod (5*m)) := (congrArg Prod.snd endp).symm
  obtain ⟨r,hr⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp hx
  obtain ⟨s,hs⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp hy
  push_cast at hr hs
  have x : v.1 = b+5*m*r := by linarith
  have y : v.2 = 3*b+5*m*s := by linarith
  have div : 25*(m:ℤ) ∣ pairNorm v-5*b^2 := by
    have d := lift_independent b 0 r s (m:ℤ)
    have h0 : norm b (3*b)=5*b^2 := by unfold norm; ring
    simpa only [pairNorm,x,y,mul_zero,add_zero,h0] using d
  have id : pairNorm v = (-1:ℤ)^k*(5*a^2) := by
    rw [show pairNorm v=(-1:ℤ)^k*pairNorm (a,3*a) from norm_on_orbit _ _]
    dsimp [pairNorm,norm]; ring
  have cancel : (5:ℤ)*(5*m) ∣ 5*((-1:ℤ)^k*a^2-b^2) := by
    rw [id] at div
    convert div using 1 <;> ring
  have reduced := (mul_dvd_mul_iff_left (by decide : (5:ℤ) ≠ 0)).mp cancel
  apply sub_eq_zero.mp
  have dz : ((((-1:ℤ)^k*a^2-b^2):ℤ):ZMod (5*m))=0 :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by exact_mod_cast reduced)
  push_cast at dz
  linear_combination -dz

def squareHom (b : ℕ) : (ZMod b)ˣ →* (ZMod b)ˣ where
  toFun u := u^2
  map_one' := one_pow _
  map_mul' x y := mul_pow x y _

abbrev SquareUnits (b : ℕ) := (squareHom b).range

theorem units_le_twice_squares (e : ℕ) :
    (5^(e+1)).totient ≤ 2*Nat.card (SquareUnits (5^(e+1))) := by
  classical
  let b := 5^(e+1)
  let U := (ZMod b)ˣ
  letI : IsCyclic U := ZMod.isCyclic_units_of_prime_pow 5 (by decide) (by decide) _
  let f := squareHom b
  have ker : Nat.card f.ker ≤ 2 := by
    let S := Finset.univ.filter (fun x : U => x^2=1)
    let emb (x : f.ker) : ↥S := ⟨x.val,Finset.mem_filter.mpr ⟨Finset.mem_univ _,x.property⟩⟩
    have h := Nat.card_le_card_of_injective emb (fun _ _ eq => Subtype.ext (congrArg Subtype.val eq))
    have bound : S.card ≤ 2 := IsCyclic.card_pow_eq_one_le (by decide)
    simpa only [Nat.card_eq_fintype_card (α:=↥S),Fintype.card_coe] using h.trans
      (show Nat.card (↥S) ≤ 2 by simpa only [Nat.card_eq_fintype_card,Fintype.card_coe] using bound)
  have size := Subgroup.card_eq_card_quotient_mul_card_subgroup f.ker
  rw [Nat.card_congr (QuotientGroup.quotientKerEquivRange f).toEquiv] at size
  have src : b.totient = Nat.card U := by
    rw [Nat.card_eq_fintype_card]; exact (ZMod.card_units_eq_totient b).symm
  calc
    _ = Nat.card U := src
    _ = _ := size
    _ ≤ Nat.card (SquareUnits b)*2 := Nat.mul_le_mul_left _ ker
    _ = _ := Nat.mul_comm ..

end FibonacciNorm
