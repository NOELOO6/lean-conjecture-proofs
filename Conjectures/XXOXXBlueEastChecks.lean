module

public import Conjectures.XXOXXGreenSouthChecks

/-! # Local metric checks for the blue base tile

Each theorem checks one target kind and all 64 representative pairs of
indices in a lattice chart. The proof reduces inside the Lean kernel.
-/

@[expose] public section
namespace Conjectures.XXOXX

theorem check_2_east_0 : ∀ (i j : Fin 8), testMetric 2 0 (.face .east i.val j.val)=true := by decide +kernel
theorem check_2_east_1 : ∀ (i j : Fin 8), testMetric 2 1 (.face .east i.val j.val)=true := by decide +kernel
theorem check_2_east_2 : ∀ (i j : Fin 8), testMetric 2 2 (.face .east i.val j.val)=true := by decide +kernel
theorem check_2_east_3 : ∀ (i j : Fin 8), testMetric 2 3 (.face .east i.val j.val)=true := by decide +kernel
theorem check_2_east_4 : ∀ (i j : Fin 8), testMetric 2 4 (.face .east i.val j.val)=true := by decide +kernel
theorem check_2_east_5 : ∀ (i j : Fin 8), testMetric 2 5 (.face .east i.val j.val)=true := by decide +kernel
theorem check_2_rise2_0 : ∀ (i j : Fin 8), testMetric 2 0 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_2_rise2_1 : ∀ (i j : Fin 8), testMetric 2 1 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_2_rise2_2 : ∀ (i j : Fin 8), testMetric 2 2 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_2_rise2_3 : ∀ (i j : Fin 8), testMetric 2 3 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_2_rise2_4 : ∀ (i j : Fin 8), testMetric 2 4 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_2_rise2_5 : ∀ (i j : Fin 8), testMetric 2 5 (.face .rise2 i.val j.val)=true := by decide +kernel
theorem check_2_rise3_0 : ∀ (i j : Fin 8), testMetric 2 0 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_2_rise3_1 : ∀ (i j : Fin 8), testMetric 2 1 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_2_rise3_2 : ∀ (i j : Fin 8), testMetric 2 2 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_2_rise3_3 : ∀ (i j : Fin 8), testMetric 2 3 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_2_rise3_4 : ∀ (i j : Fin 8), testMetric 2 4 (.face .rise3 i.val j.val)=true := by decide +kernel
theorem check_2_rise3_5 : ∀ (i j : Fin 8), testMetric 2 5 (.face .rise3 i.val j.val)=true := by decide +kernel

end Conjectures.XXOXX
