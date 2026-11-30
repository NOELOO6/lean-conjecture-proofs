import Conjectures.LabelledGroupGrowth
import Mathlib.GroupTheory.GroupAction.ConjAct
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Data.Fintype.Sigma
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.Coset.Card
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-! Normal forms for building a solvable group by successive cyclic quotients. -/
namespace GroupLabels.CyclicExtension

variable {G H : Type*} [Group G] [Group H]

/-- Any nontrivial finite solvable group has a proper normal subgroup and an
element whose coset generates its quotient. -/
theorem quotient_generator (G : Type*) [Group G] [Finite G] [Nontrivial G] [Group.IsSolvable G] :
    ∃ (H : Subgroup G) (_ : H.Normal) (t : G), t ∉ H ∧
      ∀ x : G ⧸ H, x ∈ Subgroup.zpowers (QuotientGroup.mk' H t) := by
  obtain ⟨H,maximal,le⟩ := (eq_top_or_exists_le_coatom (commutator G)).resolve_left
    (Group.IsSolvable.commutator_lt_top_of_nontrivial G).ne
  letI := Subgroup.Normal.of_commutator_le G le
  obtain ⟨t,ht⟩ : ∃ t : G, t ∉ H := by
    by_contra! all
    exact maximal.1 (top_unique (fun x _ => all x))
  refine ⟨H,inferInstance,t,ht,?_⟩
  let q := QuotientGroup.mk' H
  let Z := Subgroup.zpowers (q t)
  let J := Z.comap q
  have leJ : H ≤ J := by
    intro h hh
    change q h ∈ Z
    have eq : q h = 1 := (QuotientGroup.eq_one_iff _).2 hh
    rw [eq]; exact Z.one_mem
  have tJ : t ∈ J := Subgroup.mem_zpowers _
  have eqJ : J = ⊤ := maximal.2 J (lt_of_le_of_ne leJ (fun eq => ht (eq ▸ tJ)))
  intro x
  obtain ⟨g,rfl⟩ := QuotientGroup.mk'_surjective H x
  have hg : g ∈ J := by rw [eqJ]; exact Subgroup.mem_top _
  exact hg

/-- A word is a power of a lift of the quotient generator followed by a
member of the normal subgroup. The extension has only the action and the
wraparound element as free data once the subgroup and quotient are fixed. -/
def wordMul {p : ℕ} (f : H → H) (u : H) (x y : Fin p × H) : Fin p × H :=
  if h : (x.1:ℕ)+(y.1:ℕ)<p then
    (⟨_,h⟩, f^[y.1.val] x.2 * y.2)
  else
    (⟨x.1.val+y.1.val-p,by have := x.1.isLt; have := y.1.isLt; omega⟩,
      u * (f^[y.1.val] x.2 * y.2))

def evalWord {p : ℕ} (ι : H →* G) (t : G) (x : Fin p × H) := t^x.1.val * ι x.2

private theorem move (ι : H →* G) (t : G) (f : H → H)
    (hf : ∀ h, ι h * t = t * ι (f h)) (h : H) (n : ℕ) :
    ι h * t^n = t^n * ι (f^[n] h) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ←mul_assoc, ih, mul_assoc, hf, ←mul_assoc, Function.iterate_succ_apply']

theorem evalWord_mul {p : ℕ} (ι : H →* G) (t : G) (f : H → H) (u : H)
    (hf : ∀ h, ι h * t = t * ι (f h)) (hu : t^p = ι u) (x y : Fin p × H) :
    evalWord ι t (wordMul f u x y) = evalWord ι t x * evalWord ι t y := by
  have prod : evalWord ι t x * evalWord ι t y =
      t^(x.1.val+y.1.val) * ι (f^[y.1.val] x.2 * y.2) := by
    simp only [evalWord,map_mul,pow_add]
    rw [mul_assoc (t^x.1.val), ←mul_assoc (ι x.2),move ι t f hf]
    group
  rw [prod]
  unfold wordMul
  split_ifs with h
  · rfl
  · change t^(x.1.val+y.1.val-p) * ι (u*_) = _
    rw [map_mul,←hu,←mul_assoc,←pow_add,Nat.sub_add_cancel (by omega)]

theorem evalWord_bijective (H : Subgroup G) [H.Normal] [Finite G] (t : G)
    (gen : ∀ x : G ⧸ H, x ∈ Subgroup.zpowers (QuotientGroup.mk' H t)) :
    Function.Bijective (@evalWord G H _ _ (Nat.card (G ⧸ H)) H.subtype t) := by
  classical
  let q := QuotientGroup.mk' H
  let z := q t
  have order : orderOf z = Nat.card (G ⧸ H) := orderOf_eq_card_of_forall_mem_zpowers gen
  have surj : Function.Surjective (@evalWord G H _ _ (Nat.card (G ⧸ H)) H.subtype t) := by
    intro a
    let u := (finEquivZPowers (isOfFinOrder_of_finite z)).symm ⟨q a,gen _⟩
    have eq : z^u.val = q a := by exact pow_finEquivZPowers_symm_apply _ _
    have mem : (t^u.val)⁻¹*a ∈ H := by
      apply (QuotientGroup.eq_one_iff _).mp
      change q ((t^u.val)⁻¹*a) = 1
      simp only [map_mul,map_inv,map_pow]
      change (z^u.val)⁻¹*q a = 1
      simp [eq]
    refine ⟨(⟨u.val,order ▸ u.isLt⟩,⟨_,mem⟩),?_⟩
    change t^u.val*((t^u.val)⁻¹*a) = a
    simp
  refine (Nat.bijective_iff_surjective_and_card _).2 ⟨surj,?_⟩
  rw [Nat.card_prod,Nat.card_fin]
  exact (Subgroup.card_eq_card_quotient_mul_card_subgroup H).symm

end GroupLabels.CyclicExtension

namespace GroupLabels.CyclicExtension

/-- Any abstract finite group admits a labelled representative of its class. -/
theorem class_model (H : Type*) [Group H] [Finite H] :
    ∃ B : IsoClass (Fin (Nat.card H)),
      Nonempty (@MulEquiv (Fin (Nat.card H)) H B.out.toMulOneClass.toMul _) := by
  classical
  letI := Fintype.ofFinite H
  let e : Fin (Nat.card H) ≃ H := (Fintype.equivFinOfCardEq (Nat.card_eq_fintype_card.symm)).symm
  let A : Group (Fin (Nat.card H)) := e.group
  let B : IsoClass (Fin (Nat.card H)) := Quotient.mk _ A
  obtain ⟨f,hf⟩ : ∃ f, Preserves B.out A f :=
    Quotient.exact (s := lawSetoid _) (Quotient.out_eq B)
  letI : Mul (Fin (Nat.card H)) := B.out.toMulOneClass.toMul
  refine ⟨B,⟨{ toEquiv := f.trans e, map_mul' := ?_ }⟩⟩
  intro x y
  change e (f (B.out.mul x y)) = e (f x) * e (f y)
  rw [hf]
  exact e.apply_symm_apply _

def IsAction {m : ℕ} (B : IsoClass (Fin m)) (f : Fin m → Fin m) : Prop :=
  ∀ x y, f (B.out.mul x y) = B.out.mul (f x) (f y)

def Realizes {m n : ℕ} (p : ℕ) (B : IsoClass (Fin m)) (f : Fin m → Fin m) (u : Fin m)
    (C : IsoClass (Fin n)) : Prop :=
  letI : Group (Fin m) := B.out
  ∃ e : (Fin p × Fin m) ≃ Fin n, ∀ x y,
    e (wordMul f u x y) = C.out.mul (e x) (e y)

theorem determines {m n p : ℕ} {B : IsoClass (Fin m)} {f : Fin m → Fin m} {u : Fin m}
    {C D : IsoClass (Fin n)} (hc : Realizes p B f u C) (hd : Realizes p B f u D) : C = D := by
  letI : Group (Fin m) := B.out
  obtain ⟨e,he⟩ := hc
  obtain ⟨g,hg⟩ := hd
  have iso : Preserves C.out D.out (e.symm.trans g) := by
    intro x y
    obtain ⟨a,rfl⟩ := e.surjective x
    obtain ⟨b,rfl⟩ := e.surjective y
    rw [←he]
    simp [hg]
  exact (Quotient.out_eq C).symm.trans ((Quotient.sound
    (show ∃ t, Preserves C.out D.out t from ⟨_,iso⟩)).trans (Quotient.out_eq D))

/-- A solvable group of nontrivial order has a description by a smaller
group, one action on the smaller group and one wraparound element. -/
theorem exists_description {n : ℕ} (hn : 1 < n) (C : IsoClass (Fin n))
    (sol : @Group.IsSolvable (Fin n) C.out) :
    ∃ m p : ℕ, 1 < p ∧ p*m=n ∧ ∃ (B : IsoClass (Fin m)) (f : Fin m → Fin m) (u : Fin m),
      IsAction B f ∧ Realizes p B f u C := by
  classical
  letI : Group (Fin n) := C.out
  letI : Mul (Fin n) := C.out.toMulOneClass.toMul
  letI : Nontrivial (Fin n) := Fintype.one_lt_card_iff_nontrivial.mp (by simpa using hn)
  letI : Group.IsSolvable (Fin n) := sol
  obtain ⟨H,normal,t,ht,hgen⟩ := quotient_generator (Fin n)
  letI := normal
  let p := Nat.card ((Fin n) ⧸ H)
  let m := Nat.card H
  let q := QuotientGroup.mk' H
  have qne : q t ≠ 1 := fun h => ht ((QuotientGroup.eq_one_iff _).mp h)
  letI : Nontrivial ((Fin n) ⧸ H) := ⟨⟨q t,1,qne⟩⟩
  letI := Fintype.ofFinite ((Fin n) ⧸ H)
  have p2 : 1 < p := by simpa only [p,Nat.card_eq_fintype_card] using (Fintype.one_lt_card (α:=(Fin n) ⧸ H))
  refine ⟨m,p,p2,?_,?_⟩
  · simpa [p,m] using (Subgroup.card_eq_card_quotient_mul_card_subgroup H).symm
  obtain ⟨B,⟨e⟩⟩ := class_model H
  letI : Group (Fin m) := B.out
  letI : Mul (Fin m) := B.out.toMulOneClass.toMul
  let a : @MulEquiv (Fin m) (Fin m) B.out.toMulOneClass.toMul B.out.toMulOneClass.toMul := (e.trans (MulAut.conjNormal t).symm).trans e.symm
  let ι : Fin m →* Fin n := H.subtype.comp e.toMonoidHom
  have action (x : Fin m) : ι x * t = t * ι (a x) := by
    change (e x : Fin n) * t = t * ↑(e (e.symm ((MulAut.conjNormal t).symm (e x))))
    rw [e.apply_symm_apply,MulAut.conjNormal_symm_apply]
    group
  have hp : t^p ∈ H := by
    apply (QuotientGroup.eq_one_iff _).mp
    change q (t^p) = 1
    rw [map_pow]
    exact pow_card_eq_one'
  let u : Fin m := e.symm ⟨_,hp⟩
  have wrap : t^p = ι u := by change t^p = ↑(e (e.symm ⟨_,hp⟩)); simp
  have bij := evalWord_bijective H t hgen
  let v := (Equiv.prodCongr (Equiv.refl (Fin p)) e.toEquiv).trans (Equiv.ofBijective _ bij)
  refine ⟨B,a,u,a.map_mul, v,?_⟩
  intro x y
  exact evalWord_mul ι t a u action wrap x y

end GroupLabels.CyclicExtension

namespace GroupLabels.CyclicExtension
open scoped ArithmeticFunction.Omega

private theorem determining_tuple (r m : ℕ) (hm : m ≤ 2^r) (B : IsoClass (Fin m)) :
    ∃ x : Fin r → Fin m, ∀ f g : Fin m → Fin m, IsAction B f → IsAction B g →
      (∀ i, f (x i) = g (x i)) → f = g := by
  letI := B.out
  obtain ⟨x,hx⟩ := tuple_generates (Fin m) r (by simpa using hm)
  refine ⟨x,?_⟩
  intro f g hf hg equal
  let F := MonoidHom.mk' f hf
  let G := MonoidHom.mk' g hg
  have eq : F = G := MonoidHom.eq_of_eqOn_dense hx (by rintro _ ⟨i,rfl⟩; exact equal i)
  exact congrArg DFunLike.coe eq

/-- A row in the description of a cyclic extension records the subgroup
order, the subgroup isomorphism class, the wraparound element, and the
images of a determining generator tuple. -/
private abbrev Size (r k : ℕ) :=
  {m : Fin (2^r) // Odd m.val ∧ ArithmeticFunction.cardFactors m.val ≤ k}

private abbrev Records (r k : ℕ) :=
  Σ m : Size r k, (IsoClass (Fin m.val.val) × Fin m.val.val × (Fin r → Fin m.val.val))

private noncomputable def tuple {r k} (m : Size r k) (B : IsoClass (Fin m.val.val)) :=
  (determining_tuple r m.val.val m.val.isLt.le B).choose

private def Compatible {r k} (n : ℕ) (code : Records r k) (C : IsoClass (Fin n)) : Prop :=
  ∃ f : Fin code.1.val.val → Fin code.1.val.val, IsAction code.2.1 f ∧
    (∀ i, f (tuple code.1 code.2.1 i) = code.2.2.2 i) ∧
    Realizes (n / code.1.val.val) code.2.1 f code.2.2.1 C

private theorem compatible_unique {n r k} {code : Records r k} {C D : IsoClass (Fin n)}
    (hC : Compatible n code C) (hD : Compatible n code D) : C = D := by
  obtain ⟨f,hf,ft,fc⟩ := hC
  obtain ⟨g,hg,gt,gd⟩ := hD
  have eq := (determining_tuple r _ code.1.val.isLt.le code.2.1).choose_spec
    f g hf hg (fun i => (ft i).trans (gt i).symm)
  exact determines (eq ▸ fc) gd

private theorem records_cover {n r k} (hn : 1 < n) (hN : n ≤ 2^r) (ho : Odd n)
    (hk : ArithmeticFunction.cardFactors n ≤ k+1) (C : IsoClass (Fin n))
    (sol : @Group.IsSolvable (Fin n) C.out) : ∃ code : Records r k, Compatible n code C := by
  obtain ⟨m,p,p2,size,B,f,u,hf,real⟩ := exists_description hn C sol
  have mpos : 0 < m := by
    by_contra! hz
    have meq : m = 0 := by omega
    have : n = 0 := by simpa [meq] using size.symm
    omega
  have mn : m < n := by nlinarith [Nat.mul_le_mul_right m p2]
  have om : Odd m := ho.of_dvd_nat ⟨p,by rw [←size,Nat.mul_comm]⟩
  have many : ArithmeticFunction.cardFactors p + ArithmeticFunction.cardFactors m =
      ArithmeticFunction.cardFactors n := by rw [←size,ArithmeticFunction.cardFactors_mul (by omega) mpos.ne']
  have pFactors := ArithmeticFunction.cardFactors_pos_iff_one_lt.mpr p2
  let tag : Size r k := ⟨⟨m,mn.trans_le hN⟩,om,by change ArithmeticFunction.cardFactors m ≤ k; omega⟩
  refine ⟨⟨tag,B,u,fun i => f (tuple tag B i)⟩,f,hf,fun _ => rfl,?_⟩
  change Realizes (n/m) B f u C
  have div : n/m = p := by rw [←size,Nat.mul_div_cancel _ mpos]
  rwa [div]

private theorem card_records (r k : ℕ)
    (bound : ∀ m : Size r k, unlabelledCount m.val.val ≤ (2^r)^(k*(r+2))) :
    Nat.card (Records r k) ≤ (2^r)^((k+1)*(r+2)) := by
  classical
  let M := 2^r
  letI : Fintype (Size r k) := Fintype.ofFinite _
  letI (m : Size r k) : Fintype (IsoClass (Fin m.val.val)) := Fintype.ofFinite _
  have ns : Fintype.card (Size r k) ≤ M := by
    simpa only [Fintype.card_fin] using Fintype.card_subtype_le
      (fun m : Fin (2^r) => Odd m.val ∧ ArithmeticFunction.cardFactors m.val ≤ k)
  change Nat.card (Sigma _) ≤ _
  rw [Nat.card_eq_fintype_card,Fintype.card_sigma]
  have one (m : Size r k) :
      Fintype.card (IsoClass (Fin m.val.val) × Fin m.val.val × (Fin r → Fin m.val.val))
      ≤ M^(k*(r+2)) * (M * M^r) := by
    rw [←Nat.card_eq_fintype_card,Nat.card_prod,Nat.card_prod,Nat.card_fun,Nat.card_fin,Nat.card_fin]
    exact Nat.mul_le_mul (bound m) (Nat.mul_le_mul m.val.isLt.le (Nat.pow_le_pow_left m.val.isLt.le _))
  calc
    _ ≤ ∑ _m : Size r k, M^(k*(r+2))*(M*M^r) := Finset.sum_le_sum (fun m _ => one m)
    _ ≤ M * (M^(k*(r+2)) * (M*M^r)) := by simpa using Nat.mul_le_mul_right _ ns
    _ = _ := by change _ = M^((k+1)*(r+2)); rw [Nat.add_mul, one_mul, pow_add, pow_add]; ring

/-- A fixed ambient order bound allows the same generator budget at every
stage. The odd-order solvability theorem supplies the group-theoretic input. -/
theorem odd_count (odd_solvable : ∀ (m : ℕ) (B : Group (Fin m)), Odd m →
      @Group.IsSolvable (Fin m) B) (r k : ℕ) :
    ∀ n : ℕ, Odd n → n ≤ 2^r → ArithmeticFunction.cardFactors n ≤ k →
      unlabelledCount n ≤ (2^r)^(k*(r+2)) := by
  classical
  have at_one : unlabelledCount 1 ≤ 1 := by
    letI : Subsingleton (Group (Fin 1)) := ⟨fun A B => Group.ext (Subsingleton.elim _ _)⟩
    letI := Fintype.ofFinite (IsoClass (Fin 1))
    change Nat.card (IsoClass (Fin 1)) ≤ 1
    rw [Nat.card_eq_fintype_card]
    exact Fintype.card_le_one_iff_subsingleton.mpr inferInstance
  induction k with
  | zero =>
    intro n ho hn hk
    have h := ArithmeticFunction.cardFactors_eq_zero_iff_eq_zero_or_one.mp (by omega : ArithmeticFunction.cardFactors n = 0)
    rcases h with rfl | rfl
    · simp at ho
    · simpa using at_one
  | succ k ih =>
    intro n ho hn hk
    by_cases one : n = 1
    · subst n
      exact at_one.trans (Nat.pow_pos (Nat.two_pow_pos _))
    have big : 1 < n := by have := ho.pos; omega
    have cover (C : IsoClass (Fin n)) := records_cover big hn ho hk C (odd_solvable n C.out ho)
    choose code good using cover
    have inj : Function.Injective code := fun a b h => compatible_unique (h ▸ good a) (good b)
    exact (Nat.card_le_card_of_injective code inj).trans (card_records r k (fun m =>
      ih _ m.property.1 m.val.isLt.le m.property.2))

end GroupLabels.CyclicExtension
