import Conjectures.KurkovDigital
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Nat.Basic
import Mathlib.Data.Set.Card
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Kurkov’s triangular rook identities (A290615)

The binary recurrence proposed by Mikhail Kurkov in 2021 admits a binomial
shift formula. At alternating binary inputs this yields a factorial cube.
Its sums over dyadic intervals admit a Stirling-number convolution.
Peter Taylor proved the parametric cube property in 2021. Max Alekseyev
gave the explicit product, dyadic generating function and rook-count convolution.
Source: https://oeis.org/A290615.
-/

namespace Conjectures.KurkovRooks

def closedCount : ℕ → ℕ → ℕ
  | 0,h => if h=0 then 1 else 0
  | t+1,h => h*(closedCount t h+closedCount t (h-1))
def openCount : ℕ → ℕ → ℕ
  | 0,h => if h=0 then 1 else 0
  | t+1,h => openCount t (h+1)+h*openCount t h+closedCount t h+h*closedCount t (h-1)

open Finset
variable {α : Type*} [Fintype α] [DecidableEq α]

def Uses {t : ℕ} (f : Fin t → Option α) (x : α) : Prop := ∃ i, f i=some x
structure Valid {t : ℕ} (U : Finset α) (locked : Bool) (v : Fin t→α) (f : Fin t→Option α) : Prop where
  allowed : ∀ i x, f i=some x → x∈U ∨ ∃ j, j < i ∧ v j=x
  unique : ∀ i j x, f i=some x → f j=some x → i=j
  cover : ∀ x∈U, Uses f x
  maximal : ∀ i, f i=none → locked=false ∧ ∀ j, j < i → Uses f (v j)

def rest (U : Finset α) (z : Option α) := z.elim U (fun x => U.erase x)
def avail (U : Finset α) (z : Option α) (s : α) (out : Bool) :=
  if out then insert s (rest U z) else rest U z
def HeadOK (U : Finset α) (locked : Bool) (z : Option α) :=
  (z=none → locked=false) ∧ ∀ x, z=some x → x∈U

theorem mem_rest (U : Finset α) (z : Option α) (x : α) :
    x∈rest U z ↔ x∈U ∧ z≠some x := by cases z <;> simp [rest,ne_comm,and_comm]
theorem mem_avail (U : Finset α) (z : Option α) (s : α) (out : Bool) (x : α) :
    x∈avail U z s out ↔ (x∈U ∧ z≠some x) ∨ (x=s ∧ out=true) := by
  cases out <;> simp [avail,mem_rest,or_comm]
theorem uses_cons {t : ℕ} (z : Option α) (g : Fin t→Option α) (x : α) :
    Uses (Fin.cons z g) x ↔ z=some x ∨ Uses g x := by
  constructor
  · rintro ⟨i,h⟩
    cases i using Fin.cases with
    | zero => exact Or.inl h
    | succ i => exact Or.inr ⟨i,h⟩
  · rintro (h|⟨i,h⟩)
    · exact ⟨0,h⟩
    · exact ⟨i.succ,h⟩

/-- A source at the new vertex belongs to the remaining available set
exactly when a later row takes it. -/
theorem out_iff {t : ℕ} {U : Finset α} {z : Option α} {s : α} {b locked : Bool}
    {v : Fin t→α} {g : Fin t→Option α}
    (h : Valid (avail U z s b) locked v g) (hs : s∉U) (hd : ∀ i, v i≠s) :
    Uses g s ↔ b=true := by
  constructor
  · rintro ⟨i,hi⟩
    rcases h.allowed i s hi with h|⟨j,_,hh⟩
    · rcases (mem_avail ..).mp h with ⟨h,_⟩|⟨_,h⟩
      · contradiction
      · exact h
    · exact (hd j hh).elim
  · intro he; exact h.cover s ((mem_avail ..).mpr (.inr ⟨rfl,he⟩))

theorem strip_head {t : ℕ} {U : Finset α} {locked b : Bool} {s : α} {v : Fin t→α}
    {z : Option α} {g : Fin t→Option α} (h : Valid U locked (Fin.cons s v) (Fin.cons z g))
    (hv : ∀ i, v i∉U) (hs : s∉U) (hb : Uses g s ↔ b=true) :
    HeadOK U locked z ∧ Valid (avail U z s b) (locked || !b) v g := by
  have hz : ∀ x, z=some x → x∈U := by
    intro x he
    rcases h.allowed 0 x he with h|⟨j,hj,_⟩
    · exact h
    · exact (Fin.not_lt_zero j hj).elim
  have hzv (j : Fin t) : z≠some (v j) := fun h => hv j (hz _ h)
  have hzs : z≠some s := fun h => hs (hz _ h)
  refine ⟨⟨fun he => (h.maximal 0 he).1,hz⟩,?_⟩
  constructor
  · intro i x hi
    have hn : z≠some x := by
      intro hz'; have hh := h.unique 0 i.succ x hz' hi
      exact (Fin.succ_ne_zero _ hh.symm)
    rcases h.allowed i.succ x hi with hh|⟨j,hj,hh⟩
    · exact Or.inl ((mem_avail ..).mpr (.inl ⟨hh,hn⟩))
    · cases j using Fin.cases with
      | zero =>
        change s=x at hh
        exact Or.inl ((mem_avail ..).mpr (.inr ⟨hh.symm,hb.mp (hh ▸ ⟨i,hi⟩)⟩))
      | succ j => exact Or.inr ⟨j,Fin.succ_lt_succ_iff.mp hj,hh⟩
  · intro i j x hi hj
    exact Fin.succ_inj.mp (h.unique i.succ j.succ x hi hj)
  · intro x hx
    rcases (mem_avail ..).mp hx with ⟨hu,hz'⟩|⟨rfl,hb'⟩
    · exact ((uses_cons ..).mp (h.cover _ hu)).resolve_left hz'
    · exact hb.mpr hb'
  · intro i hi
    obtain ⟨hl,hh⟩ := h.maximal i.succ hi
    have hb' := hb.mp (((uses_cons ..).mp (hh 0 (show 0 < i.succ from Nat.zero_lt_succ _))).resolve_left hzs)
    exact ⟨by simp [hl,hb'],fun j hj => ((uses_cons ..).mp (hh j.succ (Fin.succ_lt_succ_iff.mpr hj))).resolve_left (hzv j)⟩

theorem add_head {t : ℕ} {U : Finset α} {locked b : Bool} {s : α} {v : Fin t→α}
    {z : Option α} {g : Fin t→Option α} (hz : HeadOK U locked z)
    (h : Valid (avail U z s b) (locked || !b) v g)
    (hv : ∀ i, v i∉U) (hs : s∉U) (hd : ∀ i, v i≠s) :
    Valid U locked (Fin.cons s v) (Fin.cons z g) := by
  have hb := out_iff h hs hd
  have hn (i : Fin t) (x : α) (he : z=some x) : g i≠some x := by
    intro hi
    have hx:=hz.2 x he
    rcases h.allowed i x hi with H|⟨j,_,rfl⟩
    · rcases (mem_avail ..).mp H with ⟨_,hne⟩|⟨rfl,_⟩
      · exact hne he
      · contradiction
    · exact hv _ hx
  constructor
  · intro i x hi
    cases i using Fin.cases with
    | zero => exact Or.inl (hz.2 _ hi)
    | succ i =>
      rcases h.allowed i x hi with H|⟨j,hj,he⟩
      · rcases (mem_avail ..).mp H with ⟨hx,_⟩|⟨rfl,_⟩
        · exact Or.inl hx
        · exact Or.inr ⟨0,(show 0 < i.succ from Nat.zero_lt_succ _),rfl⟩
      · exact Or.inr ⟨j.succ,Fin.succ_lt_succ_iff.mpr hj,he⟩
  · intro i j x hi hj
    cases i using Fin.cases with
    | zero =>
      cases j using Fin.cases with
      | zero => rfl
      | succ j => exact (hn j x hi hj).elim
    | succ i =>
      cases j using Fin.cases with
      | zero => exact (hn i x hj hi).elim
      | succ j => exact congrArg Fin.succ (h.unique _ _ _ hi hj)
  · intro x hx
    by_cases H : z=some x
    · exact ⟨0,H⟩
    · exact (uses_cons ..).mpr (.inr (h.cover _ ((mem_avail ..).mpr (.inl ⟨hx,H⟩))))
  · intro i hi
    cases i using Fin.cases with
    | zero => exact ⟨hz.1 hi,fun j hj => (Fin.not_lt_zero j hj).elim⟩
    | succ i =>
      obtain ⟨hl,hh⟩ := h.maximal i hi
      have hlock : locked=false ∧ b=true := by cases locked <;> cases b <;> simp_all
      refine ⟨hlock.1,?_⟩
      intro j hj
      cases j using Fin.cases with
      | zero => exact (uses_cons ..).mpr (.inr (hb.mpr hlock.2))
      | succ j => exact (uses_cons ..).mpr (.inr (hh j (Fin.succ_lt_succ_iff.mp hj)))

open Finset
variable {α : Type*} [Fintype α] [DecidableEq α]

abbrev Assign {t : ℕ} (U : Finset α) (l : Bool) (v : Fin t→α) :=
  {f : Fin t→Option α // Valid U l v f}

noncomputable def count {t : ℕ} (U : Finset α) (l : Bool) (v : Fin t→α) :=
  Nat.card (Assign U l v)

private noncomputable def splitEquiv {t : ℕ} (U : Finset α) (l : Bool) (s : α) (v : Fin t→α)
    (hv : ∀ i, v i∉U) (hs : s∉U) (hd : ∀ i, v i≠s) :
    (Σ z : {z : Option α // HeadOK U l z}, Σ b : Bool, Assign (avail U z s b) (l || !b) v) ≃
      Assign U l (Fin.cons s v) := by
  classical
  let glue : (Σ z : {z : Option α // HeadOK U l z}, Σ b : Bool, Assign (avail U z s b) (l || !b) v) →
      Assign U l (Fin.cons s v) := fun ⟨z,b,g⟩ =>
        ⟨Fin.cons z.val g.val,add_head z.property g.property hv hs hd⟩
  apply Equiv.ofBijective glue
  constructor
  · rintro ⟨⟨z,hz⟩,b,⟨g,hg⟩⟩ ⟨⟨z',hz'⟩,b',⟨g',hg'⟩⟩ he
    have ez : z=z' := by simpa [glue] using congrArg (fun a : Assign U l (Fin.cons s v) => a.val 0) he
    have eg : g=g' := by
      funext i
      simpa [glue] using congrArg (fun a : Assign U l (Fin.cons s v) => a.val i.succ) he
    subst z'; subst g'
    have hb := (out_iff hg hs hd).symm.trans (out_iff hg' hs hd)
    have hbb : b=b' := by cases b <;> cases b' <;> simp_all
    subst b'
    rfl
  · rintro ⟨f,hf⟩
    let b := decide (Uses (Fin.tail f) s)
    have hb : Uses (Fin.tail f) s ↔ b=true := by simp [b]
    have hcons : Valid U l (Fin.cons s v) (Fin.cons (f 0) (Fin.tail f)) := by rwa [Fin.cons_self_tail]
    obtain ⟨hz,ht⟩ := strip_head hcons hv hs hb
    exact ⟨⟨⟨f 0,hz⟩,b,⟨Fin.tail f,ht⟩⟩,Subtype.ext (Fin.cons_self_tail f)⟩

private noncomputable def headTrue (U : Finset α) :
    {z : Option α // HeadOK U true z} ≃ U := by
  classical
  apply Equiv.symm
  apply Equiv.ofBijective (fun x : U => (⟨some x.val,by simp [HeadOK,x.property]⟩ : {z // HeadOK U true z}))
  constructor
  · intro x y h; exact Subtype.ext (Option.some.inj (congrArg Subtype.val h))
  · rintro ⟨z,h⟩
    cases z with
    | none => exact Bool.noConfusion (h.1 rfl)
    | some z => exact ⟨⟨z,h.2 _ rfl⟩,rfl⟩

private noncomputable def headFalse (U : Finset α) :
    Option U ≃ {z : Option α // HeadOK U false z} := by
  classical
  let f : Option U → {z : Option α // HeadOK U false z} := fun z =>
    ⟨z.map Subtype.val,by cases z with
                          | none => simp [HeadOK]
                          | some z => simp [HeadOK,z.property]⟩
  apply Equiv.ofBijective f
  constructor
  · intro x y h; have he := congrArg Subtype.val h
    cases x with
    | none =>
      cases y with
      | none => rfl
      | some y =>
        have hne : (none : Option α)=some y.val := he
        cases hne
    | some x =>
      cases y with
      | none =>
        have hne : some x.val=(none : Option α) := he
        cases hne
      | some y =>
        have hval : some x.val=some y.val := he
        exact congrArg some (Subtype.ext (Option.some.inj hval))
  · rintro ⟨z,h⟩
    cases z with
    | none => exact ⟨none,rfl⟩
    | some z => exact ⟨some ⟨z,h.2 _ rfl⟩,rfl⟩

private theorem count_zero (U : Finset α) (l : Bool) (v : Fin 0→α) :
    count U l v=if U.card=0 then 1 else 0 := by
  classical
  by_cases hu : U=∅
  · subst U
    let q : Assign (∅ : Finset α) l v := ⟨Fin.elim0,⟨fun i => i.elim0, fun i => i.elim0, by simp, fun i => i.elim0⟩⟩
    haveI : Unique (Assign (∅ : Finset α) l v) := ⟨⟨q⟩,fun a => Subtype.ext (funext fun i => i.elim0)⟩
    simp [count]
  · obtain ⟨x,hx⟩ := Finset.nonempty_iff_ne_empty.mpr hu
    haveI : IsEmpty (Assign U l v) := ⟨fun a => let ⟨i,_⟩ := a.property.cover x hx; i.elim0⟩
    simp [count,hu]

theorem count_formula {t : ℕ} (U : Finset α) (l : Bool) (v : Fin t→α)
    (hv : ∀ i, v i∉U) (hinj : Function.Injective v) :
    count U l v=if l then closedCount t U.card else openCount t U.card := by
  classical
  induction t generalizing U l with
  | zero => rw [count_zero]; cases l <;> rfl
  | succ t ih =>
    let s:=v 0
    let w:=Fin.tail v
    have hs : s∉U := hv 0
    have hw (i) : w i∉U := hv i.succ
    have hd (i) : w i≠s := fun he => Fin.succ_ne_zero i (hinj he)
    have hi : Function.Injective w := fun i j he => Fin.succ_inj.mp (hinj he)
    have hc (z : Option α) (b : Bool) :
        count (avail U z s b) (l || !b) w =
        (if l || !b then closedCount t (avail U z s b).card else openCount t (avail U z s b).card) := by
      apply ih _ _ _ _ hi
      intro i h
      rcases (mem_avail ..).mp h with ⟨hu,_⟩|⟨he,_⟩
      · exact hw _ hu
      · exact hd _ he
    let F (z : Option α) := count (avail U z s false) true w + count (avail U z s true) l w
    have step : count U l v=∑ z : {z : Option α // HeadOK U l z}, F z := by
      have he := Nat.card_congr (splitEquiv U l s w hw hs hd)
      simpa [count,s,w,F,Nat.card_eq_fintype_card,Fintype.card_sigma,Fintype.sum_bool,add_comm,Fin.cons_self_tail] using he.symm
    have ins (z : Option α) : s∉rest U z := fun h => hs ((mem_rest ..).mp h).1
    have someCount (x : U) : F (some x.val)=
        closedCount t (U.card-1)+(if l then closedCount t U.card else openCount t U.card) := by
      have hf:=hc (some x.val) false
      have ht:=hc (some x.val) true
      have hs' : s∉U.erase x.val := fun h => hs (Finset.mem_of_mem_erase h)
      have hc' : U.card-1+1=U.card := by have := Finset.card_pos.mpr ⟨x.val,x.property⟩; omega
      simpa [F,avail,rest,Finset.card_insert_of_notMem hs',Finset.card_erase_of_mem x.property,hc'] using congrArg₂ (·+·) hf ht
    rw [step]
    cases l with
    | false =>
      rw [←(headFalse U).sum_comp (fun z => F z),Fintype.sum_option]
      change F none+(∑ x : U, F (some x.val))=_
      have hn : F none=closedCount t U.card+openCount t (U.card+1) := by
        have hf:=hc none false
        have ht:=hc none true
        simpa [F,avail,rest,hs,Finset.card_insert_of_notMem hs] using congrArg₂ (·+·) hf ht
      simp [hn,someCount,openCount,Finset.sum_const,Finset.card_univ,Fintype.card_coe,Nat.mul_add]
      <;> ring
    | true =>
      rw [←(headTrue U).symm.sum_comp (fun z => F z)]
      change (∑ x : U, F (some x.val))=_
      simp [someCount,closedCount,Finset.sum_const,Finset.card_univ,Fintype.card_coe,Nat.mul_add,add_comm]

open Finset

def tri (n : ℕ) : Finset (Fin n × Fin n) := univ.filter fun p => p.2 ≤ p.1
def maximalRooks (n : ℕ) (S : Finset (Fin n × Fin n)) : Prop :=
  S⊆tri n ∧ (∀ p∈S,∀ q∈S,p≠q → p.1≠q.1 ∧ p.2≠q.2) ∧
    ∀ p∈tri n,∃ q∈S,q.1=p.1 ∨ q.2=p.2

private theorem row_eq {n : ℕ} {S : Finset (Fin n × Fin n)} (H : maximalRooks n S)
    {p q : Fin n × Fin n} (hp : p∈S) (hq : q∈S) (he : p.1=q.1) : p=q := by
  by_contra hn
  exact (H.2.1 p hp q hq hn).1 he
private theorem col_eq {n : ℕ} {S : Finset (Fin n × Fin n)} (H : maximalRooks n S)
    {p q : Fin n × Fin n} (hp : p∈S) (hq : q∈S) (he : p.2=q.2) : p=q := by
  by_contra hn
  exact (H.2.1 p hp q hq hn).2 he

noncomputable def predecessor {n : ℕ} (S : Finset (Fin n × Fin n)) : Fin (n+1) → Option (Fin (n+1)) := by
  classical
  exact Fin.cases none (fun i => if h : ∃ c, (i,c)∈S then some h.choose.castSucc else none)

private theorem pred_mem {n : ℕ} {S : Finset (Fin n × Fin n)} (H : maximalRooks n S)
    (i c : Fin n) : predecessor S i.succ=some c.castSucc ↔ (i,c)∈S := by
  classical
  simp only [predecessor,Fin.cases_succ]
  split <;> rename_i h
  · constructor
    · intro he
      have hh : h.choose=c := Fin.ext (congrArg (fun y : Fin (n+1) => y.val) (Option.some.inj he))
      exact hh ▸ h.choose_spec
    · intro hm
      have he := row_eq H h.choose_spec hm rfl
      exact congrArg (fun x : Fin n × Fin n => some x.2.castSucc) he
  · simp [show (i,c)∉S from fun he => h ⟨c,he⟩]

private theorem pred_source {n : ℕ} {S : Finset (Fin n × Fin n)}
    {i : Fin n} {x : Fin (n+1)} (he : predecessor S i.succ=some x) :
    ∃ c : Fin n, c.castSucc=x ∧ (i,c)∈S := by
  classical
  simp only [predecessor,Fin.cases_succ] at he
  split at he <;> rename_i h
  · exact ⟨h.choose,Option.some.inj he,h.choose_spec⟩
  · contradiction

theorem pred_valid {n : ℕ} {S : Finset (Fin n × Fin n)} (H : maximalRooks n S) :
    Valid ∅ false id (predecessor S) := by
  constructor
  · intro i x he
    cases i using Fin.cases with
    | zero => simp [predecessor] at he
    | succ i =>
      obtain ⟨c,rfl,hc⟩ := pred_source he
      have ha : c ≤ i := (mem_filter.mp (H.1 hc)).2
      exact Or.inr ⟨c.castSucc,by change c.val < i.val+1; omega,rfl⟩
  · intro i j x hi hj
    cases i using Fin.cases with
    | zero => simp [predecessor] at hi
    | succ i =>
      cases j using Fin.cases with
      | zero => simp [predecessor] at hj
      | succ j =>
        obtain ⟨c,rfl,hc⟩ := pred_source hi
        have hq := (pred_mem H j c).mp hj
        exact congrArg (fun p : Fin n × Fin n => p.1.succ) (col_eq H hc hq rfl)
  · simp
  · intro i hi
    refine ⟨rfl,?_⟩
    intro j hj
    cases i using Fin.cases with
    | zero => exact (Fin.not_lt_zero j hj).elim
    | succ i =>
      have hlt : j.val < i.val+1 := hj
      let c : Fin n := ⟨j.val,by have := i.isLt; omega⟩
      have he : c.castSucc=j := Fin.ext rfl
      have hcell : (i,c)∈tri n := mem_filter.mpr ⟨mem_univ _,show j.val ≤ i.val by omega⟩
      obtain ⟨q,hq,hr|hc⟩ := H.2.2 _ hcell
      · have hm : (i,q.2)∈S := by simpa [hr] using (show (q.1,q.2)∈S from hq)
        rw [(pred_mem H i q.2).mpr hm] at hi
        contradiction
      · refine ⟨q.1.succ,?_⟩
        change predecessor S q.1.succ=some j
        change q.2=c at hc
        rw [←he,←hc]
        exact (pred_mem H q.1 q.2).mpr hq

def placement {n : ℕ} (f : Fin (n+1)→Option (Fin (n+1))) : Finset (Fin n × Fin n) :=
  univ.filter fun p => f p.1.succ=some p.2.castSucc

private theorem mem_place {n : ℕ} (f : Fin (n+1)→Option (Fin (n+1))) (p : Fin n × Fin n) :
    p∈placement f ↔ f p.1.succ=some p.2.castSucc := by simp [placement]

private theorem before {n : ℕ} {f : Fin (n+1)→Option (Fin (n+1))}
    (H : Valid ∅ false id f) {i x} (he : f i=some x) : x < i := by
  rcases H.allowed _ _ he with ha|⟨j,hj,hh⟩
  · exact (Finset.notMem_empty _ ha).elim
  · change j=x at hh; rwa [←hh]

theorem placement_valid {n : ℕ} {f : Fin (n+1)→Option (Fin (n+1))}
    (H : Valid ∅ false id f) : maximalRooks n (placement f) := by
  constructor
  · intro p hp
    have h := before H ((mem_place ..).mp hp)
    exact mem_filter.mpr ⟨mem_univ _,show p.2.val ≤ p.1.val from Nat.le_of_lt_succ h⟩
  constructor
  · intro p hp q hq hn
    have hp' := (mem_place ..).mp hp
    have hq' := (mem_place ..).mp hq
    constructor
    · intro he
      rw [he,hq'] at hp'
      exact hn (Prod.ext he (Fin.ext (congrArg (fun y : Fin (n+1) => y.val) (Option.some.inj hp').symm)))
    · intro he
      rw [he] at hp'
      exact hn (Prod.ext (Fin.succ_inj.mp (H.unique _ _ _ hp' hq')) he)
  · intro p hp
    have hle : p.2 ≤ p.1 := (mem_filter.mp hp).2
    cases he : f p.1.succ with
    | some x =>
      have hlt : x.val < p.1.val+1 := before H he
      let c : Fin n := ⟨x.val,by have := p.1.isLt; omega⟩
      refine ⟨(p.1,c),(mem_place ..).mpr ?_,Or.inl rfl⟩
      exact he
    | none =>
      have hlt : p.2.castSucc < p.1.succ := by change p.2.val < p.1.val+1; exact Nat.lt_succ_of_le hle
      obtain ⟨i,hi⟩ := (H.maximal _ he).2 _ hlt
      cases i using Fin.cases with
      | zero => exact (Fin.not_lt_zero _ (before H hi)).elim
      | succ i => exact ⟨(i,p.2),(mem_place ..).mpr hi,Or.inr rfl⟩

noncomputable def boardEquiv (n : ℕ) :
    {S : Finset (Fin n × Fin n) // maximalRooks n S} ≃
    {f : Fin (n+1)→Option (Fin (n+1)) // Valid ∅ false id f} where
  toFun S := ⟨predecessor S.val,pred_valid S.property⟩
  invFun f := ⟨placement f.val,placement_valid f.property⟩
  left_inv S := by
    apply Subtype.ext; ext p; exact (mem_place ..).trans (pred_mem S.property ..)
  right_inv f := by
    apply Subtype.ext
    funext i
    cases i using Fin.cases with
    | zero =>
      change none=f.val 0
      cases h : f.val 0 with
      | none => rfl
      | some x => exact (Fin.not_lt_zero _ (before f.property h)).elim
    | succ i =>
      have H := placement_valid f.property
      change predecessor (placement f.val) i.succ=f.val i.succ
      cases h : f.val i.succ with
      | none =>
        cases he : predecessor (placement f.val) i.succ with
        | none => rfl
        | some x =>
          obtain ⟨c,_,hc⟩ := pred_source he
          have hp := (mem_place ..).mp hc
          rw [h] at hp; contradiction
      | some x =>
        have hlt : x.val < i.val+1 := before f.property h
        let c : Fin n := ⟨x.val,by have := i.isLt; omega⟩
        exact (pred_mem H i c).mpr ((mem_place ..).mpr h)

open Finset
open Nat (stirlingSecond)

theorem closed_eq (t h : ℕ) : closedCount t h=h.factorial*stirlingSecond t h := by
  induction t generalizing h with
  | zero => cases h <;> simp [closedCount]
  | succ t ih =>
    cases h with
    | zero => simp [closedCount]
    | succ h => simp [closedCount,ih,Nat.stirlingSecond_succ_succ,Nat.factorial_succ]; ring

private def weight (K s : ℕ) (f : ℕ→ℕ) := ∑ h ∈ range (K+1), stirlingSecond s h*f h
private def edge (K s t : ℕ) := ∑ h ∈ range (K+1), h.factorial*stirlingSecond (s+1) (h+1)*stirlingSecond t h

private theorem weight_step (K s : ℕ) (hs : s < K) (f : ℕ→ℕ) :
    weight K (s+1) f=weight K s (fun h => f (h+1)+h*f h) := by
  unfold weight
  conv_lhs => rw [sum_range_succ']
  have atom (h : ℕ) : stirlingSecond (s+1) (h+1)*f (h+1)=
      stirlingSecond s h*f (h+1)+stirlingSecond s (h+1)*((h+1)*f (h+1)) := by
    rw [Nat.stirlingSecond_succ_succ]; ring
  simp only [Nat.stirlingSecond_succ_zero,zero_mul,add_zero,atom,Nat.mul_add,sum_add_distrib]
  have hz := Nat.stirlingSecond_eq_zero_of_lt hs
  have h1 := sum_range_succ (fun h => stirlingSecond s h*f (h+1)) K
  simp [hz] at h1
  have h2 := sum_range_succ' (fun h => stirlingSecond s h*(h*f h)) K
  simp only [Nat.zero_mul,Nat.mul_zero,add_zero] at h2
  rw [h1,h2]

private theorem weight_closed (K s t : ℕ) (hs : s < K) :
    weight K s (fun h => closedCount t h+h*closedCount t (h-1)) = edge K s t := by
  unfold weight edge
  simp_rw [Nat.mul_add,sum_add_distrib]
  have h2 := sum_range_succ' (fun h => stirlingSecond s h*(h*closedCount t (h-1))) K
  simp only [Nat.zero_mul,Nat.mul_zero,add_zero,Nat.add_sub_cancel] at h2
  rw [h2]
  have h1 := sum_range_succ (fun h => stirlingSecond s h*closedCount t h) K
  have h3 := sum_range_succ (fun h => h.factorial*stirlingSecond (s+1) (h+1)*stirlingSecond t h) K
  simp only [Nat.stirlingSecond_eq_zero_of_lt hs,Nat.stirlingSecond_eq_zero_of_lt (show s+1 < K+1 by omega),zero_mul,mul_zero,add_zero] at h1 h3
  rw [h1,h3,←sum_add_distrib]
  apply sum_congr rfl
  intro h _
  rw [closed_eq,Nat.stirlingSecond_succ_succ]
  ring

private theorem weight_open (K s t : ℕ) (hs : s < K) :
    weight K s (openCount (t+1))=weight K (s+1) (openCount t)+edge K s t := by
  rw [weight_step _ _ hs,←weight_closed _ _ _ hs]
  unfold weight
  rw [←sum_add_distrib]
  apply sum_congr rfl
  intro h _
  rw [openCount]; ring

private theorem weight_base (K s : ℕ) : weight K s (openCount 0)=stirlingSecond s 0 := by
  classical
  unfold weight
  rw [sum_range_succ']
  simp [openCount]

private theorem telescope (K s t : ℕ) (ht : s+t ≤ K) :
    weight K s (openCount t)=stirlingSecond (s+t) 0+∑ i ∈ range t, edge K (s+i) (t-1-i) := by
  induction t generalizing s with
  | zero => simp [weight_base]
  | succ t ih =>
    rw [weight_open _ _ _ (by omega),ih (s+1) (by omega)]
    conv_rhs => rw [sum_range_succ']
    simp only [Nat.add_sub_cancel,add_zero,Nat.sub_zero]
    have eq (i : ℕ) : edge K (s+1+i) (t-1-i)=edge K (s+(i+1)) (t-(i+1)) := by
      congr 1 <;> omega
    simp_rw [eq]
    rw [show s+1+t=s+(t+1) by omega]; omega

theorem openConv (n : ℕ) : openCount (n+2) 0=∑ j ∈ range (n+1), j.factorial*conv (n+2) j (j+1) := by
  have ht:=telescope (n+2) 0 (n+2) (by omega)
  have wz : weight (n+2) 0 (openCount (n+2))=openCount (n+2) 0 := by
    unfold weight; rw [sum_range_succ']; simp
  rw [wz] at ht
  simp only [zero_add,Nat.stirlingSecond_succ_zero,zero_add] at ht
  rw [ht]
  unfold edge
  rw [Finset.sum_comm]
  have folded (h : ℕ) :
      (∑ x ∈ range (n+2), h.factorial*stirlingSecond (x+1) (h+1)*stirlingSecond (n+2-1-x) h)=h.factorial*conv (n+2) h (h+1) := by
    conv_rhs => rw [conv_symm,conv,Finset.sum_range_succ']
    simp only [Nat.stirlingSecond_zero_succ,zero_mul,add_zero,Finset.mul_sum,Nat.mul_assoc]
    apply sum_congr rfl; intro x _
    rw [show n+2-(x+1)=n+2-1-x by omega]
  simp_rw [folded]
  rw [sum_range_succ,sum_range_succ (n:=n+1)]
  simp [conv_small (n+2) (n+2) (n+2+1) (by omega),conv_small (n+2) (n+1) (n+1+1) (by omega)]

open Finset

theorem maximal_count (n : ℕ) :
    Set.ncard {S : Finset (Fin n × Fin n) | maximalRooks n S}=openCount (n+1) 0 := by
  have he := Nat.card_congr (boardEquiv n)
  have hc := count_formula (∅ : Finset (Fin (n+1))) false (id : Fin (n+1)→Fin (n+1)) (by simp) Function.injective_id
  change Nat.card {S : Finset (Fin n × Fin n) // maximalRooks n S}=_
  exact he.trans (by simpa [count] using hc)

theorem kurkov_both (b : ℕ→ℕ) (R : Rules b) :
    (∀ n : ℕ, 0 < n → Set.ncard {S : Finset (Fin n × Fin n) | maximalRooks n S}
       = ∑ k ∈ range (2^(n-1)), b k) ∧
      (∀ n : ℕ, b ((4^n-1)/3)=((n+1)/2).factorial^3) := by
  refine ⟨?_,factorial_cube b R⟩
  rintro (_|n) hn
  · omega
  · rw [maximal_count,openConv,Nat.add_sub_cancel,prefix_stirling b R]

end Conjectures.KurkovRooks
