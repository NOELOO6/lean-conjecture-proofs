module

public import Conjectures.XXOXXGreenEastChecks

/-! # Local metric checks for the green base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_1_rise4_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .rise4 i.val j.val)=true := by decide +kernel
theorem check_1_rise4_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .rise4 i.val j.val)=true := by decide +kernel
theorem check_1_rise4_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .rise4 i.val j.val)=true := by decide +kernel
theorem check_1_rise4_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .rise4 i.val j.val)=true := by decide +kernel
theorem check_1_rise4_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .rise4 i.val j.val)=true := by decide +kernel
theorem check_1_rise4_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .rise4 i.val j.val)=true := by decide +kernel
theorem check_1_northEast_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .northEast i.val j.val)=true := by decide +kernel
theorem check_1_northEast_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .northEast i.val j.val)=true := by decide +kernel
theorem check_1_northEast_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .northEast i.val j.val)=true := by decide +kernel
theorem check_1_northEast_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .northEast i.val j.val)=true := by decide +kernel
theorem check_1_northEast_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .northEast i.val j.val)=true := by decide +kernel
theorem check_1_northEast_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .northEast i.val j.val)=true := by decide +kernel
theorem check_1_north_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .north i.val j.val)=true := by decide +kernel
theorem check_1_north_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .north i.val j.val)=true := by decide +kernel
theorem check_1_north_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .north i.val j.val)=true := by decide +kernel
theorem check_1_north_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .north i.val j.val)=true := by decide +kernel
theorem check_1_north_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .north i.val j.val)=true := by decide +kernel
theorem check_1_north_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .north i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
