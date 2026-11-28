import Conjectures.SkewPartitionColumns
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.Multiset.Sort

/-! # Ferrers columns and ordinary integer partitions

The multiset of column heights describes each Young diagram exactly once.
Counting the columns reaching row i recovers its usual row length.
-/

namespace Conjectures.SkewPartition
open Finset

abbrev PositiveColumns := {m : Multiset ℕ // ∀ h∈m,0<h}

noncomputable def diagramColumns : YoungDiagram ≃ PositiveColumns :=
  YoungDiagram.transposeOrderIso.toEquiv.trans (YoungDiagram.equivListRowLens.trans
    { toFun := fun p => ⟨p.val,by simpa using p.property.2⟩
      invFun := fun m => ⟨m.val.sort (·≥·),(Multiset.pairwise_sort ..).sortedGE,
        fun x hx => m.property x ((Multiset.mem_sort ..).mp hx)⟩
      left_inv := by
        rintro ⟨l,hl,hpos⟩
        apply Subtype.ext
        exact (Multiset.coe_sort ..).trans (List.mergeSort_eq_self _ hl.pairwise)
      right_inv := fun _ => Subtype.ext (Multiset.sort_eq ..) })

theorem rowLen_diagram (μ : YoungDiagram) (i : ℕ) :
    (diagramColumns μ).val.countP (i<·)=μ.rowLen i := by
  change Multiset.countP (i<·) (μ.transpose.rowLens : Multiset ℕ)=μ.rowLen i
  change Multiset.countP (i<·) (Multiset.map μ.transpose.rowLen
    ((List.range (μ.transpose.colLen 0)) : Multiset ℕ))=μ.rowLen i
  simp only [Multiset.countP_map,YoungDiagram.colLen_transpose,YoungDiagram.rowLen_transpose,
    Multiset.coe_range,← Finset.range_val]
  change ((range (μ.rowLen 0)).filter (fun h => i<μ.colLen h)).card=μ.rowLen i
  rw [show (range (μ.rowLen 0)).filter (fun h => i<μ.colLen h)=range (μ.rowLen i) by
    ext h
    simp only [mem_filter,mem_range,← μ.mem_iff_lt_colLen,μ.mem_iff_lt_rowLen]
    exact and_iff_right_of_imp fun hh => hh.trans_le (μ.rowLen_anti 0 i (Nat.zero_le _)),card_range]

#print axioms rowLen_diagram
end Conjectures.SkewPartition
