module

public import Conjectures.XXOXXRedNorthChecks

/-! # Local metric checks for the red base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_0_west_0 : ∀ (i j : Fin 8), testMetric 0 0 (.face .west i.val j.val)=true := by decide +kernel
theorem check_0_west_1 : ∀ (i j : Fin 8), testMetric 0 1 (.face .west i.val j.val)=true := by decide +kernel
theorem check_0_west_2 : ∀ (i j : Fin 8), testMetric 0 2 (.face .west i.val j.val)=true := by decide +kernel
theorem check_0_west_3 : ∀ (i j : Fin 8), testMetric 0 3 (.face .west i.val j.val)=true := by decide +kernel
theorem check_0_west_4 : ∀ (i j : Fin 8), testMetric 0 4 (.face .west i.val j.val)=true := by decide +kernel
theorem check_0_west_5 : ∀ (i j : Fin 8), testMetric 0 5 (.face .west i.val j.val)=true := by decide +kernel
theorem check_0_fall4_0 : ∀ (i j : Fin 8), testMetric 0 0 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_0_fall4_1 : ∀ (i j : Fin 8), testMetric 0 1 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_0_fall4_2 : ∀ (i j : Fin 8), testMetric 0 2 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_0_fall4_3 : ∀ (i j : Fin 8), testMetric 0 3 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_0_fall4_4 : ∀ (i j : Fin 8), testMetric 0 4 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_0_fall4_5 : ∀ (i j : Fin 8), testMetric 0 5 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_0_fall3_0 : ∀ (i j : Fin 8), testMetric 0 0 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_0_fall3_1 : ∀ (i j : Fin 8), testMetric 0 1 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_0_fall3_2 : ∀ (i j : Fin 8), testMetric 0 2 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_0_fall3_3 : ∀ (i j : Fin 8), testMetric 0 3 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_0_fall3_4 : ∀ (i j : Fin 8), testMetric 0 4 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_0_fall3_5 : ∀ (i j : Fin 8), testMetric 0 5 (.face .fall3 i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
