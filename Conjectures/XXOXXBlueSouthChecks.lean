module

public import Conjectures.XXOXXBlueWestChecks

/-! # Local metric checks for the blue base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_2_fall2_0 : ∀ (i j : Fin 8), testMetric 2 0 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_2_fall2_1 : ∀ (i j : Fin 8), testMetric 2 1 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_2_fall2_2 : ∀ (i j : Fin 8), testMetric 2 2 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_2_fall2_3 : ∀ (i j : Fin 8), testMetric 2 3 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_2_fall2_4 : ∀ (i j : Fin 8), testMetric 2 4 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_2_fall2_5 : ∀ (i j : Fin 8), testMetric 2 5 (.face .fall2 i.val j.val)=true := by decide +kernel
theorem check_2_southWest_0 : ∀ (i j : Fin 8), testMetric 2 0 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_2_southWest_1 : ∀ (i j : Fin 8), testMetric 2 1 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_2_southWest_2 : ∀ (i j : Fin 8), testMetric 2 2 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_2_southWest_3 : ∀ (i j : Fin 8), testMetric 2 3 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_2_southWest_4 : ∀ (i j : Fin 8), testMetric 2 4 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_2_southWest_5 : ∀ (i j : Fin 8), testMetric 2 5 (.face .southWest i.val j.val)=true := by decide +kernel
theorem check_2_south_0 : ∀ (i j : Fin 8), testMetric 2 0 (.face .south i.val j.val)=true := by decide +kernel
theorem check_2_south_1 : ∀ (i j : Fin 8), testMetric 2 1 (.face .south i.val j.val)=true := by decide +kernel
theorem check_2_south_2 : ∀ (i j : Fin 8), testMetric 2 2 (.face .south i.val j.val)=true := by decide +kernel
theorem check_2_south_3 : ∀ (i j : Fin 8), testMetric 2 3 (.face .south i.val j.val)=true := by decide +kernel
theorem check_2_south_4 : ∀ (i j : Fin 8), testMetric 2 4 (.face .south i.val j.val)=true := by decide +kernel
theorem check_2_south_5 : ∀ (i j : Fin 8), testMetric 2 5 (.face .south i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
