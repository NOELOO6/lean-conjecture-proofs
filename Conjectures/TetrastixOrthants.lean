module

public import Conjectures.TetrastixMetric
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Algebra.BigOperators.Intervals

/-! # Signed parity classes in the tetrastix lattice

Each integer admits a unique representation as one of 2t, 2t+1,
−(2t+1), −(2t+2), with t nonnegative. In a fixed triple of such
classes an ordinary Manhattan sphere becomes a stars-and-bars count.
-/

@[expose] public section
namespace Conjectures.Tetrastix
open Finset
noncomputable section

abbrev Triple := ℕ × ℕ × ℕ
abbrev Box := Fin 4 × Fin 4 × Fin 4

def total (u : Triple) := u.1+u.2.1+u.2.2

def coord : Fin 4 → ℕ → ℤ
  | 0,t => 2*(t : ℤ)
  | 1,t => 2*(t : ℤ)+1
  | 2,t => -(2*(t : ℤ)+1)
  | 3,t => -(2*(t : ℤ)+2)

def offset : Fin 4 → ℕ
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => 2

theorem coord_inj (i j : Fin 4) (t u : ℕ) (h : coord i t=coord j u) :
    i=j ∧ t=u := by
  fin_cases i <;> fin_cases j <;> simp [coord] at * <;> omega

theorem coord_surj (x : ℤ) : ∃ (i : Fin 4) (t : ℕ), coord i t=x := by
  by_cases h : 0 ≤ x
  · by_cases e : x%2=0
    · exact ⟨0,(x/2).toNat,by simp [coord]; omega⟩
    · exact ⟨1,(x/2).toNat,by simp [coord]; omega⟩
  · by_cases e : x%2=1
    · exact ⟨2,((-x)/2).toNat,by simp [coord]; omega⟩
    · exact ⟨3,((-x-2)/2).toNat,by simp [coord]; omega⟩

theorem coord_abs (i : Fin 4) (t : ℕ) : (coord i t).natAbs=2*t+offset i := by
  fin_cases i <;> simp [coord,offset] <;> omega

theorem coord_mod (i : Fin 4) (t : ℕ) : coord i t%2=(offset i : ℤ)%2 := by
  fin_cases i <;> simp [coord,offset]

def encode (B : Box) (u : Triple) : Point :=
  (coord B.1 u.1, coord B.2.1 u.2.1, coord B.2.2 u.2.2)

def boxes : (Box × Triple) ≃ Point := Equiv.ofBijective (fun x => encode x.1 x.2) <| by
  constructor
  · rintro ⟨⟨i,j,k⟩,a,b,c⟩ ⟨⟨l,m,n⟩,x,y,z⟩ h
    change (coord i a,coord j b,coord k c)=(coord l x,coord m y,coord n z) at h
    simp only [Prod.mk.injEq] at h
    obtain ⟨h₁,h₂,h₃⟩ := h
    obtain ⟨rfl,rfl⟩ := coord_inj _ _ _ _ h₁
    obtain ⟨rfl,rfl⟩ := coord_inj _ _ _ _ h₂
    obtain ⟨rfl,rfl⟩ := coord_inj _ _ _ _ h₃
    rfl
  · rintro ⟨a,b,c⟩
    obtain ⟨i,x,rfl⟩ := coord_surj a
    obtain ⟨j,y,rfl⟩ := coord_surj b
    obtain ⟨k,z,rfl⟩ := coord_surj c
    exact ⟨⟨(i,j,k),(x,y,z)⟩,rfl⟩

def valid (B : Box) : Prop := ¬((offset B.1+1)%2=offset B.2.1%2 ∧
    offset B.2.1%2=offset B.2.2%2)

def base (B : Box) := offset B.1+offset B.2.1+offset B.2.2

theorem encode_valid (B : Box) (u : Triple) : allowed (encode B u) ↔ valid B := by
  dsimp only [allowed,encode,valid]
  have h₁ := coord_mod B.1 u.1
  have h₂ := coord_mod B.2.1 u.2.1
  have h₃ := coord_mod B.2.2 u.2.2
  omega

theorem encode_norm (B : Box) (u : Triple) : norm (encode B u)=2*total u+base B := by
  simp only [norm,encode,coord_abs,total,base]
  omega

def Cell (n : ℕ) (B : Box) := {u : Triple // valid B ∧ 2*total u+base B=n}

instance cellFinite (n : ℕ) (B : Box) : Finite (Cell n B) := by
  let f (x : Cell n B) : Fin (n+1) × Fin (n+1) × Fin (n+1) :=
    let h := x.property.2
    (⟨x.val.1,by dsimp [total] at h; omega⟩,
     ⟨x.val.2.1,by dsimp [total] at h; omega⟩,
     ⟨x.val.2.2,by dsimp [total] at h; omega⟩)
  apply Finite.of_injective f
  intro a b h
  apply Subtype.ext
  exact Prod.ext (congrArg (fun p => (p.1 : ℕ)) h)
    (Prod.ext (congrArg (fun p => (p.2.1 : ℕ)) h) (congrArg (fun p => (p.2.2 : ℕ)) h))

def manhattan (n : ℕ) := {v : Vertex // norm v.val=n}

def shellEquiv (n : ℕ) : (Σ B : Box, Cell n B) ≃ manhattan n := by
  let f (p : Σ B : Box, Cell n B) : manhattan n :=
    ⟨⟨encode p.1 p.2.val,(encode_valid _ _).mpr p.2.property.1⟩,
      (encode_norm _ _).trans p.2.property.2⟩
  apply Equiv.ofBijective f
  constructor
  · rintro ⟨b,⟨x,hx⟩⟩ ⟨d,⟨y,hy⟩⟩ h
    have e : boxes (b,x)=boxes (d,y) := congrArg (fun v : manhattan n => v.val.val) h
    have ep := boxes.injective e
    obtain ⟨rfl,rfl⟩ : b=d ∧ x=y := by simpa only [Prod.mk.injEq] using ep
    rfl
  · rintro ⟨⟨v,hv⟩,hn⟩
    obtain ⟨⟨b,x⟩,h⟩ := boxes.surjective v
    change encode b x=v at h
    subst v
    exact ⟨⟨b,⟨x,(encode_valid _ _).mp hv,(encode_norm _ _).symm.trans hn⟩⟩,rfl⟩

instance (n : ℕ) : Finite (manhattan n) := Finite.of_equiv _ (shellEquiv n)

theorem manhattan_count (n : ℕ) : Nat.card (manhattan n)=∑ B : Box, Nat.card (Cell n B) := by
  rw [← Nat.card_congr (shellEquiv n),Nat.card_sigma]

end
end Conjectures.Tetrastix
