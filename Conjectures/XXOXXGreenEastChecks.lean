module

public import Conjectures.XXOXXRedSouthChecks

/-! # Local metric checks for the green base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_1_east_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .east i.val j.val)=true := by decide +kernel
theorem check_1_east_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .east i.val j.val)=true := by decide +kernel
theorem check_1_east_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .east i.val j.val)=true := by decide +kernel
theorem check_1_east_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .east i.val j.val)=true := by decide +kernel
theorem check_1_east_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .east i.val j.val)=true := by decide +kernel
theorem check_1_east_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .east i.val j.val)=true := by decide +kernel
theorem check_1_rise2_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_1_rise2_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_1_rise2_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_1_rise2_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_1_rise2_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_1_rise2_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_1_rise3_0 : ∀ (i j : Fin 8), testMetric 1 0 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_1_rise3_1 : ∀ (i j : Fin 8), testMetric 1 1 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_1_rise3_2 : ∀ (i j : Fin 8), testMetric 1 2 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_1_rise3_3 : ∀ (i j : Fin 8), testMetric 1 3 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_1_rise3_4 : ∀ (i j : Fin 8), testMetric 1 4 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_1_rise3_5 : ∀ (i j : Fin 8), testMetric 1 5 (.face .rise3 i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
