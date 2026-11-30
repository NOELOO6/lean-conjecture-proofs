# Erdős 778 on nine vertices

Bob wins the ordinary clique-building game on the complete graph on nine vertices. Alice and Bob alternate taking one edge, Alice goes first, and ties go to Bob. The certificate gives Bob a strategy that prevents Alice from ever completing a red four-clique. At the end, the Ramsey bound R(3,4) = 9 guarantees a blue triangle, so Bob's largest clique is at least as large as Alice's.

The published small-board computation covers three through eight vertices. Malekshahian and Spiro prove that the set of Bob-winning orders has asymptotic density at least three quarters. The unrestricted game remains open. [Cambie and Provoost, Proposition 9](https://arxiv.org/html/2505.03497v2) · [Malekshahian and Spiro, Theorem 1](https://arxiv.org/html/2410.18304v2) · [Registered problem](https://lefttosolve.com/p/erdos-778)

## Results from the coordinated pass

- A complete Lean kernel replay proves the nine-vertex instance of the registered ordinary game. [Proof and reproduction](KERNEL.md)
- On ten vertices a blue four-clique completed by Bob’s eighth move guarantees him a win. After the ninth move it still suffices whenever Alice lacks an immediate red five-clique. There is a legal ninth-move counterexample to the unconditional guarantee. [Certificates and sharpness example](Ten.md)
- For all sufficiently large $n$, the earliest favourable opening in which Bob could commit to fixed reply pairs has length $\Theta(n)$. This counts previously coloured edges and permits the opening to be favourable to Bob. [Proof of the general bounds](LinearOpening.md)

The [reduction notes](Reductions.md) give the later-turn test, a seven-vertex subgame, and the obstruction to one proposed extension from nine to eleven vertices.

## Replay the strategy

Each certificate entry records a position just before Alice moves. A branching position covers all legal Alice moves up to permutations of the nine vertices that preserve both colours. It gives a legal Bob response and the resulting position for each representative. At a leaf, the specified disjoint pairs of free edges hit every four-clique that is still available to Alice. Bob can take the partner of a newly claimed edge whenever it is free. A move outside the pairs, or one whose partner Bob already owns, permits an arbitrary free reply. Alice can never acquire both edges of any pair. Induction on the remaining moves verifies the root position.

From this directory, decompress the certificate to a temporary file and run either independent checker. The C++ checker aggregates coverage of all 126 four-vertex sets in two machine words. It constructs a group of colour-preserving vertex permutations from explicitly tested transpositions. The Python checker enumerates the cliques and tests pair containment separately.

```sh
gzip -dc strategy.txt.gz > /tmp/erdos778-k9-strategy.txt
sha256sum /tmp/erdos778-k9-strategy.txt
c++ -std=c++20 -O2 verify_k9.cpp -o /tmp/erdos778-verify
/tmp/erdos778-verify /tmp/erdos778-k9-strategy.txt
python3 check.py /tmp/erdos778-k9-strategy.txt
```

The uncompressed SHA-256 is `3ebe13e34213e656dba90c01b8fd5e3d0df4f59500191c286612722ab1ecef2a`. Both checkers passed. The certificate has 73,160 branching positions and 1,314,698 pairing leaves. It covers 1,732,460 legal Alice moves at the branching positions using 1,591,006 representative replies. Every path reaches a pairing leaf within eleven rounds.

The search and extractor can regenerate a certificate. Extractor choices among tied moves can depend on the C++ standard library. Either checker checks a newly generated file on its own merits.

```sh
c++ -std=c++20 -O3 extract.cpp -o /tmp/erdos778-extract
/tmp/erdos778-extract /tmp/erdos778-generated.txt 450
/tmp/erdos778-verify /tmp/erdos778-generated.txt
```

## Lean verification

`RamseyBridge.lean` proves the implication from Bob's four-clique blocking strategy to the nine-vertex case of the exact registered `AliceForces` definition. `Pairing.lean` proves the general paired-reply rule for any board size, the four-vertex terminal tests, and the two-move induction rule. Both use Lean 4.33.1, the registry's Mathlib environment and its unmodified `OMAStatements.S_erdos_778` module. Place this directory on the Lean search path, compile the bridge first, then compile the pairing lemmas. The complete finite strategy data are replayed by the two programs above.

The Lean proof of the Ramsey upper bound adapts the registry's existing proof. Credit for the original filing goes to TheWaler and for the subsequent accepted proof to joshuadc11. The game-specific solver, certificate, independent replay and game lemmas were produced in NOELOO6's coordinated Codex research chats. On the LeftToSolve desk, jgabel27 had previously documented small-board checks and the failure of a particular five-vertex mirroring strategy. [Original Ramsey filing](https://github.com/lefttosolve2/open-math-agents/pull/142) · [Later Ramsey filing](https://github.com/lefttosolve2/open-math-agents/pull/13396) · [Earlier game attempt](https://lefttosolve.com/api/desk/board?problem=erdos-778)

On ten vertices, Breaker can prevent a first-moving Maker from occupying a four-clique during the first eight Maker moves. The complete finite-horizon proof passes the Lean kernel. [Read the theorem and replay instructions](TimedK10/README.md).
