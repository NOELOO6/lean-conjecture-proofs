# A finite exclusion for MathOverflow 332294

For each `n` from 32 through 39, the squares of side lengths `1, …, n` cannot be partitioned into two or more nonsingleton rectangular tilings. The previous public investigation covered `n ≤ 31`. The general existence question remains open. [Original question](https://mathoverflow.net/questions/332294) · [Earlier investigations](https://lefttosolve.com/api/desk/board?problem=mo-332294)

## Why the finite search covers every candidate

All coordinates in any tiling from the stated problem are integers. The squares are closed, lie inside the enclosing rectangle, have disjoint interiors and have total area equal to its area. A missing point would have a relatively open neighborhood disjoint from the finite union of squares and that neighborhood would have positive area. For any individual tile choose a horizontal line in its interior avoiding all horizontal tile edges. The intervals across the outer rectangle along that line have integer lengths, so every interval endpoint, including both horizontal coordinates of the chosen tile, is integral. Vertical lines give the same conclusion for the other coordinate and for both outer dimensions.

Take any component of size at most `floor(n/2)`. It contains a nontrivial tiled subrectangle with the least possible number of tiles. This subrectangle is simple, since a proper nontrivial tiled subrectangle would contradict minimality. The complete catalogues of simple perfect rectangular dissections therefore cover its shape and constituent squares after integer dilation. The minimum order of a perfect squared rectangle is 9, and the first simple perfect squared square has order 21. Through `n = 39` the component has at most 19 tiles, so the nonsquare catalogues suffice. [Simple perfect rectangular catalogues](https://www.squaring.net/sq/sr/spsr/spsr.html) · [Minimum orders and source references](https://oeis.org/A110148)

`prepare_catalogue.py` selects the primitive catalogue entries of order at most `floor(n/2)` and every dilation whose maximum tile side is at most `n`. `core_extensions.cpp` treats every small core as one rectangular piece and enumerates all sets of additional square sides from the prefix, up to the component cardinality bound. The area determines the candidate outer dimension pairs `w, h`, including both orientations. For a core of dimensions `a, b`, cuts through its interior require `w-a` and `h-b` to be sums of extra tile sides. If `h>b`, a horizontal cut that misses the core expresses `w` as such a sum, and if `w>a`, a vertical cut expresses `h` as such a sum. Each individual extra square must fit in a horizontal or a vertical margin of the core, so its side is at most `max(w-a,h-b)`.

For each remaining box the C++ checker sweeps upwards through the integer heights. At the bottom the total starting width is `w`. At every interior height the pieces starting there must have total width equal to that of the pieces ending there. The checker enumerates every unused group with the required width, including a separate choice for the rectangular core. Each square of side `s` contributes its width `s` again at height `y+s`. The core contributes width `a` at `y+b`. Only inventories that pass this necessary condition can belong to a real component.

In any partition, all components except a chosen largest one have at most `floor(n/2)` tiles. `check_slices.py` enumerates their pairwise-disjoint choices from the eligible inventories and tests every area factorization of the residual inventory. It suffices to take the shorter dimension as width, since all remaining pieces are squares. For every candidate box, it exhausts the upward and downward sweeps to the line `floor(h/2) + 1/2`. A matching pair must assign the same squares to cross that line, place each at the same height and use every other square on exactly one side. None of the tested boxes has a matching pair.

| `n` | Eligible inventories of size at most `floor(n/2)` | Residual boxes | Compatible pairs |
|---:|---:|---:|---:|
| 32 | 4 | 20 | 0 |
| 33 | 5 | 11 | 0 |
| 34 | 6 | 12 | 0 |
| 35 | 6 | 10 | 0 |
| 36 | 10 | 12 | 0 |
| 37 | 10 | 38 | 0 |
| 38 | 11 | 15 | 0 |
| 39 | 11 | 28 | 0 |

## Replay

Run from this directory with Python 3 and a C++20 compiler. The supplied two text tables allow the calculation to run offline. To audit the first table, download the order 9 through 19 tablecode ZIPs from the catalogue cited above into `catalogue/`, retaining their names `o9spsr.txt.zip`, …, `o19spsr.txt.zip`.

```sh
python prepare_catalogue.py catalogue 39 > /tmp/mo332294-cores.txt
diff -w simple-cores-39.txt /tmp/mo332294-cores.txt
c++ -std=c++20 -O3 core_extensions.cpp -o /tmp/mo332294-extensions
/tmp/mo332294-extensions 39 simple-cores-39.txt > /tmp/mo332294-small.txt
diff -w small-inventories-39.txt /tmp/mo332294-small.txt
python check_slices.py /tmp/mo332294-small.txt 32 33 34 35 36 37 38 39
```

The personal hosted replay checked 192,019,879 core-plus-extra pairs through `n = 39`. The order-19 ZIP contains 390,223 tablecodes and its SHA-256 is `67be0d5554c478508d77a7505f950d71a8c56788969b8e2c0e562a6dc1c1714c`. The earlier replay through `n = 37` independently checked 42,106,110 pairs. [Hosted run 46452121962](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46452121962)

 The horizontal-slice check also has a positive control. With width 33, height 32 and inventory `(1,4,7,8,9,10,14,15,18)` the two profile sets intersect, as required for the classical nine-square rectangle.
