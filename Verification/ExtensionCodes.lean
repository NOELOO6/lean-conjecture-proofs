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
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.GroupAction.ConjAct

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
      letI : Group (Fin (Nat.card H)) := B.out
      Nonempty (Fin (Nat.card H) ≃* H) := by
  classical
  letI := Fintype.ofFinite H
  let e : Fin (Nat.card H) ≃ H := (Fintype.equivFinOfCardEq (Nat.card_eq_fintype_card.symm)).symm
  let A : Group (Fin (Nat.card H)) := e.group
  let B : IsoClass (Fin (Nat.card H)) := Quotient.mk _ A
  obtain ⟨f,hf⟩ : ∃ f, Preserves B.out A f :=
    Quotient.exact (s := lawSetoid _) (Quotient.out_eq B)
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
  letI : Nontrivial (Fin n) := (Nat.one_lt_card_iff_nontrivial _).mp (by simpa using hn)
  letI : Group.IsSolvable (Fin n) := sol
  obtain ⟨H,normal,t,ht,hgen⟩ := quotient_generator (Fin n)
  letI := normal
  let p := Nat.card ((Fin n) ⧸ H)
  let m := Nat.card H
  let q := QuotientGroup.mk' H
  have qne : q t ≠ 1 := fun h => ht ((QuotientGroup.eq_one_iff _).mp h)
  letI : Nontrivial ((Fin n) ⧸ H) := ⟨⟨q t,1,qne⟩⟩
  refine ⟨m,p,Nat.one_lt_card,?_,?_⟩
  · simpa [p,m] using (Subgroup.card_eq_card_quotient_mul_card_subgroup H).symm
  obtain ⟨B,⟨e⟩⟩ := class_model H
  letI : Group (Fin m) := B.out
  let a : Fin m ≃* Fin m := (e.trans (MulAut.conjNormal t).symm).trans e.symm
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
