module
public import Grid
@[expose] public section

namespace DominoCharts
open OMA.S_mo_425311
open Finset

def det (u v : Lattice) : ℤ := u.1*v.2-u.2*v.1

def lin (u v : Lattice) (z : Lattice) : Lattice :=
  (z.1*u.1 + z.2*v.1, z.1*u.2+z.2*v.2)

theorem lin_injective {u v : Lattice} (h : det u v ≠ 0) :
    Function.Injective (lin u v) := by
  intro x y he
  have h1 := congrArg Prod.fst he
  have h2 := congrArg Prod.snd he
  dsimp [lin] at h1 h2
  have e1 : (x.1-y.1) * det u v = 0 := by
    unfold det
    linear_combination v.2*h1 - v.1*h2
  have e2 : (x.2-y.2) * det u v = 0 := by
    unfold det
    linear_combination u.1*h2 - u.2*h1
  exact Prod.ext (sub_eq_zero.mp ((mul_eq_zero.mp e1).resolve_right h))
    (sub_eq_zero.mp ((mul_eq_zero.mp e2).resolve_right h))

@[simp] theorem lin_add (u v x y : Lattice) : lin u v (x+y) = lin u v x + lin u v y := by
  apply Prod.ext <;> dsimp [lin] <;> ring

def point (u v : Lattice) (i j : ℕ) : Lattice := lin u v (i,j)

theorem point_injective {u v : Lattice} (h : det u v ≠ 0) :
    Function.Injective (fun z : ℕ × ℕ => point u v z.1 z.2) := by
  intro x y he
  have e := lin_injective h he
  apply Prod.ext
  · exact Int.ofNat_inj.mp (congrArg (fun z : Lattice => z.1) e)
  · exact Int.ofNat_inj.mp (congrArg (fun z : Lattice => z.2) e)

def TwoDirections {n : ℕ} (D : Fin n → Finset Lattice) : Prop :=
  ∃ u v : Lattice, det u v ≠ 0 ∧ ∀ i, ∃ (a b : Lattice) (d : ℕ),
    0 < d ∧ D i = {a,b} ∧ (b-a=lin u v (d,0) ∨ b-a=lin u v (0,d))

theorem common_two_directions {n : ℕ} {D : Fin n → Finset Lattice} (h : TwoDirections D) :
    ∃ B : Finset Lattice, B.Nonempty ∧ ∀ i, TilesByTranslation (D i) B := by
  classical
  obtain ⟨u,v,hdet,hD⟩ := h
  choose a b d hd hpair hdir using hD
  let L := ∏ i, d i
  have hL : 0 < L := Finset.prod_pos (fun i _ => hd i)
  refine ⟨grid (2*L) (point u v), grid_nonempty (by omega) _, ?_⟩
  intro i
  rw [hpair]
  have hdiv : d i ∣ L := Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
  rcases hdir i with h | h
  · apply tiles_grid_left (hd i) hdiv _ (point_injective hdet) (a i) (b i)
    intro k j
    rw [h]
    change lin u v _ = lin u v _ + _
    rw [←lin_add]
    congr 1
  · apply tiles_grid_right (hd i) hdiv _ (point_injective hdet) (a i) (b i)
    intro k j
    rw [h]
    change lin u v _ = lin u v _ + _
    rw [←lin_add]
    congr 1

end DominoCharts
