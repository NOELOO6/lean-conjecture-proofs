# RamseyNumbers.ramsey_number_four_five.R1.H1.R1.H2.R1.H4.R1.H3.R2.H2.R1.H2

Proves that no lex-maximal `(R(4,5))`-free gluing of the 8-vertex graph `mask=59186376` and the 16-vertex graph `g16Mask` can have first column in the weight-4 bracelet pair `[204, 210]`.

Uses the verified `checkColumn` binary-tree linear-resolution checker from `R2.H1` with newly generated trimmed DRUP resolution certificates for columns `204` (1155 steps) and `210` (3109 steps), verified purely via `decide +kernel`.
