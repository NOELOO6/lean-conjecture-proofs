module

public import Conjectures.BalanceCoverage

/-! # Nested choices for weighing a power of three

After j pieces the least possible prefix sum is 3^(j−1). Record the
excess u above this baseline p. At the next prefix the excess may be
any v from 0 to 3u+1. The endpoints determine the last piece uniquely.
The invariant 2u+1 ≤ p also ensures that each new piece exceeds the
sum of all earlier pieces.
-/

@[expose] public section
namespace Conjectures.Balance
open Finset

def Trail (r p u : ℕ) := {L : List ℕ // L.length=r+1 ∧
  Good (p+u) L ∧ p+u+L.sum=3^(r+1)*p}

def nextWeight (p u v : ℕ) := 3*p+v-(p+u)

theorem step_bounds {p u : ℕ} (hp : 2*u+1 ≤ p) (v : Fin (3*u+2)) :
    p+u+nextWeight p u v.val=3*p+v.val ∧ p+u < nextWeight p u v.val ∧
    nextWeight p u v.val ≤ 2*(p+u)+1 ∧ 2*v.val+1 ≤ 3*p := by
  unfold nextWeight
  have := v.isLt
  omega

def extend {r p u : ℕ} (hp : 2*u+1 ≤ p) (z : Σ v : Fin (3*u+2),Trail r (3*p) v.val) :
    Trail (r+1) p u :=
  ⟨nextWeight p u z.1.val::z.2.val,by
    obtain ⟨v,L,hn,hg,hs⟩ := z
    obtain ⟨he,_,hw,_⟩ := step_bounds hp v
    refine ⟨by simp [hn],⟨hw,by change Good (p+u+nextWeight p u v.val) L; rwa [he]⟩,?_⟩
    simp only [List.sum_cons,← Nat.add_assoc,he]
    rw [hs,pow_succ (3:ℕ) (r+1)]
    ring⟩

theorem next_lower {r p u w : ℕ} {L : List ℕ} (hl : L.length=r+1)
    (hg : Good (p+u+w) L) (hs : p+u+(w+L.sum)=3^(r+1+1)*p) :
    3*p ≤ p+u+w := by
  have g:=growth hg
  rw [hl] at g
  rw [← Nat.add_assoc,pow_succ] at hs
  rw [hs] at g
  by_contra! h
  have b:=Nat.mul_le_mul_left (3^(r+1)) (show 2*(p+u+w)+1 ≤ 2*(3*p) by omega)
  nlinarith

theorem extend_inj {r p u : ℕ} (hp : 2*u+1 ≤ p) : Function.Injective (@extend r p u hp) := by
  rintro ⟨v,L⟩ ⟨w,K⟩ h
  have hv := congrArg Subtype.val h
  change nextWeight p u v.val::L.val=nextWeight p u w.val::K.val at hv
  obtain ⟨he,hl⟩ := List.cons.inj hv
  have ev : v=w := Fin.ext (by have := (step_bounds hp v).1; have := (step_bounds hp w).1; omega)
  subst w
  exact congrArg (Sigma.mk v) (Subtype.ext hl)

theorem extend_surj {r p u : ℕ} (hp : 2*u+1 ≤ p) : Function.Surjective (@extend r p u hp) := by
  rintro ⟨L,hn,hg,hs⟩
  cases L with
  | nil => simp at hn
  | cons w L =>
    obtain ⟨hw,ht⟩ := hg
    have hl : L.length=r+1 := by simpa using hn
    have lo := next_lower hl ht hs
    let v : Fin (3*u+2) := ⟨p+u+w-3*p,by omega⟩
    have hv : 3*p+v.val=p+u+w := by dsimp [v]; omega
    have he : nextWeight p u v.val=w := by unfold nextWeight; omega
    let K : Trail r (3*p) v.val := ⟨L,hl,hv.symm ▸ ht,by
      rw [hv]
      simp only [List.sum_cons,← Nat.add_assoc] at hs
      rw [hs,pow_succ (3:ℕ) (r+1)]; ring⟩
    exact ⟨⟨v,K⟩,Subtype.ext (show nextWeight p u v.val::L=w::L by rw [he])⟩

def lastTrail (p u : ℕ) (hp : 2*u+1 ≤ p) : Trail 0 p u :=
  ⟨[nextWeight p u 0],rfl,⟨(step_bounds hp (0:Fin (3*u+2))).2.2.1,trivial⟩,by
    simp only [List.sum_cons,List.sum_nil,add_zero,pow_one]
    exact (step_bounds hp (0:Fin (3*u+2))).1⟩

theorem last_unique (p u : ℕ) (hp : 2*u+1 ≤ p) (L : Trail 0 p u) : L=lastTrail p u hp := by
  rcases L with ⟨L,hn,_,hs⟩
  obtain ⟨w,rfl⟩ := List.length_eq_one_iff.mp hn
  apply Subtype.ext
  change [w]=[nextWeight p u 0]
  simp only [List.sum_cons,List.sum_nil,add_zero,pow_one] at hs
  unfold nextWeight
  congr 1
  omega

def Chain : ℕ → ℕ → Type
  | 0,_ => Unit
  | r+1,u => Σ v : Fin (3*u+2),Chain r v.val

noncomputable def chainEquiv : ∀ (r p u : ℕ), 2*u+1 ≤ p → Trail r p u ≃ Chain r u
  | 0,p,u,hp =>
    { toFun := fun _ => ()
      invFun := fun _ => lastTrail p u hp
      left_inv := fun L => (last_unique p u hp L).symm
      right_inv := fun _ => rfl }
  | r+1,p,u,hp =>
    (Equiv.ofBijective (extend hp) ⟨extend_inj hp,extend_surj hp⟩).symm.trans
      (Equiv.sigmaCongrRight fun v => chainEquiv r (3*p) v.val (step_bounds hp v).2.2.2)

instance chainFinite (r u : ℕ) : Finite (Chain r u) := by
  induction r generalizing u with
  | zero => exact inferInstanceAs (Finite Unit)
  | succ r ih =>
    letI (v : Fin (3*u+2)) : Finite (Chain r v.val) := ih _
    exact inferInstanceAs (Finite (Σ v : Fin (3*u+2),Chain r v.val))

def nested : ℕ → ℕ → ℕ
  | 0,_ => 1
  | r+1,x => ∑ j∈Icc 1 (3*x-1),nested r j

theorem chain_card (r u : ℕ) : Nat.card (Chain r u)=nested r (u+1) := by
  induction r generalizing u with
  | zero => exact Nat.card_unique (α:=Unit)
  | succ r ih =>
    change Nat.card (Σ v : Fin (3*u+2),Chain r v.val)=_
    rw [Nat.card_sigma,nested]
    simp only [ih]
    rw [Fin.sum_univ_eq_sum_range (fun j => nested r (j+1))]
    have eq : Icc 1 (3*(u+1)-1)=Ico 1 (3*u+3) := by ext j; simp; omega
    rw [eq,sum_Ico_eq_sum_range,show 3*u+3-1=3*u+2 by omega]
    apply sum_congr rfl
    intro j _
    rw [Nat.add_comm 1 j]

def Super : ℕ → List ℕ → Prop
  | _,[] => True
  | s,w::L => s<w ∧ Super (s+w) L

theorem trail_super (r p u : ℕ) (hp : 2*u+1 ≤ p) (L : Trail r p u) : Super (p+u) L.val := by
  induction r generalizing p u with
  | zero =>
    rw [last_unique p u hp L]
    exact ⟨(step_bounds hp (0:Fin (3*u+2))).2.1,trivial⟩
  | succ r ih =>
    obtain ⟨⟨v,K⟩,rfl⟩ := extend_surj hp L
    obtain ⟨he,hw,_,hc⟩ := step_bounds hp v
    exact ⟨hw,by change Super (p+u+nextWeight p u v.val) K.val; rw [he]; exact ih _ _ hc K⟩

end Conjectures.Balance
