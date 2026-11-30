# Kernel replay of the nine-vertex ordinary game

[The final Lean theorem](Nine.lean) states the nine-vertex instance of the registered first question in Erdős 778, with the original definition of `OMA.S_erdos_778.AliceForces`. It composes 1,951 certified branching positions and 23,464 certified pairing leaves. The compact strategy reaches a pairing within ten complete rounds on every path. The Python generators produce Lean expressions and concrete data. Lean checks the legality and completeness of the replies, the vertex relabellings, every terminal pairing, and the final implication to the ordinary game. The two independent checkers for the earlier, larger certificate are also preserved.

## Rebuild

Use Lean 4.33.1 and the Mathlib environment of the pinned `formal-conjectures` checkout. Run `lake exe cache get` there if needed. Provide the registered statement as a separate read-only input. The script checks the SHA-256 of both the statement and the decompressed certificate. It creates all generated sources and build products in the empty directory passed to `--build`. One compiler worker is the default. [Mathlib project revision](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53) · [Registered Lean statement](https://github.com/lefttosolve2/open-math-agents/blob/bf3e5b4739e6da76663fa3ee2ff873b4a25f204f/statements/erdos-778.lean)

```sh
python3 verify_lean.py --project /path/to/formal-conjectures \
  --statement /path/to/open-math-agents/statements/erdos-778.lean \
  --build /tmp/erdos778-kernel --jobs 1
```

The `sorry` in the upstream *statement* introduces the unrestricted conjecture as a placeholder. The nine-vertex proof uses the upstream definitions and its axiom report excludes this placeholder. The final output of `#print axioms Erdos778.bob_wins_nine` is

```text
'Erdos778.bob_wins_nine' depends on axioms: [propext, Classical.choice, Quot.sound]
```

A quick computational replay using the same compact data is also available.

```sh
gzip -dc compact.txt.gz > /tmp/erdos778-compact.txt
python3 check_compact.py /tmp/erdos778-compact.txt
```

`NoFixed.lean` separately proves that after one blue edge any collection of seventeen two-edge pairs leaves at least three four-sets uncovered. `MirrorBulk.lean` proves the uniform clique-deletion lemma used in the upper bound on the earliest favourable fixed-pairing position. The full asymptotic argument is in [LinearOpening.md](LinearOpening.md).
