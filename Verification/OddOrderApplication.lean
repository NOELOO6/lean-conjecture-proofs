import OddOrder.FeitThompson
import Mathlib.Data.Finite.Perm
import Mathlib.Algebra.Group.TransferInstance
import Mathlib.Algebra.Group.Ext
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.BigOperators
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.GroupTheory.Coset.Card
import Mathlib.GroupTheory.Rank
import Mathlib.Data.Finset.Max
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.Tactic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Prod

/-!
# Counting labelled groups at adjacent orders

The two classical enumeration estimates in `song_of_enumeration` imply the
eventual strict inequality in A034383. The proof counts group structures
on a fixed finite set and bounds the loss from isomorphic labellings.
-/

namespace GroupLabels

private theorem doubling {G : Type*} [Group G] [Finite G] {H K : Subgroup G} (h : H < K) :
    2 * Nat.card H ≤ Nat.card K := by
  have strict : Nat.card H < Nat.card K :=
    Set.ncard_lt_ncard (show (H : Set G) ⊂ (K : Set G) from h)
  obtain ⟨q, hq⟩ := Subgroup.card_dvd_of_le h.le
  have two : 2 ≤ q := by
    by_contra! small
    interval_cases q <;> simp_all
  rw [hq, Nat.mul_comm 2]
  exact Nat.mul_le_mul_left _ two

/-- Each new generator can be chosen to at least double the order of its closure. -/
theorem small_generators (G : Type*) [Group G] [Finite G] :
    ∃ S : Finset G, Subgroup.closure (S : Set G) = ⊤ ∧ 2 ^ S.card ≤ Nat.card G := by
  classical
  letI := Fintype.ofFinite G
  let candidates : Finset (Finset G) := Finset.univ.filter fun S =>
    2 ^ S.card ≤ Nat.card (Subgroup.closure (S : Set G))
  have empty_mem : ∅ ∈ candidates := by simp [candidates, Subgroup.card_bot]
  obtain ⟨S, hS, maximal⟩ := candidates.exists_max_image Finset.card ⟨∅, empty_mem⟩
  have bound := (Finset.mem_filter.mp hS).2
  let H := Subgroup.closure (S : Set G)
  have full : H = ⊤ := by
    by_contra h
    obtain ⟨x,hx⟩ : ∃ x : G, x ∉ H := by
      by_contra! all
      exact h (eq_top_iff.mpr (fun x _ => all x))
    have xs : x ∉ S := fun hs => hx (Subgroup.subset_closure hs)
    let K := Subgroup.closure (↑(insert x S) : Set G)
    have hK : H < K := by
      apply lt_of_le_of_ne
      · apply Subgroup.closure_mono
        exact fun a ha => Finset.mem_insert_of_mem ha
      · intro eq
        apply hx
        rw [eq]
        exact Subgroup.subset_closure (Finset.mem_insert_self ..)
    have grows := doubling hK
    have next : insert x S ∈ candidates := by
      apply Finset.mem_filter.mpr
      refine ⟨Finset.mem_univ _, ?_⟩
      rw [Finset.card_insert_of_notMem xs,pow_succ]
      change 2^S.card * 2 ≤ Nat.card K
      change 2^S.card ≤ Nat.card H at bound
      omega
    have := maximal (insert x S) next
    rw [Finset.card_insert_of_notMem xs] at this
    omega
  exact ⟨S,full,by change 2^S.card ≤ Nat.card H at bound; simpa [full] using bound⟩

/-- The images of a generating set determine an automorphism. -/
theorem aut_card_le (G : Type*) [Group G] [Finite G] (r : ℕ)
    (order_le : Nat.card G ≤ 2 ^ r) : Nat.card (G ≃* G) ≤ Nat.card G ^ r := by
  classical
  obtain ⟨S, gen, small⟩ := small_generators G
  have sr : S.card ≤ r := by
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp (small.trans order_le)
  let f (a : G ≃* G) (s : S) : G := a s.val
  have inj : Function.Injective f := by
    intro a b h
    have same : a.toMonoidHom = b.toMonoidHom :=
      MonoidHom.eq_of_eqOn_dense gen (fun x hx => congrFun h ⟨x,hx⟩)
    ext x
    exact DFunLike.congr_fun same x
  calc
    Nat.card (G ≃* G) ≤ Nat.card (S → G) := Nat.card_le_card_of_injective f inj
    _ = Nat.card G ^ S.card := by rw [Nat.card_fun]; simp
    _ ≤ Nat.card G ^ r := Nat.pow_le_pow_right (Nat.card_pos (α := G)) sr


/-- A permutation of the labels is an isomorphism when it preserves the two products. -/
def Preserves {α : Type*} (A B : Group α) (e : Equiv.Perm α) : Prop :=
  ∀ x y, e (A.mul x y) = B.mul (e x) (e y)

def lawSetoid (α : Type*) : Setoid (Group α) where
  r A B := ∃ e : Equiv.Perm α, Preserves A B e
  iseqv := by
    refine ⟨fun A => ⟨Equiv.refl _,fun _ _ => rfl⟩,?_,?_⟩
    · rintro A B ⟨e,he⟩
      refine ⟨e.symm,fun x y => e.injective ?_⟩
      rw [he]
      simp
    · rintro A B C ⟨e,he⟩ ⟨f,hf⟩
      exact ⟨e.trans f,fun x y => by change f (e _) = _; rw [he,hf]; rfl⟩

abbrev IsoClass (α : Type*) := Quotient (lawSetoid α)

private instance lawFinite (α : Type*) [Finite α] : Finite (Group α) :=
  Finite.of_injective (fun A : Group α => A.mul) (fun _ _ h => Group.ext h)

private def transport {α : Type*} (A : Group α) (e : Equiv.Perm α) : Group α :=
  @Equiv.group _ _ e.symm A

private theorem transport_preserves {α : Type*} (A : Group α) (e : Equiv.Perm α) :
    Preserves A (transport A e) e := by
  intro x y
  change e (A.mul x y) = e (A.mul (e.symm (e x)) (e.symm (e y)))
  simp

private theorem forcedLaw {α : Type*} {A B : Group α} (e : Equiv.Perm α) (hf : Preserves A B e) :
    transport A e = B := by
  apply Group.ext
  funext x y
  change e (A.mul (e.symm x) (e.symm y)) = B.mul x y
  rw [hf]
  simp


private def classOf {α : Type*} (A : Group α) : IsoClass α :=
  Quotient.mk (lawSetoid α) A

private theorem class_transport {α : Type*} (A : Group α) (e : Equiv.Perm α) :
    classOf (transport A e) = classOf A :=
  (Quotient.sound (show ∃ f, Preserves A (transport A e) f from ⟨e,transport_preserves A e⟩)).symm

private noncomputable def relabel {α : Type*} (p : IsoClass α × Equiv.Perm α) : Group α :=
  transport p.1.out p.2

private theorem class_relabel {α : Type*} (p : IsoClass α × Equiv.Perm α) :
    classOf (relabel p) = p.1 :=
  (class_transport _ _).trans (Quotient.out_eq _)

private theorem relabel_surjective (α : Type*) : Function.Surjective (@relabel α) := by
  intro B
  let C := classOf B
  have h : classOf C.out = classOf B := Quotient.out_eq C
  obtain ⟨e,he⟩ : ∃ e, Preserves C.out B e := Quotient.exact h
  exact ⟨(C,e),forcedLaw e he⟩

/-- Each isomorphism class accounts for at most one law per labelling. -/
theorem labelled_upper (α : Type*) [Finite α] :
    Nat.card (Group α) ≤ Nat.card (IsoClass α) * (Nat.card α).factorial := by
  letI := Fintype.ofFinite α
  have h := Nat.card_le_card_of_surjective (@relabel α) (relabel_surjective α)
  simpa only [Nat.card_prod,Nat.card_perm] using h

private theorem tuple_generates (G : Type*) [Group G] [Finite G] (r : ℕ)
    (order_le : Nat.card G ≤ 2^r) :
    ∃ tuple : Fin r → G, Subgroup.closure (Set.range tuple) = ⊤ := by
  classical
  obtain ⟨S,gen,bound⟩ := small_generators G
  have sr : S.card ≤ r :=
    (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp (bound.trans order_le)
  obtain ⟨e⟩ : Nonempty (S ↪ Fin r) :=
    Function.Embedding.nonempty_of_card_le (by simpa using sr)
  let tuple := Function.extend e (fun s : S => (s : G)) (fun _ => (1:G))
  refine ⟨tuple,top_unique ?_⟩
  rw [←gen]
  apply Subgroup.closure_mono
  intro x hx
  exact ⟨e ⟨x,hx⟩, e.injective.extend_apply _ _ _⟩

/-- The factorial number of labellings of each class loses at most a factor
of the group order to the power r when its order is at most two to the power r. -/
theorem labelled_lower (α : Type*) [Finite α] (r : ℕ) (order_le : Nat.card α ≤ 2^r) :
    Nat.card (IsoClass α) * (Nat.card α).factorial ≤ Nat.card (Group α) * Nat.card α^r := by
  classical
  letI := Fintype.ofFinite α
  have ex (C : IsoClass α) :=
    @tuple_generates α C.out inferInstance r order_le
  let tuple (C : IsoClass α) := (ex C).choose
  let encode (p : IsoClass α × Equiv.Perm α) : Group α × (Fin r → α) :=
    (relabel p, fun i => p.2 (tuple p.1 i))
  have inj : Function.Injective encode := by
    rintro ⟨C,e⟩ ⟨D,f⟩ eq
    have laws : relabel (C,e) = relabel (D,f) := congrArg Prod.fst eq
    have classes : C = D := (class_relabel (C,e)).symm.trans ((congrArg classOf laws).trans (class_relabel (D,f)))
    subst D
    have agree : ∀ i, e (tuple C i) = f (tuple C i) := congrFun (congrArg Prod.snd eq)
    let A := C.out
    let B := relabel (C,e)
    letI : Group α := A
    have he : Preserves A B e := transport_preserves A e
    have hf : Preserves A B f := by
      change Preserves C.out (relabel (C,e)) f
      rw [laws]; exact transport_preserves _ _
    let diff : α ≃* α := {
      toEquiv := e.trans f.symm
      map_mul' := fun x y => by
        apply f.injective
        change f (f.symm (e (A.mul x y))) = f (A.mul (f.symm (e x)) (f.symm (e y)))
        rw [hf]
        simp [he x y] }
    have bits : diff.toMonoidHom = MonoidHom.id α :=
      MonoidHom.eq_of_eqOn_dense (ex C).choose_spec (by
        rintro _ ⟨i,rfl⟩
        change f.symm (e (tuple C i)) = tuple C i
        rw [agree i]; simp)
    have ef : e = f := by
      ext x
      have eqx := DFunLike.congr_fun bits x
      change f.symm (e x) = x at eqx
      exact (f.symm_apply_eq.mp eqx)
    simp [ef]
  have h := Nat.card_le_card_of_injective encode inj
  simpa only [Nat.card_prod,Nat.card_fun,Nat.card_perm,Nat.card_fin] using h



/-- Largest exponent in the prime factorization, with value zero at one. -/
def primeHeight (n : ℕ) := n.primeFactors.sup n.factorization

private theorem prime_height_bound (r : ℕ) (hr : 0 < r) :
    3 * primeHeight (2^r+1) ≤ 2 * (r+1) := by
  let n := 2^r+1
  have upper : n ≤ 2^(r+1) := by
    dsimp [n]
    rw [pow_succ]
    have := Nat.two_pow_pos r
    omega
  have two_out : ¬ 2 ∣ n := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r ≠ 0)
    simp [n,pow_succ]
  have each (p : ℕ) (hp : p ∈ n.primeFactors) : 3*n.factorization p ≤ 2*(r+1) := by
    obtain ⟨prime,dvd,_⟩ := Nat.mem_primeFactors.mp hp
    have ne : p ≠ 2 := fun eq => two_out (eq ▸ dvd)
    have p3 : 3 ≤ p := by have := prime.two_le; omega
    let k := n.factorization p
    have pk : p^k ≤ n := Nat.le_of_dvd (by dsimp [n]; positivity) (Nat.ordProj_dvd n p)
    have c : 3^k ≤ 2^(r+1) := (Nat.pow_le_pow_left p3 _).trans (pk.trans upper)
    have z : 2^(3*k) ≤ 2^(2*(r+1)) := calc
      2^(3*k) = 8^k := by rw [pow_mul]; norm_num
      _ ≤ 9^k := Nat.pow_le_pow_left (by decide) _
      _ = (3^k)^2 := by rw [←pow_mul]; rw [Nat.mul_comm]; rw [pow_mul]; rfl
      _ ≤ (2^(r+1))^2 := Nat.pow_le_pow_left c _
      _ = 2^(2*(r+1)) := by rw [←pow_mul,Nat.mul_comm]
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp z
  change 3 * n.primeFactors.sup n.factorization ≤ _
  have h : n.primeFactors.sup n.factorization ≤ (2*(r+1))/3 :=
    Finset.sup_le fun p hp => (Nat.le_div_iff_mul_le (by decide)).mpr (by simpa [Nat.mul_comm] using each p hp)
  omega

private theorem margin (r u K : ℕ) (hr : 1000 ≤ r) (hK : K ≤ r) (hu : 3*u ≤ 2*(r+1)) :
    8*(r+1)*(u^2+K)+80*(r^2+r+1) < 5*r^3 := by
  have sq : 9*u^2 ≤ 4*(r+1)^2 := by nlinarith [Nat.mul_self_le_mul_self hu]
  have z := Nat.mul_le_mul_left (8*(r+1)) sq
  have zK := Nat.mul_le_mul_left (72*(r+1)) hK
  have strict : 32*(r+1)^3+72*(r+1)*r+720*(r^2+r+1) < 45*r^3 := by
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hr
    ring_nf
    omega
  nlinarith

/-- Higman's lower bound and Pyber's upper bound, in deliberately weakened
integer form, suffice for the strict labelled-group inequality. -/
theorem compare_counts (a g : ℕ → ℕ)
    (upper : ∀ n, a n ≤ n.factorial*g n)
    (lower : ∀ r, (2^r).factorial*g (2^r) ≤ a (2^r)*(2^r)^r)
    (higman : ∃ R, ∀ r ≥ R, 2^(r^3) ≤ g (2^r)^16)
    (pyber : ∃ K, ∀ n ≥ 2, g n ^ 10 ≤ n^(primeHeight n ^ 2 + K)) :
    ∃ R : ℕ, ∀ r ≥ R, a (2^r+1) < a (2^r) := by
  obtain ⟨R,hR⟩ := higman
  obtain ⟨K,hK⟩ := pyber
  refine ⟨max 1000 (max R K),?_⟩
  intro r hr
  have big : 1000 ≤ r := by omega
  let N := 2^r
  let s := r+1
  let u := primeHeight (N+1)
  let c := r^2+r+1
  have p : 0 < N := Nat.two_pow_pos _
  have ns : N+1 ≤ 2^s := by change N+1 ≤ 2^(r+1); rw [pow_succ]; change N+1 ≤ N*2; omega
  have a_low : 2^(r^3) ≤ g N^16 := hR r (by omega)
  have a_high : g (N+1)^10 ≤ (N+1)^(u^2+K) := hK (N+1) (by omega)
  by_contra! bad
  have compare : g N ≤ g (N+1)*2^c := by
    have hh : N.factorial*g N ≤ (N+1).factorial*g (N+1)*N^r :=
      (lower r).trans (Nat.mul_le_mul_right _ (bad.trans (upper _)))
    rw [Nat.factorial_succ] at hh
    have raw : g N ≤ g (N+1)*((N+1)*N^r) := by
      apply Nat.le_of_mul_le_mul_left (c:=N.factorial) _ (Nat.factorial_pos _)
      calc
        _ ≤ _ := hh
        _ = _ := by ring
    apply raw.trans
    apply Nat.mul_le_mul_left
    calc
      (N+1)*N^r ≤ 2^s*N^r := Nat.mul_le_mul_right _ ns
      _ = 2^c := by dsimp [s,N,c]; rw [←pow_mul,←pow_add]; ring_nf
  have h1 : 2^(5*r^3) ≤ g N^80 := calc
    _ = (2^(r^3))^5 := by rw [←pow_mul,Nat.mul_comm]
    _ ≤ (g N^16)^5 := Nat.pow_le_pow_left a_low _
    _ = _ := by rw [←pow_mul]
  have h2 : g (N+1)^80 ≤ 2^(8*s*(u^2+K)) := calc
    _ = (g (N+1)^10)^8 := by rw [←pow_mul]
    _ ≤ ((N+1)^(u^2+K))^8 := Nat.pow_le_pow_left a_high _
    _ ≤ ((2^s)^(u^2+K))^8 := Nat.pow_le_pow_left (Nat.pow_le_pow_left ns _) _
    _ = _ := by rw [←pow_mul,←pow_mul]; congr 1; ring
  have h3 : 2^(5*r^3) ≤ 2^(8*s*(u^2+K)+80*c) := calc
    _ ≤ _ := h1.trans (Nat.pow_le_pow_left compare 80)
    _ = g (N+1)^80 * (2^c)^80 := mul_pow _ _ _
    _ ≤ 2^(8*s*(u^2+K)) * (2^c)^80 := Nat.mul_le_mul_right _ h2
    _ = _ := by rw [←pow_mul,←pow_add]; congr 1; ring
  have h4 := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h3
  exact (Nat.not_le_of_lt (margin r u K big (by omega) (prime_height_bound r (by omega)))) h4

/-- The number of isomorphism classes of groups on a set of cardinality n. -/
noncomputable def unlabelledCount (n : ℕ) := Nat.card (IsoClass (Fin n))

/-- Jianing Song's eventual inequality, given the stated weak forms of the
Higman and Pyber estimates for unlabelled groups. -/
theorem song_of_enumeration
    (higman : ∃ R, ∀ r ≥ R, 2^(r^3) ≤ unlabelledCount (2^r)^16)
    (pyber : ∃ K, ∀ n ≥ 2, unlabelledCount n ^ 10 ≤ n^(primeHeight n ^ 2 + K)) :
    ∃ R : ℕ, ∀ r ≥ R, Nat.card (Group (Fin (2^r+1))) < Nat.card (Group (Fin (2^r))) :=
  compare_counts (fun n => Nat.card (Group (Fin n))) unlabelledCount
    (fun n => by
      simpa only [unlabelledCount, Nat.card_fin, Nat.mul_comm] using labelled_upper (Fin n))
    (fun r => by
      simpa only [unlabelledCount, Nat.card_fin, Nat.mul_comm] using
        labelled_lower (Fin (2^r)) r (by simp))
    higman pyber

#print axioms song_of_enumeration

end GroupLabels

/-!
# An elementary class-two family of finite 2-groups

The independent parameters are the central commutators of pairs of
distinguished generators. This is the construction behind Higman's lower
bound for the number of isomorphism classes of groups of order a power of two.
-/

namespace GroupLabels.Higman

abbrev Bits (n : ℕ) := Fin n → ZMod 2
abbrev PairIndex (n : ℕ) := {p : Fin n × Fin n // p.1 < p.2}
abbrev Parameters (d w : ℕ) := PairIndex d → Bits w
abbrev Carrier (d w : ℕ) := Bits d × Bits w

variable {d w : ℕ}

def coeff (c : Parameters d w) (i j : Fin d) : Bits w :=
  if h : i < j then c ⟨(i,j),h⟩ else 0

def twist (c : Parameters d w) (x y : Bits d) : Bits w :=
  fun k => ∑ i, ∑ j, x i * y j * coeff c i j k

private theorem twist_add_left (c : Parameters d w) (x y z : Bits d) :
    twist c (x+y) z = twist c x z + twist c y z := by
  funext k
  simp [twist, add_mul, Finset.sum_add_distrib]

private theorem twist_add_right (c : Parameters d w) (x y z : Bits d) :
    twist c x (y+z) = twist c x y + twist c x z := by
  funext k
  simp [twist, mul_add, add_mul, Finset.sum_add_distrib]

@[simp] private theorem twist_zero_left (c : Parameters d w) (x : Bits d) :
    twist c 0 x = 0 := by funext k; simp [twist]

@[simp] private theorem twist_zero_right (c : Parameters d w) (x : Bits d) :
    twist c x 0 = 0 := by funext k; simp [twist]

private theorem twist_neg_left (c : Parameters d w) (x y : Bits d) :
    twist c (-x) y = -twist c x y := by
  funext k
  simp [twist, neg_mul, Finset.sum_neg_distrib]

def product (c : Parameters d w) (a b : Carrier d w) : Carrier d w :=
  (a.1 + b.1, a.2 + b.2 + twist c a.1 b.1)

def law (c : Parameters d w) : Group (Carrier d w) := by
  letI : Mul (Carrier d w) := ⟨product c⟩
  letI : One (Carrier d w) := ⟨(0,0)⟩
  letI : Inv (Carrier d w) := ⟨fun a => (-a.1, -a.2 + twist c a.1 a.1)⟩
  apply Group.ofLeftAxioms
  · intro a b e
    apply Prod.ext
    · exact add_assoc ..
    · change (a.2+b.2+twist c a.1 b.1)+e.2+twist c (a.1+b.1) e.1 =
        a.2+(b.2+e.2+twist c b.1 e.1)+twist c a.1 (b.1+e.1)
      rw [twist_add_left,twist_add_right]
      abel
  · intro a
    change product c (0,0) a = a
    simp [product]
  · intro a
    change product c (-a.1,-a.2+twist c a.1 a.1) a = (0,0)
    simp [product,twist_neg_left,add_assoc,add_left_comm,add_comm]

def unit (i : Fin d) : Bits d := Pi.single i 1

private theorem twist_units (c : Parameters d w) (i j : Fin d) :
    twist c (unit i) (unit j) = coeff c i j := by
  funext k
  classical
  simp [twist, unit, Pi.single_apply, mul_ite, ite_mul]

def gen (i : Fin d) : Carrier d w := (unit i,0)
def central (v : Bits w) : Carrier d w := (0,v)

private theorem central_mul (c : Parameters d w) (x y : Bits w) :
    product c (central x) (central y) = central (x+y) := by
  simp [product, central]

private theorem swap (c : Parameters d w) (p : PairIndex d) :
    product c (gen p.val.1) (gen p.val.2) =
      product c (product c (gen p.val.2) (gen p.val.1)) (central (c p)) := by
  rcases p with ⟨⟨i,j⟩,h⟩
  simp [product, gen, central, twist_units, coeff, h, h.asymm, add_comm]

/-- The images of the horizontal and central basis elements under an
isomorphism into a fixed group determine every commutator parameter. -/
theorem recover {T : Type*} [Group T] (a b : Parameters d w)
    (f g : Carrier d w → T)
    (hf : ∀ x y, f (product a x y) = f x * f y)
    (hg : ∀ x y, g (product b x y) = g x * g y)
    (ig : Function.Injective g)
    (horizontal : ∀ i, f (gen i) = g (gen i))
    (vertical : ∀ j, f (central (unit j)) = g (central (unit j))) : a = b := by
  have addF (x y : Bits w) : f (central (x+y)) = f (central x) * f (central y) := by
    rw [←central_mul a, hf]
  have addG (x y : Bits w) : g (central (x+y)) = g (central x) * g (central y) := by
    rw [←central_mul b, hg]
  have oneF : f (central 0) = 1 := by
    have hh := addF 0 0
    simpa using (mul_left_cancel (show f (central 0) * f (central 0) = f (central 0) * 1 by simpa using hh.symm))
  have oneG : g (central 0) = 1 := by
    have hh := addG 0 0
    simpa using (mul_left_cancel (show g (central 0) * g (central 0) = g (central 0) * 1 by simpa using hh.symm))
  have same (v : Bits w) : f (central v) = g (central v) := by
    apply Pi.single_induction (fun z : Bits w => f (central z) = g (central z)) v
    · exact oneF.trans oneG.symm
    · intro x y hx hy
      rw [addF,addG,hx,hy]
    · intro i x
      have two : ∀ z : ZMod 2, z = 0 ∨ z = 1 := by decide
      rcases two x with rfl | rfl
      · simpa using oneF.trans oneG.symm
      · exact vertical i
  funext p
  have fa := congrArg f (swap a p)
  have gb := congrArg g (swap b p)
  simp only [hf,horizontal,same] at fa
  simp only [hg] at gb
  exact congrArg Prod.snd (ig (mul_left_cancel (fa.symm.trans gb)))

end GroupLabels.Higman

namespace GroupLabels.Higman

variable {d w : ℕ}

private theorem card_pairs (d : ℕ) : Nat.card (PairIndex d) = d.choose 2 := by
  classical
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  simpa using Finset.card_product_filter_lt (s := (Finset.univ : Finset (Fin d)))

private theorem card_bits (d : ℕ) : Nat.card (Bits d) = 2^d := by
  rw [Nat.card_fun]
  simp [Nat.card_eq_fintype_card, ZMod.card]

private theorem card_carrier (d w : ℕ) : Nat.card (Carrier d w) = 2^(d+w) := by
  rw [Nat.card_prod,card_bits,card_bits,pow_add]

private theorem labels_bound (d w : ℕ) :
    2^(w * d.choose 2) ≤ unlabelledCount (2^(d+w)) * (2^(d+w))^(d+w) := by
  classical
  let β := Fin (2^(d+w))
  let e : Carrier d w ≃ β :=
    Classical.choice (Fintype.card_eq.mp (by
      simpa only [←Nat.card_eq_fintype_card,β,Nat.card_fin] using card_carrier d w))
  let A (c : Parameters d w) : Group β := @Equiv.group _ _ e.symm (law c)
  let cls (c : Parameters d w) : IsoClass β := Quotient.mk _ (A c)
  have chooseIso (c : Parameters d w) :
      ∃ t : Equiv.Perm β, Preserves (A c) (cls c).out t := by
    apply Quotient.exact (s := lawSetoid β)
    exact (Quotient.out_eq (cls c)).symm
  let f (c : Parameters d w) := e.trans (chooseIso c).choose
  have mul_f (c : Parameters d w) (x y : Carrier d w) :
      f c (product c x y) = (cls c).out.mul (f c x) (f c y) := by
    have h := (chooseIso c).choose_spec (e x) (e y)
    change (chooseIso c).choose (e (product c (e.symm (e x)) (e.symm (e y)))) = _ at h
    simpa [f] using h
  let code (c : Parameters d w) : IsoClass β × (Fin d → β) × (Fin w → β) :=
    (cls c,fun i => f c (gen i),fun j => f c (central (unit j)))
  have inj : Function.Injective code := by
    intro a b h
    have eqc : cls a = cls b := congrArg Prod.fst h
    letI : Group β := (cls b).out
    refine recover a b (f a) (f b) ?_ (mul_f b) (f b).injective ?_ ?_
    · intro x y
      change f a _ = (cls b).out.mul _ _
      rw [←eqc]
      exact mul_f a x y
    · exact congrFun (congrArg (fun t => t.2.1) h)
    · exact congrFun (congrArg (fun t => t.2.2) h)
  have bound := Nat.card_le_card_of_injective code inj
  change Nat.card (PairIndex d → Bits w) ≤ Nat.card (IsoClass β × (Fin d → β) × (Fin w → β)) at bound
  rw [Nat.card_fun,card_bits,card_pairs,←pow_mul] at bound
  simpa only [unlabelledCount,β,Nat.card_prod,Nat.card_fun,Nat.card_fin,pow_add] using bound

private theorem room (r : ℕ) (hr : 1000 ≤ r) :
    r^3 + 16*r^2 ≤ 16 * ((r/3) * ((r-r/3).choose 2)) := by
  let t := r/3
  have base : 300 ≤ t := by dsimp [t]; omega
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le base
  have div : r/3 = 300+k := hk
  have large : 2*(299+k)+1 ≤ r-r/3 := by omega
  have upper : r ≤ 3*(300+k)+2 := by omega
  have two : (2*(299+k)+1).choose 2 = (2*(299+k)+1)*(299+k) := by
    rw [Nat.choose_two_right, Nat.add_sub_cancel]
    rw [show (2*(299+k)+1)*(2*(299+k)) = ((2*(299+k)+1)*(299+k))*2 by ring]
    omega
  have many := Nat.choose_le_choose 2 large
  rw [two] at many
  calc
    _ ≤ (3*(300+k)+2)^3+16*(3*(300+k)+2)^2 :=
      Nat.add_le_add (Nat.pow_le_pow_left upper _) (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left upper _))
    _ ≤ 16*((300+k)*((2*(299+k)+1)*(299+k))) := by ring_nf; omega
    _ ≤ _ := by rw [←div]; exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ many)

/-- A weak integer form of Higman's lower bound sufficient for A034383. -/
theorem higman_weak :
    ∃ R, ∀ r ≥ R, 2^(r^3) ≤ unlabelledCount (2^r)^16 := by
  refine ⟨1000,?_⟩
  intro r hr
  let w := r / 3
  let d := r - w
  have size : d+w=r := by dsimp [d,w]; omega
  have count := labels_bound d w
  rw [size] at count
  have budget : r^3 + 16*r^2 ≤ 16*(w*d.choose 2) := room r hr
  refine Nat.le_of_mul_le_mul_right (c := 2^(16*r^2)) ?_ (by positivity)
  calc
    2^(r^3) * 2^(16*r^2) = 2^(r^3+16*r^2) := (pow_add ..).symm
    _ ≤ 2^(16*(w*d.choose 2)) := Nat.pow_le_pow_right (by decide) budget
    _ = (2^(w*d.choose 2))^16 := by rw [←pow_mul,Nat.mul_comm]
    _ ≤ (unlabelledCount (2^r) * (2^r)^r)^16 := Nat.pow_le_pow_left count _
    _ = _ := by rw [mul_pow,←pow_mul,←pow_mul]; congr 2 <;> ring

theorem song_of_pyber
    (pyber : ∃ K, ∀ n ≥ 2, unlabelledCount n ^ 10 ≤ n^(primeHeight n ^ 2 + K)) :
    ∃ R : ℕ, ∀ r ≥ R, Nat.card (Group (Fin (2^r+1))) < Nat.card (Group (Fin (2^r))) :=
  song_of_enumeration higman_weak pyber

#print axioms song_of_pyber

end GroupLabels.Higman

#print axioms OddOrder.feitThompson
