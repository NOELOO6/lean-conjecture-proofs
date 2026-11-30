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

namespace GroupLabels

/-- A cubic lower bound at the power of two dominates the number of odd-order
groups whenever those are encoded with one short row per prime factor. -/
theorem compare_by_factor_count (a g w : ℕ → ℕ)
    (upper : ∀ n, a n ≤ n.factorial*g n)
    (lower : ∀ r, (2^r).factorial*g (2^r) ≤ a (2^r)*(2^r)^r)
    (higman : ∃ R, ∀ r ≥ R, 2^(r^3) ≤ g (2^r)^16)
    (sparse : ∃ R, ∀ r ≥ R, 64*w (2^r+1) ≤ r)
    (codes : ∀ s n, Odd n → n ≤ 2^s → g n ≤ (2^s)^(w n*(s+2))) :
    ∃ R : ℕ, ∀ r ≥ R, a (2^r+1) < a (2^r) := by
  obtain ⟨R,hR⟩ := higman
  obtain ⟨S,hS⟩ := sparse
  refine ⟨max 1000 (max R S),?_⟩
  intro r hr
  have big : 1000 ≤ r := by omega
  let N := 2^r
  let s := r+1
  let k := w (N+1)
  let c := r^2+r+1
  have pos : 0 < N := Nat.two_pow_pos _
  have ns : N+1 ≤ 2^s := by
    change N+1 ≤ 2^(r+1)
    rw [pow_succ]
    change N+1 ≤ N*2
    omega
  have oddN : Odd (N+1) := by
    obtain ⟨t,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show r≠0 by omega)
    simp [N,pow_succ]
  have low : 2^(r^3) ≤ g N^16 := hR r (by omega)
  have high : g (N+1) ≤ (2^s)^(k*(s+2)) := codes s (N+1) oddN ns
  have small : 64*k ≤ r := hS r (by omega)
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
  have inequality : 2^(r^3) ≤ 2^((s*(k*(s+2))+c)*16) := calc
    _ ≤ (g (N+1)*2^c)^16 := low.trans (Nat.pow_le_pow_left compare _)
    _ ≤ ((2^s)^(k*(s+2))*2^c)^16 := Nat.pow_le_pow_left (Nat.mul_le_mul_right _ high) _
    _ = _ := by rw [←pow_mul,←pow_add,←pow_mul]
  have impossible := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp inequality
  have scale := Nat.mul_le_mul_right ((r+1)*(r+3)) small
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le big
  dsimp [s,c] at impossible
  rw [ht] at impossible scale
  nlinarith

end GroupLabels
