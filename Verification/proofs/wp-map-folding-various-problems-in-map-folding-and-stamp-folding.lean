import OMAStatements.S_wp_map_folding_various_problems_in_map_folding_and_stamp_folding

-- Credit: @NOELOO6
-- This verifies the entire finite range in the submitted statement.

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem OMA.solution : type_of% @OMA.S_wp_map_folding_various_problems_in_map_folding_and_stamp_folding.main := by
  decide +kernel
