import Conjectures.SchroderFraction
import Conjectures.SchroderWords

namespace Conjectures.SchroderPeaks
open Finset PowerSeries
noncomputable section

/-- Independently choose one member of each finite palette, including empty palettes. -/
def Choices : List ℕ → Type
  | [] => PUnit
  | n::t => Fin n × Choices t

instance paletteFintype (a : List ℕ) : Fintype (Choices a) :=
  match a with
  | [] => inferInstanceAs (Fintype PUnit)
  | n::t => @instFintypeProd _ _ (Fin.fintype n) (paletteFintype t)

lemma palette_card (a : List ℕ) : Fintype.card (Choices a)=a.prod := by
  induction a with
  | nil => rfl
  | cons n t ih =>
    change Fintype.card (Fin n × Choices t)=_
    simp [ih]

def palettes (f g : ℕ → ℕ) (p : Path) : Multiset ℕ :=
  (p.levels 0).map f+(slots (p.peaks 0)-slots (p.valleys 0)).map g

abbrev Colored (f g : ℕ → ℕ) (n k : ℕ) :=
  Σ p : ↥((family n).filter (fun p => p.rises=k)), Choices (palettes f g p.val).toList

lemma mul_palette (a : Multiset ℕ) :
    ((a.toList.prod:ℕ):ℤ)=(a.map (fun n : ℕ => (n:ℤ))).prod := by
  rw [←Multiset.prod_coe,Multiset.coe_toList]
  induction a using Multiset.induction_on with
  | empty => simp
  | cons n a ih => simp [ih]

theorem colored_count (f g : ℕ → ℕ) (n k : ℕ) :
    (Fintype.card (Colored f g n k):ℤ) =
      pathCount (fun j => (f j:ℤ)) (fun j => (g j:ℤ)) n k := by
  rw [Fintype.card_sigma]
  push_cast
  rw [pathCount,←Finset.sum_coe_sort ((family n).filter (fun p => p.rises=k))
    (fun p => peakWeight (fun j => (f j:ℤ)) (fun j => (g j:ℤ)) p)]
  apply sum_congr rfl
  intro p _
  rw [palette_card,mul_palette]
  simp [palettes,peakWeight,Multiset.map_map,Function.comp_def]

theorem actual_count (f g : ℕ → ℕ) (n k d : ℕ) (hd : n≤d) :
    (coeff n (fraction (fun j => (f j:ℤ)) (fun j => (g j:ℤ)) d 0)).coeff k =
        (Fintype.card (Colored f g n k):ℤ) :=
  (solution _ _ _ _ _ hd).trans (colored_count ..).symm

end
end Conjectures.SchroderPeaks
