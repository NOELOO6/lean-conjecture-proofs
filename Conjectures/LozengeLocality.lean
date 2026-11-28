module

public import Conjectures.LozengeDeletion

/-! # Range and linearity of matching deletion

At order k every recursive deletion can move at most k coordinate
units from its initial triangles. The coefficients of the resulting
linear combination of global counts are therefore constant once
all distances to the corresponding sides exceed this range.
-/

@[expose] public section
namespace Conjectures.Lozenge
open Finset Conjectures.Matching

def cap (L : ℕ) (p : Pos) : Pos := (min p.1 L,min p.2.1 L,min p.2.2 L)
def below (d : ℕ) (v : Vtx) :=
  -(d:ℤ) ≤ v.2.1 ∧ -(d:ℤ) ≤ v.2.2.1 ∧ -(d:ℤ) ≤ v.2.2.2

theorem below_mono {d e : ℕ} (h : d ≤ e) {v : Vtx} (hv : below d v) : below e v := by
  dsimp [below] at *; omega

theorem below_step {v : Vtx} {d : ℕ} (hv : below d v) (i : Fin 3) : below (d+1) (step v i) := by
  rcases v with ⟨_ | _,p⟩ <;> fin_cases i <;> dsimp [below,step,dir] at * <;> omega

theorem cap_visible {L d : ℕ} {p q : Pos} (e : cap L p=cap L q) {v : Vtx}
    (hd : d ≤ L) (hv : below d v) : nonneg (p+v.2) ↔ nonneg (q+v.2) := by
  simp only [cap,Prod.mk.injEq] at e
  dsimp [nonneg,below] at *
  omega

theorem local_cap {A : Type*} [AddCommGroup A] (c : ℕ → A) {L : ℕ} {p q : Pos}
    (e : cap L p=cap L q) (k d : ℕ) (hkd : d+k ≤ L) (F : List Vtx)
    (hb : ∀ v∈F, below d v) : localValue p c k F=localValue q c k F := by
  induction k generalizing d F with
  | zero => rfl
  | succ k ih =>
    induction F with
    | nil => rfl
    | cons v F tail =>
      obtain ⟨hv,hF⟩ := List.forall_mem_cons.mp hb
      change localValue p c (k+1) F - three _=localValue q c (k+1) F - three _
      rw [tail hF]
      congr 1
      apply congrArg three
      funext i
      have ho : allowedStep p F v i ↔ allowedStep q F v i := by
        unfold allowedStep
        rw [cap_visible e (by omega) hv,cap_visible e (by omega) (below_step hv i)]
      by_cases ok : allowedStep p F v i
      · rw [if_pos ok,if_pos (ho.mp ok)]
        apply ih (d+1) (by omega)
        simp only [List.forall_mem_cons]
        exact ⟨below_step hv i,below_mono (by omega) hv,fun x hx => below_mono (by omega) (hF x hx)⟩
      · rw [if_neg ok,if_neg (fun h => ok (ho.mpr h))]

theorem local_ext {A : Type*} [AddCommGroup A] {b c : ℕ → A} (p : Pos) (k : ℕ)
    (eq : ∀ j ≤ k, b j=c j) (F : List Vtx) : localValue p b k F=localValue p c k F := by
  induction k generalizing F with
  | zero => exact eq _ le_rfl
  | succ k ih =>
    induction F with
    | nil => exact eq _ le_rfl
    | cons v F tail =>
      change localValue p b (k+1) F - three _=localValue p c (k+1) F - three _
      rw [tail]
      congr 1
      apply congrArg three
      funext i
      split
      · exact ih (fun j h => eq _ (by omega)) _
      · rfl

theorem local_hom {A B : Type*} [AddCommGroup A] [AddCommGroup B] (φ : A →+ B)
    (p : Pos) (c : ℕ → A) (k : ℕ) (F : List Vtx) :
    φ (localValue p c k F)=localValue p (fun n => φ (c n)) k F := by
  induction k generalizing F with
  | zero => rfl
  | succ k ih =>
    induction F with
    | nil => rfl
    | cons v F tail =>
      change φ (localValue p c (k+1) F - three _)=localValue p (fun n => φ (c n)) (k+1) F - three _
      rw [map_sub,tail]
      congr 1
      simp only [three,map_add,apply_ite φ,map_zero,ih]

def unitAt (j n : ℕ) : ℤ := if n=j then 1 else 0

theorem local_linear (p : Pos) (c : ℕ → ℤ) (k : ℕ) (F : List Vtx) :
    localValue p c k F=∑ j : Fin (k+1), localValue p (unitAt j.val) k F*c j.val := by
  let vec (n : ℕ) (j : Fin (k+1)) := unitAt j.val n
  let dot : (Fin (k+1) → ℤ) →+ ℤ :=
    { toFun := fun u => ∑ j, u j*c j.val
      map_zero' := by simp
      map_add' := by intro a b; simp [add_mul,sum_add_distrib] }
  have hd (n : ℕ) (hn : n ≤ k) : dot (vec n)=c n := by
    let t : Fin (k+1) := ⟨n,by omega⟩
    change (∑ j : Fin (k+1), unitAt j.val n*c j.val)=_
    rw [sum_eq_single t]
    · simp [unitAt,t]
    · intro j _ h
      have ne : n≠j.val := fun eq => h (Fin.ext eq.symm)
      simp [unitAt,ne]
    · simp
  rw [local_ext p k (fun j h => (hd j h).symm) F,← local_hom dot]
  change (∑ j : Fin (k+1), (localValue p vec k F) j*c j.val)=_
  apply sum_congr rfl
  intro j _
  have e := local_hom (Pi.evalAddMonoidHom (fun _ : Fin (k+1) => ℤ) j) p vec k F
  exact congrArg (fun z => z*c j.val) e

theorem seed_below (i : Fin 3) : ∀ v∈seeds i, below 0 v := by
  fin_cases i <;> simp [seeds,below,dir]

def localWeight (k j : ℕ) (p : Pos) := three (fun i => localValue p (unitAt j) k (seeds i))

theorem weight_cap (k j : ℕ) {L : ℕ} (hk : k ≤ L) {p q : Pos} (e : cap L p=cap L q) :
    localWeight k j p=localWeight k j q := by
  apply congrArg three
  funext i
  exact local_cap _ e k 0 (by omega) _ (seed_below i)

def kernelSum (m k j : ℕ) := ∑ p∈bases m, localWeight k j p

theorem count_kernel (m k : ℕ) :
    ((k+1 : ℕ) : ℤ)*count (board m) (k+1)=
      ∑ j : Fin (k+1), kernelSum m k j.val*count (board m) j.val := by
  rw [lozenge_count]
  simp only [local_linear (c := count (board m)),← sum_three]
  simp_rw [sum_comm (s := (univ : Finset (Fin 3))) (t := (univ : Finset (Fin (k+1))))]
  rw [sum_comm]
  apply sum_congr rfl
  intro j _
  simp only [kernelSum,localWeight,← sum_three,sum_mul]

end Conjectures.Lozenge
