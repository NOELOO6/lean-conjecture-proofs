import OMAStatements.S_wp_problems_associated_to_linnik_s_theorem

-- Credit: @NOELOO6
-- This verifies the entire finite range in the submitted statement.

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem OMA.solution : type_of% @OMA.S_wp_problems_associated_to_linnik_s_theorem.main := by
  decide +kernel
