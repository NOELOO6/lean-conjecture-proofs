module

public import Conjectures.LozengeLattice

/-! # Local evaluation by deleting triangles

Deleting a finite list of vertices changes each matching count by a
sum of smaller matching counts. At a fixed order the recursion only
inspects a bounded neighborhood of the list. Global matching numbers
enter as the values on the empty deletion list.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching

def translate (p : Pos) (v : Vtx) : Vtx := (v.1,p+v.2)
theorem translate_inj (p : Pos) : Function.Injective (translate p) := by
  rintro ⟨g,a⟩ ⟨h,b⟩ e
  obtain ⟨rfl,eq⟩ : g=h ∧ p+a=p+b := Prod.mk.inj e
  exact Prod.ext rfl (add_left_cancel eq)

theorem translate_step (p : Pos) (v : Vtx) (i : Fin 3) :
    step (translate p v) i=translate p (step v i) := by
  rcases v with ⟨_ | _,q⟩ <;> simp [translate,step,add_assoc,add_sub_assoc]

noncomputable def blocked (B : Finset (Edge Vtx)) : List Vtx → Finset (Edge Vtx)
  | [] => B
  | v::F => hide (blocked B F) v

theorem blocked_mem (B : Finset (Edge Vtx)) (F : List Vtx) (e : Edge Vtx) :
    e∈blocked B F ↔ e∈B ∧ ∀ v∈F, ¬touches e v := by
  induction F with
  | nil => simp [blocked]
  | cons v F ih => simp only [blocked,hide,mem_filter,ih,List.forall_mem_cons]; tauto

def allowedStep (p : Pos) (F : List Vtx) (v : Vtx) (i : Fin 3) :=
  nonneg (p+v.2) ∧ nonneg (p+(step v i).2) ∧ v∉F ∧ step v i∉F

instance (p : Pos) (F : List Vtx) (v : Vtx) (i : Fin 3) : Decidable (allowedStep p F v i) := by
  unfold allowedStep; infer_instance

theorem level_trans {m : ℕ} {p : Pos} (hp : p∈bases m) {v : Vtx} (hv : level 0 v) :
    level m (translate p v) := by
  have e := (mem_bases.mp hp).2
  dsimp [level,translate] at *
  rw [total_add,e,hv]
  simp

theorem available {m : ℕ} {p : Pos} (hp : p∈bases m) (F : List Vtx)
    (v : Vtx) (hv : level 0 v) (i : Fin 3) :
    around (translate p v) i∈blocked (board m) (F.map (translate p)) ↔ allowedStep p F v i := by
  classical
  rw [blocked_mem,around_mem,translate_step]
  have lev := level_trans hp hv
  have lev' := level_trans hp (step_level hv i)
  simp only [inside,lev,lev',and_true,List.forall_mem_map,around_vertices,translate_step,
    (translate_inj p).eq_iff,allowedStep]
  dsimp only [translate]
  grind

theorem incident_blocked {m : ℕ} {p : Pos} (hp : p∈bases m) (F : List Vtx)
    (v : Vtx) (hv : level 0 v) :
    incident (blocked (board m) (F.map (translate p))) (translate p v)=
      (univ.filter (allowedStep p F v)).image (around (translate p v)) := by
  classical
  ext e
  constructor
  · intro h
    obtain ⟨hm,ht⟩ := mem_filter.mp h
    obtain ⟨i,rfl⟩ := covers ((blocked_mem ..).mp hm).1 ht
    exact mem_image.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,(available hp F v hv i).mp hm⟩,rfl⟩
  · intro h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    exact mem_filter.mpr ⟨(available hp F v hv i).mpr (mem_filter.mp hi).2,around_incident ..⟩

theorem erase_around (B : Finset (Edge Vtx)) (v : Vtx) (i : Fin 3) :
    eraseEnds B (around v i)=hide (hide B v) (step v i) := by
  classical
  rcases v with ⟨_ | _,q⟩
  · rfl
  · ext e
    simp only [eraseEnds,mem_hide,around,edge,step,sub_add_cancel]
    tauto

def three {A : Type*} [Add A] (f : Fin 3 → A) := f 0+f 1+f 2

theorem sum_three {A : Type*} [AddCommMonoid A] (f : Fin 3 → A) :
    (∑ i : Fin 3, f i)=three f := by simp [Fin.sum_univ_three,three,add_assoc]

def removeValues {A : Type*} [AddCommGroup A] (p : Pos) (prev : List Vtx → A) (start : A) :
    List Vtx → A
  | [] => start
  | v::F => removeValues p prev start F - three (fun i =>
      if allowedStep p F v i then prev (step v i::v::F) else 0)

def localValue {A : Type*} [AddCommGroup A] (p : Pos) (c : ℕ → A) : ℕ → List Vtx → A
  | 0 => fun _ => c 0
  | k+1 => removeValues p (localValue p c k) (c (k+1))

noncomputable def remaining (m : ℕ) (p : Pos) (F : List Vtx) := blocked (board m) (F.map (translate p))

theorem local_count {m : ℕ} {p : Pos} (hp : p∈bases m) (k : ℕ) (F : List Vtx)
    (hF : ∀ v∈F, level 0 v) :
    localValue p (count (board m)) k F=count (remaining m p F) k := by
  induction k generalizing F with
  | zero => simp [localValue,zero_count]
  | succ k ih =>
    induction F with
    | nil => rfl
    | cons v F htail =>
      obtain ⟨hv,hs⟩ := List.forall_mem_cons.mp hF
      have h := delete_count (remaining m p F) (translate p v) k
      change localValue p (count (board m)) (k+1) F - three _=
        count (hide (remaining m p F) (translate p v)) (k+1)
      rw [htail hs]
      apply sub_eq_of_eq_add
      convert h using 1
      rw [remaining,incident_blocked hp F v hv,sum_image (around_inj _).injOn,sum_filter,sum_three]
      congr 1
      apply congrArg three
      funext i
      by_cases ok : allowedStep p F v i
      · simp only [if_pos ok]
        rw [ih _ (by simp only [List.forall_mem_cons]; exact ⟨step_level hv i,hv,hs⟩)]
        rw [erase_around,translate_step]
        rfl
      · simp only [if_neg ok]

def seeds (i : Fin 3) : List Vtx := [(.up,dir i),(.down,0)]

theorem seed_level (i : Fin 3) : ∀ v∈seeds i, level 0 v := by
  simp [seeds,level,dir_total,show total 0=0 from rfl]

theorem root_count {m : ℕ} {p : Pos} (hp : p∈bases m) (i : Fin 3) (k : ℕ) :
    localValue p (count (board m)) k (seeds i)=count (eraseEnds (board m) (edge p i)) k := by
  rw [local_count hp _ _ (seed_level i)]
  simp [remaining,seeds,translate,blocked,eraseEnds,edge]

theorem lozenge_count (m k : ℕ) :
    ((k+1 : ℕ) : ℤ)*count (board m) (k+1)=
      ∑ p∈bases m, three (fun i => localValue p (count (board m)) k (seeds i)) := by
  rw [marked,sum_board]
  apply sum_congr rfl
  intro p hp
  simp_rw [root_count hp]
  apply sum_three

end Conjectures.Lozenge
