# How long can Bob wait before committing to fixed pairs?

Consider the ordinary edge-claiming game on the complete graph. Alice moves first and wins if her largest clique is strictly larger than Bob’s. A fixed pairing at a position means a partition of the remaining edges into pairs, with at most one spare edge. Whenever Alice first plays in a fresh pair, Bob has committed to taking its partner. Alice can play one selected edge from each pair in any order and leave the spare to the end. She can therefore prescribe every pair's final orientation. The pairing may depend on the entire opening.

**Proposition.** For all sufficiently large $n$, at any position in which Alice is to move and at most $\sqrt n/100000$ edges have already been coloured, every such fixed pairing permits an Alice win. In particular a strategy that wins the ordinary game by eventually switching to fixed replies must retain the freedom to choose replies beyond an opening of this length. Here the length counts coloured edges. The constant is chosen for elementary estimates.

## A random completion forces the images of large cliques

Let $\tau$ exchange the two edges of every live pair. Set $k=\lfloor\sqrt n/1000\rfloor$, $t=\binom{k}{2}$ and let $B_0$ be the set of previously blue edges, of size $b$. For sufficiently large $n$, the stated prefix bound gives $b\le k/50$. A set $Q$ of $k$ vertices is called rainbow here if all its edges belong to live pairs and it contains at most one edge of any pair. Alice can take all of $E(Q)$. Give the remaining pairs independent random orientations, and leave the spare to Alice. The forced blue edges are $F=\tau(E(Q))\cup B_0$, of size $t+b$.

Suppose the pairing wins for Bob. Every orientation gives a blue $K_k$. We claim that $F$ itself contains one. For each $k$-set $S$ write $d(S)=t-|F\cap E(S)|$ and choose $S_0$ minimizing $d(S)$, with minimum $d$. The probability that $S$ is entirely blue is at most $2^{-d(S)}$. It is zero if any required edge is red or two required edges are partners. In the remaining case its unforced required edges are in distinct pairs. For $j=|S\setminus S_0|$ one has

$$d(S)\ \ge\ \max\{d,\ t-\tbinom{k-j}{2}-b-d\}\ \ge\ \tfrac12\bigl(t-\tbinom{k-j}{2}-b\bigr).$$

Indeed, $F$ has only $b+d$ edges outside $E(S_0)$. For $1\le j\le k$, the last bound is at least $j k/8$ for sufficiently large $k$, since $t-\binom{k-j}{2}=j(2k-j-1)/2$ and $b\le k/50$. If $d\ge1$, the expected number of blue $K_k$s is at most

$$\frac12+\sum_{j=1}^k (kn\,2^{-k/8})^j <1$$

for all sufficiently large $n$. This contradicts the assumed win. In particular, if fewer than $k-1-b$ of the edges of $\tau(E(Q))$ touch the endpoints of $B_0$, a forced blue $K_k$ avoids all those vertices. Its $t$ edges must then be exactly $\tau(E(Q))$.

## Extending a triangle twice

Let $D$ be the union of the endpoints of $B_0$, and $h=n/1000$. Call a paired edge dirty if its mate touches $D$. There are at most $2bn$ dirty edges. Remove the endpoints of all precoloured edges, the endpoints of the possible spare, and every vertex incident with more than $h$ dirty paired edges. The remaining set $U$ has size $n-O(b+\sqrt n/100000+1)=n-O(\sqrt n)$. The last removal discards at most $4bn/h$ vertices. Every edge inside $U$ belongs to a live pair.

For $a,b\in U$, $a\ne b$, set $c(a,b)=|\{w\in U\setminus\{a,b\}:\tau(aw)=bw\}|$. Call $ab$ exceptional if $c(a,b)>h$. The count is symmetric because $\tau$ is an involution. Each vertex has at most $1000$ exceptional neighbors, since for fixed $a$ each $w$ contributes to at most one $c(a,b)$. Call a triangle good if all three sides are nonexceptional and no two of its edges are paired together.

Every good triangle $T$ extends to a rainbow $k$-set $Q$ for which $\tau(E(Q))$ is exactly the edge set of a $k$-clique. We may additionally avoid any specified set of at most $k$ vertices disjoint from $T$. To see this, remove the specified vertices and $V(T)$ from the sampling pool, and exclude each further vertex $w$ for which $T\cup\{w\}$ contains both members of some pair. At most $3h+3$ vertices are excluded in this last step. A conflicting pair either contains a particular edge of $T$, whose mate is fixed, or consists of $aw,bw$ for two vertices $a,b\in T$. The remaining pool has size at least $n/2$ for large $n$.

Take a uniform sample of $2k$ vertices from the pool. Together with $T$ it may contain conflicting pairs, each now using at least two sampled vertices. At most $3n$ pairs have support meeting $T$, while at most $n^2/4$ pairs have support disjoint from $T$ and these use at least three sampled vertices. Thus the expected number of conflicts is at most

$$3n(4k/n)^2+(n^2/4)(4k/n)^3<k/16.$$

The expected number of dirty edges in the enlarged set is at most $3+3h(4k/n)+2bn(4k/n)^2<k/16$ for sufficiently large $n$. The three terms account for internal edges of $T$, edges with one end in $T$, and edges with both ends in the sample. Markov's inequality and the union bound give a sample with fewer than $k/2$ conflicts and fewer than $k/2$ dirty edges. Delete one sampled vertex from the support of each conflict and trim to $k$ vertices including $T$. The resulting $Q$ is rainbow and has fewer than $k-1-b$ dirty edges. The preceding argument proves the extension claim.

Extend the same $T$ a second time, avoiding the first extension outside $T$. The two image cliques intersect in exactly the three edges $\tau(E(T))$, by injectivity of $\tau$. The intersection of two complete graphs with exactly three common edges is a triangle. Thus $\tau$ takes the edge set of every good triangle to the edge set of a triangle.

## Reconstructing the vertex map

For each $a\in U$, consider the images $\tau(ay)$ as $y$ runs over its nonexceptional neighbors. Any two of these images intersect. Indeed, for nonexceptional $ay$, there are at most $2\cdot1000+h+O(1)$ vertices $w\in U$ for which $ayw$ fails to be a good triangle. The sides $aw$ and $yw$ can be exceptional at only $2000$ vertices in total. Pairing $ay$ with another side costs at most two vertices, and $\tau(aw)=yw$ costs at most $h$. For two neighbors $y,z$ there are therefore more than four common choices of $w$ where both triangles are good. The distinct edges $\tau(aw)$ meet both $\tau(ay)$ and $\tau(az)$. Two disjoint edges have just four edges meeting them both, proving the assertion.

A family of at least four distinct pairwise-intersecting two-element sets has a common vertex. Write $\phi(a)$ for this common vertex. The map $\phi$ is injective on $U$. If two stars shared an image center, the union of their respective edge images would have size at least $2(|U|-1001)-1>n-1$, exceeding the degree of the center. For each nonexceptional $ab$ in $U$ it follows that $\tau(ab)=\phi(a)\phi(b)$.

An exceptional $ab$ would have more than $h-2000$ distinct witnesses $w$ for which $aw,bw$ are both nonexceptional and $\tau(aw)=bw$. Using two such witnesses forces $\phi(a)=b$, and using the inverse identities $\tau(bw)=aw$ forces $\phi(b)=a$. Consequently $\phi(w)=w$ for every such witness. But $U$ has at most one fixed vertex of $\phi$. For any two distinct fixed vertices $x,y$, an exceptional side would force $\phi(x)=y$, and a nonexceptional side would force $\tau(xy)=xy$, impossible for a paired edge. This rules out every exceptional side and proves that $\tau$ agrees with the induced vertex map on all edges inside $U$.

Finally set $C=\{x\in U:\phi(x)\in U\}$. By injectivity, $|C|\ge 2|U|-n$, which is greater than two. Applying $\tau$ twice to each $xy$ with $x,y\in C$ gives $\{\phi^2(x),\phi^2(y)\}=\{x,y\}$. Intersecting two such identities with a common $x$ gives $\phi^2(x)=x$. Thus $C$ is invariant and $\phi$ is an involution on it. A transposed pair fixes its internal edge. If there are no transposed pairs, two fixed vertices also fix their edge. Either contradicts the construction of $\tau$.

The argument concerns the specified class of strategies for the ordinary game. It leaves the general winner open. This is a mathematical proof from the coordinated research chats. The separate Lean development concerns the nine-vertex game.
