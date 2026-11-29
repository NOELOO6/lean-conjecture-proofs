import RookState
import RookNumbers
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
namespace Conjectures.KurkovRooks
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
    cases x <;> cases y <;> simpa [f,Subtype.ext_iff] using he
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
end Conjectures.KurkovRooks
