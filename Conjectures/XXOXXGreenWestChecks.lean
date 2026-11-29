module

public import Conjectures.XXOXXGreenNorthChecks

/-! # Local metric checks for the green base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_1_west_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .west i.val j.val)=true := by decide +kernel
theorem check_1_west_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .west i.val j.val)=true := by decide +kernel
theorem check_1_west_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .west i.val j.val)=true := by decide +kernel
theorem check_1_west_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .west i.val j.val)=true := by decide +kernel
theorem check_1_west_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .west i.val j.val)=true := by decide +kernel
theorem check_1_west_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .west i.val j.val)=true := by decide +kernel
theorem check_1_fall4_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_1_fall4_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_1_fall4_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_1_fall4_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_1_fall4_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_1_fall4_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .fall4 i.val j.val)=true := by decide +kernel
theorem check_1_fall3_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_1_fall3_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_1_fall3_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_1_fall3_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_1_fall3_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .fall3 i.val j.val)=true := by decide +kernel
theorem check_1_fall3_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .fall3 i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
