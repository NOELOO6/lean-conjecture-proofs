import Conjectures.CubePathCharts

import Conjectures.CubePathCoverage

namespace Conjectures.CubePath


set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem canonical_origin : ∀ a b c d : Fin 8, a=0 ∨ canonicalPrefix a b c d=false := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix0 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 0 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix1 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 1 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix2 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 2 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix3 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 3 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix4 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 4 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix5 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 5 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix6 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 6 c d=true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkedPrefix7 : ∀ c d : Fin 8, prefixCheck charts chartCodes 0 7 c d=true := by decide +kernel

theorem checkedPrefixes : ∀ a b c d : Fin 8, prefixCheck charts chartCodes a b c d=true := by
  intro a b c d
  rcases canonical_origin a b c d with h|h
  · subst a
    fin_cases b
    · exact checkedPrefix0 c d
    · exact checkedPrefix1 c d
    · exact checkedPrefix2 c d
    · exact checkedPrefix3 c d
    · exact checkedPrefix4 c d
    · exact checkedPrefix5 c d
    · exact checkedPrefix6 c d
    · exact checkedPrefix7 c d
  · simp [prefixCheck,h]

end Conjectures.CubePath
