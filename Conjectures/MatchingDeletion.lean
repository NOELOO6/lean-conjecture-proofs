module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Tactic

/-! # Deletion identities for finite matchings

An edge is recorded by its two endpoints. A matching is a subset
whose distinct edges share no endpoint. Deleting a vertex splits the
matchings according to the unique incident edge, if there is one.
Marking one of the k edges gives the second identity.
-/

@[expose] public section
namespace Conjectures.Matching
open Finset
noncomputable section
open scoped Classical
variable {V : Type*} [DecidableEq V]
abbrev Edge (V : Type*) := V × V

def touches (e : Edge V) (v : V) := e.1=v ∨ e.2=v
def apart (e f : Edge V) := ¬touches f e.1 ∧ ¬touches f e.2
def legal (s : Finset (Edge V)) := ∀ e∈s, ∀ f∈s, e≠f → apart e f
def family (B : Finset (Edge V)) := B.powerset.filter legal

def hide (B : Finset (Edge V)) (v : V) := B.filter fun e => ¬touches e v
def eraseEnds (B : Finset (Edge V)) (e : Edge V) := hide (hide B e.1) e.2
def incident (B : Finset (Edge V)) (v : V) := B.filter fun e => touches e v

omit [DecidableEq V] in
theorem apart_symm {e f : Edge V} (h : apart e f) : apart f e := by
  unfold apart touches at *
  grind

omit [DecidableEq V] in
theorem mem_family {B s : Finset (Edge V)} : s∈family B ↔ s⊆B ∧ legal s := by
  simp [family]

omit [DecidableEq V] in
theorem mem_hide {B : Finset (Edge V)} {e : Edge V} {v : V} :
    e∈hide B v ↔ e∈B ∧ ¬touches e v := Finset.mem_filter

omit [DecidableEq V] in
theorem mem_erase {B : Finset (Edge V)} {e f : Edge V} :
    f∈eraseEnds B e ↔ f∈B ∧ apart e f := by
  simp only [eraseEnds,hide,mem_filter,apart]
  tauto

omit [DecidableEq V] in
theorem erased_absent {B : Finset (Edge V)} {s : Finset (Edge V)} {e : Edge V}
    (h : s∈family (eraseEnds B e)) : e∉s := by
  intro he
  exact (mem_erase.mp ((mem_family.mp h).1 he)).2.1 (Or.inl rfl)

theorem insert_bijection {B : Finset (Edge V)} {e : Edge V} (he : e∈B) :
    (family B).filter (fun s => e∈s) =
      (family (eraseEnds B e)).image (insert e) := by
  ext s
  constructor
  · intro h
    obtain ⟨hs,hes⟩ := mem_filter.mp h
    obtain ⟨hb,hl⟩ := mem_family.mp hs
    apply mem_image.mpr
    refine ⟨s.erase e,mem_family.mpr ⟨?_,?_⟩,insert_erase hes⟩
    · intro f hf
      obtain ⟨hne,hf⟩ := Finset.mem_erase.mp hf
      exact (Conjectures.Matching.mem_erase).mpr ⟨hb hf,hl _ hes _ hf hne.symm⟩
    · intro f hf g hg hne
      exact hl _ (Finset.mem_of_mem_erase hf) _ (Finset.mem_of_mem_erase hg) hne
  · intro h
    obtain ⟨t,ht,rfl⟩ := mem_image.mp h
    obtain ⟨hb,hl⟩ := mem_family.mp ht
    refine mem_filter.mpr ⟨mem_family.mpr ⟨?_,?_⟩,mem_insert_self ..⟩
    · intro f hf
      rcases mem_insert.mp hf with rfl | hf
      · exact he
      · exact (mem_erase.mp (hb hf)).1
    · intro f hf g hg hne
      rcases mem_insert.mp hf with heq | hft <;> rcases mem_insert.mp hg with geq | hgt
      · exact False.elim (hne (heq.trans geq.symm))
      · exact heq ▸ (mem_erase.mp (hb hgt)).2
      · exact geq ▸ apart_symm (mem_erase.mp (hb hft)).2
      · exact hl _ hft _ hgt hne

theorem insert_inj {B : Finset (Edge V)} (e : Edge V) :
    Set.InjOn (insert e) (family (eraseEnds B e) : Set (Finset (Edge V))) := by
  intro s hs t ht h
  have e' := congrArg (fun x : Finset (Edge V) => x.erase e) h
  simpa only [erase_insert (erased_absent hs),erase_insert (erased_absent ht)] using e'

theorem weighted_insert {B : Finset (Edge V)} {e : Edge V} (he : e∈B) (f : ℕ → ℤ) :
    ∑ s ∈ (family B).filter (fun s => e∈s), f s.card =
      ∑ t ∈ family (eraseEnds B e), f (t.card+1) := by
  rw [insert_bijection he,sum_image (insert_inj e)]
  exact sum_congr rfl fun t ht => by rw [card_insert_of_notMem (erased_absent ht)]

def count (B : Finset (Edge V)) (k : ℕ) : ℤ := ∑ s∈family B, if s.card=k then 1 else 0

theorem marked {V : Type*} [DecidableEq V] (B : Finset (Edge V)) (k : ℕ) :
    ((k+1 : ℕ) : ℤ)*count B (k+1)=∑ e∈B, count (eraseEnds B e) k := by
  let f (j : ℕ) : ℤ := if j=k+1 then 1 else 0
  have single (e : Edge V) (he : e∈B) :
      count (eraseEnds B e) k=∑ s∈(family B).filter (fun s => e∈s), f s.card := by
    rw [weighted_insert he]
    simp [count,f]
  rw [sum_congr rfl single]
  simp_rw [sum_filter]
  rw [sum_comm,count,mul_sum]
  apply sum_congr rfl
  intro s hs
  have sub := (mem_family.mp hs).1
  have eq : B.filter (fun e => e∈s)=s := by ext x; simp; exact fun h => sub h
  rw [← sum_filter,eq,sum_const,nsmul_eq_mul]
  by_cases h : s.card=k+1 <;> simp [f,h]

omit [DecidableEq V] in
theorem family_hide (B : Finset (Edge V)) (v : V) :
    family (hide B v)=(family B).filter (fun s => ∀ e∈s, ¬touches e v) := by
  ext s
  simp only [mem_family,mem_filter,hide]
  constructor
  · rintro ⟨h,hl⟩
    exact ⟨⟨fun _ he => (mem_filter.mp (h he)).1,hl⟩,fun _ he => (mem_filter.mp (h he)).2⟩
  · rintro ⟨⟨h,hl⟩,hv⟩
    exact ⟨fun _ he => mem_filter.mpr ⟨h he,hv _ he⟩,hl⟩

omit [DecidableEq V] in
theorem clash {e f : Edge V} {v : V} (h : apart e f) (he : touches e v) (hf : touches f v) :
    False := by
  rcases he with he|he
  · exact h.1 (he ▸ hf)
  · exact h.2 (he ▸ hf)

theorem weighted_hide (B : Finset (Edge V)) (v : V) (f : ℕ → ℤ) :
    ∑ s∈family B, f s.card = ∑ s∈family (hide B v), f s.card +
      ∑ e∈incident B v, ∑ t∈family (eraseEnds B e), f (t.card+1) := by
  have bridge (e : Edge V) (he : e∈incident B v) :
      ∑ t∈family (eraseEnds B e), f (t.card+1)=
        ∑ s∈family B, if e∈s then f s.card else 0 := by
    rw [← weighted_insert (mem_filter.mp he).1,sum_filter]
  rw [sum_congr rfl bridge,sum_comm (s := incident B v),family_hide,sum_filter,← sum_add_distrib]
  apply sum_congr rfl
  intro s hs
  obtain ⟨sub,hl⟩ := mem_family.mp hs
  by_cases clean : ∀ e∈s, ¬touches e v
  · rw [if_pos clean]
    have z : ∑ e∈incident B v, (if e∈s then f s.card else 0)=0 :=
      sum_eq_zero fun e he => if_neg (fun hes => clean _ hes (mem_filter.mp he).2)
    rw [z,add_zero]
  · rw [if_neg clean,zero_add]
    push Not at clean
    obtain ⟨e,hes,hev⟩ := clean
    rw [sum_eq_single e,if_pos hes]
    · intro g hg hge
      exact if_neg (fun hgs => clash (hl g hgs e hes hge) (mem_filter.mp hg).2 hev)
    · exact fun h => (h (mem_filter.mpr ⟨sub hes,hev⟩)).elim

theorem delete_count (B : Finset (Edge V)) (v : V) (k : ℕ) :
    count B (k+1)=count (hide B v) (k+1)+∑ e∈incident B v, count (eraseEnds B e) k := by
  simpa only [count,Nat.add_right_cancel_iff] using
    weighted_hide B v (fun j : ℕ => if j=k+1 then 1 else 0)

omit [DecidableEq V] in
theorem zero_count (B : Finset (Edge V)) : count B 0=1 := by
  unfold count
  rw [sum_eq_single ∅]
  · simp
  · intro s _ hn
    simp [hn]
  · intro h
    exact (h (mem_family.mpr ⟨empty_subset _,by simp [legal]⟩)).elim

end
end Conjectures.Matching
