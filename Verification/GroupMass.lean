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

/-!
# Generators and automorphisms of finite groups

For a group of order at most two to the power r, the automorphism group has
at most the order of the group to the power r elements.  This controls the
loss from automorphisms when counting labelled group structures in A034383.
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


abbrev LawIso {α : Type*} (A B : Group α) := @MulEquiv α α A.toMul B.toMul

def lawSetoid (α : Type*) : Setoid (Group α) where
  r A B := Nonempty (LawIso A B)
  iseqv := ⟨fun A => ⟨@MulEquiv.refl _ A.toMul⟩,
    fun ⟨f⟩ => ⟨f.symm⟩, fun ⟨f⟩ ⟨g⟩ => ⟨f.trans g⟩⟩

abbrev IsoClass (α : Type*) := Quotient (lawSetoid α)

private instance lawFinite (α : Type*) [Finite α] : Finite (Group α) :=
  Finite.of_injective (fun A : Group α => A.mul) (fun _ _ h => Group.ext h)

private instance isoFinite {α : Type*} [Finite α] {A B : Group α} : Finite (LawIso A B) :=
  Finite.of_injective (fun f : LawIso A B => f.toEquiv) (fun _ _ h => MulEquiv.ext (Equiv.congr_fun h))

private def transport {α : Type*} (A : Group α) (e : Equiv.Perm α) : Group α :=
  @Equiv.group _ _ e.symm A

private def transportIso {α : Type*} (A : Group α) (e : Equiv.Perm α) : LawIso A (transport A e) where
  toEquiv := e
  map_mul' x y := by
    change e (A.mul x y) = e (A.mul (e.symm (e x)) (e.symm (e y)))
    simp

private theorem forcedLaw {α : Type*} {A B : Group α} (f : LawIso A B) :
    transport A f.toEquiv = B := by
  apply Group.ext
  funext x y
  change f (A.mul (f.symm x) (f.symm y)) = B.mul x y
  rw [f.map_mul]
  simp


private def classOf {α : Type*} (A : Group α) : IsoClass α :=
  Quotient.mk (lawSetoid α) A

private theorem class_transport {α : Type*} (A : Group α) (e : Equiv.Perm α) :
    classOf (transport A e) = classOf A :=
  (Quotient.sound (show Nonempty (LawIso A (transport A e)) from ⟨transportIso A e⟩)).symm

private noncomputable def relabel {α : Type*} (p : IsoClass α × Equiv.Perm α) : Group α :=
  transport p.1.out p.2

private theorem class_relabel {α : Type*} (p : IsoClass α × Equiv.Perm α) :
    classOf (relabel p) = p.1 :=
  (class_transport _ _).trans (Quotient.out_eq _)

private theorem relabel_surjective (α : Type*) : Function.Surjective (@relabel α) := by
  intro B
  let C := classOf B
  have h : classOf C.out = classOf B := Quotient.out_eq C
  obtain ⟨f⟩ : Nonempty (LawIso C.out B) := Quotient.exact h
  exact ⟨(C,f.toEquiv),forcedLaw f⟩

/-- Each isomorphism class accounts for at most one law per labelling. -/
theorem labelled_upper (α : Type*) [Finite α] :
    Nat.card (Group α) ≤ Nat.card (IsoClass α) * (Nat.card α).factorial := by
  letI := Fintype.ofFinite α
  have h := Nat.card_le_card_of_surjective (@relabel α) (relabel_surjective α)
  simpa [Nat.card_prod,Nat.card_eq_fintype_card,Fintype.card_perm] using h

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
    let a : LawIso A B := transportIso A e
    let b : LawIso A B := laws ▸ transportIso A f
    have be (x : α) : b x = f x := by
      change (laws ▸ transportIso A f : LawIso A B) x = _
      generalize h : relabel (C,e) = K at laws ⊢
      subst K
      cases laws
      rfl
    have bits : a.toMonoidHom = b.toMonoidHom :=
      MonoidHom.eq_of_eqOn_dense (ex C).choose_spec (by
        rintro _ ⟨i,rfl⟩
        change e _ = b _
        rw [be]; exact agree i)
    have ef : e = f := by
      ext x
      exact (DFunLike.congr_fun bits x).trans (be x)
    simp [ef]
  have h := Nat.card_le_card_of_injective encode inj
  simpa [Nat.card_prod,Nat.card_fun,Nat.card_eq_fintype_card,Fintype.card_perm] using h

end GroupLabels
