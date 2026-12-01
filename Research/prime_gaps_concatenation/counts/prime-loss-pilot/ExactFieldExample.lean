import CubicExample
import ExactFields
namespace FiroozCount.CubicExample
example : exactField (sample 4 11) 11 500=104 := by decide +kernel
theorem hit_or_fallback (t : ℕ) : exactField (sample 4 11) 11 t=phi t (11:ℕ).factorial :=
  exact_field_ok (fun n v h=>cubic_cache_ok (fun j hj=>WordCert5.oracle j (by omega)) Lmo5.index_actual 4 11 n v h) t
end FiroozCount.CubicExample
#print axioms FiroozCount.CubicExample.hit_or_fallback
