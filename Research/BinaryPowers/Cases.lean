module
public import Residues
public import Mathlib.Tactic
@[expose] public section
namespace BitPowers

set_option maxRecDepth 200000 in
theorem noPower2 (b : ℕ) : ¬ Shape 2 (b^2) := by
  apply excludes_power (by decide) [3]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower3 (b : ℕ) : ¬ Shape 3 (b^3) := by
  apply excludes_power (by decide) [7]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower7 (b : ℕ) : ¬ Shape 7 (b^7) := by
  apply excludes_power (by decide) [127]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower11 (b : ℕ) : ¬ Shape 11 (b^11) := by
  apply excludes_power (by decide) [23, 89]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower19 (b : ℕ) : ¬ Shape 19 (b^19) := by
  apply excludes_power (by decide) [524287]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower23 (b : ℕ) : ¬ Shape 23 (b^23) := by
  apply excludes_power (by decide) [47, 178481]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower29 (b : ℕ) : ¬ Shape 29 (b^29) := by
  apply excludes_power (by decide) [233, 1103, 2089]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower37 (b : ℕ) : ¬ Shape 37 (b^37) := by
  apply excludes_power (by decide) [223, 616318177]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower41 (b : ℕ) : ¬ Shape 41 (b^41) := by
  apply excludes_power (by decide) [13367, 164511353]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower43 (b : ℕ) : ¬ Shape 43 (b^43) := by
  apply excludes_power (by decide) [431, 9719]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower47 (b : ℕ) : ¬ Shape 47 (b^47) := by
  apply excludes_power (by decide) [2351]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower53 (b : ℕ) : ¬ Shape 53 (b^53) := by
  apply excludes_power (by decide) [6361]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower73 (b : ℕ) : ¬ Shape 73 (b^73) := by
  apply excludes_power (by decide) [439]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower113 (b : ℕ) : ¬ Shape 113 (b^113) := by
  apply excludes_power (by decide) [3391, 23279]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower151 (b : ℕ) : ¬ Shape 151 (b^151) := by
  apply excludes_power (by decide) [18121, 55871]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower163 (b : ℕ) : ¬ Shape 163 (b^163) := by
  apply excludes_power (by decide) [150287]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower173 (b : ℕ) : ¬ Shape 173 (b^173) := by
  apply excludes_power (by decide) [730753, 1505447]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower179 (b : ℕ) : ¬ Shape 179 (b^179) := by
  apply excludes_power (by decide) [359, 1433]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

set_option maxRecDepth 200000 in
theorem noPower181 (b : ℕ) : ¬ Shape 181 (b^181) := by
  apply excludes_power (by decide) [43441]
  · intro q hq
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hq
    subst q
    all_goals exact ⟨by norm_num, by decide +kernel, by decide +kernel⟩
  · decide +kernel

def certifiedExponents : List ℕ := [2, 3, 7, 11, 19, 23, 29, 37, 41, 43, 47, 53, 73, 113, 151, 163, 173, 179, 181]

theorem noPower_of_mem {k : ℕ} (h : k ∈ certifiedExponents) (b : ℕ) : ¬ Shape k (b^k) := by
  simp only [certifiedExponents, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact noPower2 b
  · exact noPower3 b
  · exact noPower7 b
  · exact noPower11 b
  · exact noPower19 b
  · exact noPower23 b
  · exact noPower29 b
  · exact noPower37 b
  · exact noPower41 b
  · exact noPower43 b
  · exact noPower47 b
  · exact noPower53 b
  · exact noPower73 b
  · exact noPower113 b
  · exact noPower151 b
  · exact noPower163 b
  · exact noPower173 b
  · exact noPower179 b
  · exact noPower181 b

end BitPowers
