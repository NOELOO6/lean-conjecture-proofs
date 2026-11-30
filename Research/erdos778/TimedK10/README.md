# How quickly can a player force a four-clique on K₁₀?

In the unbiased Maker–Breaker game on the 45 edges of the complete graph on ten vertices, each player takes one previously unclaimed edge per turn. Maker moves first and aims to occupy all six edges of a four-clique. Breaker can prevent Maker from completing a four-clique during Maker’s first eleven moves. A much smaller certificate suffices for the first eight moves.

This is relevant to the ordinary Erdős clique game because a plan that requires Bob to build a blue four-clique by his eighth move against all opposition already fails when only the blocking objective is considered. A player moving first as defender has at least the defensive power of a player moving second. The other player’s attempts to build their own clique can change which defensive replies are worthwhile.

| Maker move deadline | Branch positions | Pairing leaves | Representative replies |
| ---: | ---: | ---: | ---: |
| 8 | 13 | 86 | 135 |
| 9 | 94 | 974 | 1,579 |
| 10 | 1,143 | 16,458 | 28,063 |
| 11 | 12,799 | 190,352 | 353,979 |

At a position after d complete rounds, let h denote the deadline. The checker enumerates all four-vertex sets. It considers every four-clique that contains no Breaker edge and requires at most h − d further Maker edges. A clique outside this family cannot become attainable before the deadline. Each later Maker move reduces the remaining number of moves by one and fills at most one missing edge of that clique.

At a branch the certificate supplies a legal reply to every Maker move, up to vertex permutations preserving the two edge sets. At a leaf the certificate supplies disjoint pairs of free edges. Every attainable four-clique contains a complete pair. When Maker first touches an untouched pair, Breaker takes its other edge. If Maker takes an unpaired edge, Breaker can take any free edge. A pair touched by Breaker now blocks every four-clique containing it.

The independent checker reads the strategy records, enumerates all 210 four-cliques and verifies every required continuation. To replay the smallest certificate, run `python3 check_timed.py timed8.txt 8`. Its SHA-256 is `b10bc70b6e2832f3eb0e6046702da2e083720ec6f9650415a5fd5348a79b54ec`. The eleven-move certificate has SHA-256 `5c7656d1dec25392a55cc013c52ede113b641bd23b89189a95efee1796c12d8c`.

This finite deadline result leaves open which player wins the ordinary terminal-score game on ten vertices.


## Lean verification of the eight-move bound

The theorem `Erdos778.Ten.maker_no_four_by_eight` says that on the empty ten-vertex board Maker cannot force a four-clique in sixteen alternating moves. The eighth Maker move precedes the final Breaker reply, and claimed edges persist. The proof uses the same alternating-move definition and the same notion of clique size as the nine-vertex theorem.

This directory includes every declaration used to verify this deadline. Supply the precise registry statement and cached Lean 4.33.1 formal-conjectures checkout used for the nine-vertex proof. Run the following from the extracted directory.

```sh
python3 verify_k10_timed.py --project /path/to/formal-conjectures \
  --statement /path/to/open-math-agents/statements/erdos-778.lean \
  --build /tmp/erdos778-k10-eight
```

The deadlines of nine, ten and eleven moves are checked by the separate strategy checker. To regenerate any of them, compile `timed_extract.cpp` with C++20 and optimization, run `./timed_extract certificate.txt 600 11` with the desired deadline as the last argument, then run `python3 check_timed.py certificate.txt 11`.
