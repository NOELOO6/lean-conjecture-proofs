module

public import Conjectures.XXOXXGreenWestChecks

/-! # Local metric checks for the green base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_1_fall2_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_1_fall2_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_1_fall2_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_1_fall2_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_1_fall2_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_1_fall2_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_1_southWest_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_1_southWest_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_1_southWest_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_1_southWest_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_1_southWest_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_1_southWest_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_1_south_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .south i.val j.val)=true := by decide +kernel
theorem check_1_south_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .south i.val j.val)=true := by decide +kernel
theorem check_1_south_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .south i.val j.val)=true := by decide +kernel
theorem check_1_south_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .south i.val j.val)=true := by decide +kernel
theorem check_1_south_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .south i.val j.val)=true := by decide +kernel
theorem check_1_south_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .south i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
