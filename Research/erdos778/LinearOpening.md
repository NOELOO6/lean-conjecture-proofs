# A linear lower bound on commitment to a fixed pairing

**Theorem.** For all sufficiently large $n$, at every Alice-to-move position of the ordinary clique game on $K_n$ with at most $10^{-12}n$ previously coloured edges, Alice can win against any choice of fixed reply pairs, with at most one spare edge. The pairs can be chosen after observing the entire prefix. The theorem concerns the time at which Bob commits to this particular reply rule. It gives no lower bound on the number of exceptions a different strategy must use.

We strengthen the rainbow extension argument in the [proof for shorter openings](StaticPairings.md). We use its definitions of the mate map $\tau$, a rainbow clique, exceptional pairs and good triangles. We will show that every good triangle has two rainbow extensions with disjoint added vertices and with image edge sets that are exactly cliques. The vertex-map reconstruction in that proof then applies without change.

## A clique with blue edges already on the board

Set $k=\lfloor\sqrt n/1000\rfloor$, $t=\binom k2$, and write $B_0$ for the previously blue edges, $b=|B_0|$ and $D$ for their endpoints. In particular $b\le k^2/64$ for sufficiently large $n$. Suppose Alice takes a rainbow $k$-clique $Q$ and the remaining pairs receive independent uniform orientations. Let $M=\tau(E(Q))$, with $|M|=t$. Suppose further that $\deg_M(z)\le k/16$ for every $z\in D$. If every orientation gives a blue $K_k$, then $M$ is exactly the edge set of a $K_k$.

To prove this claim, let $d_M(S)=t-|M\cap E(S)|$ and choose $S_0$ minimizing it. With $j=|S\setminus S_0|$, let $A_j=t-\binom{k-j}{2}$. The comparison with $S_0$ from the shorter-opening proof, using $M$ alone, gives $d_M(S)\ge A_j/2$. Suppose $M$ contains no $K_k$. Among $k$-sets disjoint from $D$, the expected blue-clique count is at most

$$\frac12+\sum_{j=1}^k(kn)^j 2^{-A_j/2}=\frac12+o(1).$$

Here the generous term $1/2$ bounds the contribution from $S_0$ if it belongs to this class. For each of the other sets no initially blue edge is available.

Now take $x=|S\cap D|>0$. Let $H=t-|(M\cup B_0)\cap E(S)|$, so its all-blue probability is at most $2^{-H}$. For $1\le x\le k/2$, we have both $H\ge A_j/2-\binom{x}{2}$ and $H\ge x(k-x)-xk/16$. The second bound counts edges from $S\cap D$ to $S\setminus D$, none of which belong to $B_0$. Averaging gives

$$H\ge A_j/4+x(k-x)/2-\tbinom{x}{2}/2-xk/32\ge A_j/4+3xk/32.$$

Thus the expected contribution of these sets is at most $2^{-3k/32}\sum_{j=0}^k(kn)^j2^{-A_j/4}=o(1)$. For $x>k/2$ count only the edges internal to $S\cap D$. Then $H\ge\binom{x}{2}-b-xk/32\ge k^2/20$ for sufficiently large $k$, using the degree bound and counting each internal edge of $M$ twice. A crude bound of $n^k2^{-k^2/20}=o(1)$ handles this class. The total expectation is less than one, a contradiction. This proves the claim.

## Choosing extensions with small mate degrees

Fix $C=10^6$. For each $z\in D$ let $G_z$ be the graph on the input vertices whose edges are the live edges with a mate incident to $z$. Each $G_z$ has at most $n$ edges and total degree at most $2n$. Remove the endpoints of all previously coloured edges, the endpoints of the possible spare, and every vertex of degree greater than $n/C$ in any of the $G_z$. The remaining set $U$ has size at least $0.99n$ for sufficiently large $n$. Indeed, at most $2C|D|$ vertices are removed for excess degree, and $|D|\le 2\cdot10^{-12}n$.

Compute $c(a,b)$ within $U$ and use the same exceptional threshold $n/1000$ as in the shorter proof. Fix a good triangle $T$. After excluding its vertices, the at most $3n/1000+3$ forbidden one-vertex extensions, and optionally up to $k$ vertices used in an earlier extension, the candidate pool still has size at least $n/2$. Draw a uniform $2k$-sample from it. Its union with $T$ will be denoted $W$.

We show that simultaneously for all $z\in D$, $G_z[W]$ has at most $k/16$ edges with probability $1-o(1)$. For each $z$ call a vertex in $U$ a hub if its $G_z$-degree exceeds $n/(C\log n)$, using natural logarithms. There are at most $2C\log n$ hubs for this $z$. The chance of sampling eight hubs for any one $z$ is bounded, after summing over $z$, by

$$n\binom{\lceil2C\log n\rceil}{8}(4k/n)^8=o(1).$$

Thus, simultaneously, each $W$ contains at most ten hubs for any $z$, allowing for the three anchored vertices. For each pair $(v,z)$ with $v\in U$, its number of sampled $G_z$-neighbors is hypergeometric with mean at most $4k/C$. With probability $1-o(1)$ this number, including at most three additional anchored neighbors, is at most $10k/C$ for every such pair. The hypergeometric upper-tail bound is exponential in $k/C$, sufficient for the at most $n^2$ pairs. Edges incident to the at most ten hubs account for at most $100k/C$ edges of $G_z[W]$.

For nonhubs the same bound, with ambient degree $n/(C\log n)$, gives at most $10k/(C\log n)$ neighbors in $W$ with probability $1-o(1)$ simultaneously over all pairs. Here $k/(C\log n)\gg\log n$, so the union bound still applies. If the subgraph induced by these nonhubs had more than $k/32$ edges, a maximal matching would have size at least the edge count divided by twice the maximum degree. This gives at least $C\log n/640$ matched edges. At most three meet $T$. In particular, for large $n$ at least $\ell=\lceil\log n\rceil$ disjoint edges of $G_z$ would lie wholly inside the sample. The probability of this for any $z$ is at most

$$n\binom{n}{\ell}(4k/n)^{2\ell}\le n\left(\frac{16e k^2}{n\ell}\right)^{\ell}=o(1).$$

The hub and nonhub estimates give $100k/C+k/32<k/16$. As in the shorter proof the expected number of internal mate conflicts is at most $3n(4k/n)^2+(n^2/4)(4k/n)^3<k/16$. We may consequently choose a sample satisfying the simultaneous degree bound and having fewer than $k/2$ conflicts. Delete a sampled vertex from each conflict, then trim to a $k$-set $Q$ containing $T$. Each $\deg_M(z)$ is exactly the number of $G_z$-edges inside $Q$, so the desired bounds hold.

This produces both extensions of $T$, and the rigidity argument concludes the proof. In particular, the last contradiction requires only $|U|>0.9n$ and $n$ sufficiently large. The proof is a mathematical argument and has not been formalized in Lean.

## A favourable opening of linear length

Conversely, for every sufficiently large $n$ there exists a legal opening using $O(n)$ coloured edges after which Bob can win by fixed pairs. This measures the earliest *possible* commitment in a favourable position. The construction prescribes moves of both players during the opening.

Reserve two pairs of special vertices $A=\{a_1,a_2\}$ and $B=\{b_1,b_2\}$, and call the other $r=n-4$ vertices the bulk. Colour every $A$–bulk edge red, every $B$–bulk edge blue and both $a_1a_2$ and $b_1b_2$ blue. Pair the bulk vertices into $m=\lfloor r/2\rfloor$ transpositions of a vertex involution $\sigma$, leaving one fixed vertex if necessary. The only fixed bulk edges are the $m$ transpositions' internal edges. Colour these during the opening as follows.

* For $m$ even and at least two, colour $(m+2)/2$ internal edges red and the rest blue. Leave the four $A$–$B$ edges free in two pairs.
* For $m$ odd, also precolour one $A$–$B$ edge red. Colour $(m+1)/2$ internal edges red and the rest blue. Leave the other three $A$–$B$ edges in one pair and one spare.

The counts of precoloured red and blue edges agree, so the opening can be ordered as legal alternating moves, with Alice next. It colours at most $4r+m+3$ edges. Pair each remaining bulk edge $e$ with $\sigma(e)$. Bob takes the partner of Alice’s move whenever that partner is free. Otherwise he takes any free edge. This guarantees that every red edge in a paired bulk orbit has a blue mate, even if Alice plays the spare early.

A red bulk clique contains both vertices of at most one transposition. Two such transpositions would require all four cross edges to be red, including both members of a mirror pair. Delete one vertex of the doubled transposition if it exists. Every remaining edge in the clique is nonfixed and red, so its mirror is blue. Hence the largest red bulk clique exceeds the largest blue bulk clique by at most one. A red clique meeting the bulk gains at most one special vertex, since its special vertices must lie in $A$ and $a_1a_2$ is blue. Every blue bulk clique extends using both vertices of $B$. A red clique outside the bulk has size at most two and $b_1b_2$ already gives Bob a blue two-clique. Bob wins in every case.

Together the bounds show that the minimum number of previously coloured edges in any favourable Alice-to-move commitment position has order $\Theta(n)$. Whether Bob can force a sufficiently favourable opening against arbitrary Alice play remains open.
