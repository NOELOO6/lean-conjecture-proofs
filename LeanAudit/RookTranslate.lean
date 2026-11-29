import RookState
import Mathlib.Data.Set.Card
namespace Conjectures.KurkovRooks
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

end Conjectures.KurkovRooks
