module

public import Conjectures.RascoeDiagrams

/-! # A226729 · Compositions, a continued fraction, and sums of Dyck peak heights

Rascoe's continued fraction counts words of positive odd parts in two colors.
A level may rise by at most one and carries weight 1, 1, 3, 3, 5, 5, ...
Pairing levels gives a two-colored Motzkin excursion. Pairing the endpoints
of the up-runs and down-runs of an ordinary Dyck path gives the same excursion.
The common weight equals twice the sum of the peak heights minus the
semilength. Maximizing the peak sum over the number of peaks gives the
square-root cutoff in the original formula.

Source: https://oeis.org/A226729
-/
@[expose] public section
namespace Conjectures.Rascoe
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def cutoff (n : ℕ) : ℕ := ⌊((n:ℝ)-Real.sqrt (2*(n:ℝ)-1))/2⌋.toNat

theorem cutoff_iff (n i : ℕ) : i ≤ cutoff n ↔ 2*i ≤ n ∧ 2*n ≤ (n-2*i)^2+1 := by
  let q:ℝ:=Real.sqrt (2*(n:ℝ)-1)
  have qn : 0 ≤ q:=Real.sqrt_nonneg _
  have qle : q ≤ n:=Real.sqrt_le_iff.mpr ⟨by positivity,by nlinarith [sq_nonneg ((n:ℝ)-1)]⟩
  have non : 0 ≤ ((n:ℝ)-q)/2:=by linarith
  have flo : (cutoff n:ℤ)=⌊((n:ℝ)-q)/2⌋ := Int.toNat_of_nonneg (Int.floor_nonneg.mpr non)
  have char : i ≤ cutoff n ↔ (i:ℝ) ≤ ((n:ℝ)-q)/2 := by
    rw [← Int.ofNat_le,flo,Int.le_floor];norm_cast
  rw [char]
  constructor
  · intro hi
    have a : (2:ℝ)*i ≤ n:=by linarith
    have b : 2*i ≤ n:=by exact_mod_cast a
    have sq := (Real.sqrt_le_iff.mp (show q ≤ (n:ℝ)-2*i by linarith)).2
    refine ⟨b,?_⟩
    exact_mod_cast (show (2:ℝ)*n ≤ ((n-2*i:ℕ):ℝ)^2+1 by rw [Nat.cast_sub b];push_cast;linarith)
  · rintro ⟨a,b⟩
    have hp : (2:ℝ)*i ≤ n := by exact_mod_cast a
    have qs : q ≤ (n:ℝ)-2*i := by
      apply Real.sqrt_le_iff.mpr;refine ⟨by linarith,?_⟩
      have br : (2:ℝ)*n ≤ ((n-2*i:ℕ):ℝ)^2+1:=by exact_mod_cast b
      rw [Nat.cast_sub a] at br;push_cast at br;linarith
    linarith

theorem diagram_union (n : ℕ) : (slice oddPair 0 n).image diagram =
    (range (cutoff n+1)).biUnion (fun i => paths (n-2*i) (n-i)) := by
  ext w
  rw [mem_image,mem_biUnion]
  constructor
  · rintro ⟨f,hf,rfl⟩
    have co:=diagram_weight f
    rw [mem_slice.mp hf] at co
    let m:=semilength f
    let i:ℕ:=(peaks 0 (diagram f)-(m:ℤ)).toNat
    have ei : (i:ℤ)=peaks 0 (diagram f)-m:=Int.toNat_of_nonneg (sub_nonneg.mpr (diagram_lower f))
    have eqn : n=m+2*i := by
      exact_mod_cast (show (n:ℤ)=m+2*i by dsimp [m] at *;omega)
    have sub : n-2*i=m:=by omega
    have bound : 2*n ≤ m^2+1 := by
      exact_mod_cast (show 2*(n:ℤ) ≤ (m:ℤ)^2+1 by dsimp [m];nlinarith [diagram_upper f])
    refine ⟨i,mem_range.mpr (Nat.lt_succ_iff.mpr ((cutoff_iff n i).mpr ⟨by omega,sub ▸ bound⟩)),?_⟩
    rw [sub,mem_paths]
    obtain ⟨hs,he⟩:=diagram_dyck f
    exact ⟨diagram_length f,hs,he,by omega⟩
  · rintro ⟨i,hi,hw⟩
    obtain ⟨len,hs,he,hp⟩:=mem_paths.mp hw
    obtain ⟨f,rfl⟩:=diagram_surj w hs he
    have hle := ((cutoff_iff n i).mp (Nat.lt_succ_iff.mp (mem_range.mp hi))).1
    have m:=diagram_length f
    have co:=diagram_weight f
    exact ⟨f,mem_slice.mpr (by omega),rfl⟩

theorem rascoe_triangle (n : ℕ) :
    a n=∑ i∈range (cutoff n+1),(T (n-2*i) (n-i):ℚ) := by
  have hc := congrArg Finset.card (diagram_union n)
  rw [card_image_of_injective _ diagram_injective,card_biUnion] at hc
  · simp only [path_card] at hc
    rw [composition_count,wordSlice,card_image_of_injective _ (Forest.word_injective _)]
    exact_mod_cast hc
  · intro i hi j hj hne
    apply Finset.disjoint_left.mpr
    intro w wi wj
    have il:=((cutoff_iff n i).mp (Nat.lt_succ_iff.mp (mem_range.mp hi))).1
    have jl:=((cutoff_iff n j).mp (Nat.lt_succ_iff.mp (mem_range.mp hj))).1
    have a:=(mem_paths.mp wi).1;have b:=(mem_paths.mp wj).1
    apply hne;omega

/-- A level encodes its odd part and its color. Only the second color can
move up to a strictly larger part, which then has the first color. -/
theorem colored_rule (i j : ℕ) : j ≤ i + 1 ↔ oddPair j + 1 ≤ oddPair i + 1 ∨
    i % 2 = 1 ∧ j % 2 = 0 ∧ oddPair j + 1 = oddPair i + 1 + 2 := by unfold oddPair; omega

end
end Conjectures.Rascoe

#print axioms Conjectures.Rascoe.rascoe_triangle
#print axioms Conjectures.Rascoe.finite_count
