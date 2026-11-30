# When a blue four-clique suffices on ten vertices

In the ordinary Erdős clique game on $K_{10}$, Bob can win from every position where he has completed a blue $K_4$ by his eighth move. After his ninth move, a blue $K_4$ still suffices whenever Alice cannot complete a red $K_5$ on her next move. There exists a legal ninth-move position with a blue $K_4$ from which Alice wins. These results concern specified positions. The winner from the empty ten-vertex board remains undetermined by this search.

## Why the test decides these positions

Bob needs only to prevent red $K_5$, as his blue $K_4$ already guarantees ties against a red clique of size at most four. By relabelling we may put the blue $K_4$ on vertices $0,1,2,3$. Only 66 of the 252 possible five-sets are still available to Alice. Each contains at most one vertex of that $K_4$.

For each candidate five-set $Q$, let $d(Q)$ be the number of unclaimed edges in it. The Erdős–Selfridge criterion gives a defensive strategy if $\sum_Q2^{-d(Q)}<1/2$ with the attacker to move. For completeness, on the attacker's first move the potential at most doubles and therefore stays below one. Thereafter at each defensive move choose an edge of maximum incident potential, summing over live sets that contain it. This destroys all these sets and removes their full weight. The next attacking move gains at most the weight just removed, since the incident potential on every remaining edge can only have decreased during the defence. The potential at the end of each attacking turn stays below one, whereas a completed target contributes one. A second type of witness gives disjoint pairs of free edges with a full pair in every live five-set. Taking partners whenever free prevents Alice from completing any such set.

## Eight red moves

There are $\binom{39}{8}=61{,}523{,}748$ possible red edge sets outside the six blue clique edges. The criterion applies directly to 55,209,699 of them. The remaining 6,314,049 positions are covered by 1,469 explicit pairings up to permutations preserving the blue clique. Fewer red edges can be padded to eight outside the six fixed blue edges. Removing the artificial red edges can only decrease the potential, and the same pairs still protect every target. Any additional actual blue edges help the defence.

## Nine red moves

Among $\binom{39}{9}=211{,}915{,}132$ labelled positions, 148,016,861 satisfy the potential criterion directly. Static witnesses cover 63,893,036 positions. Another 4,575 are covered by 14 representatives where, for every legal Alice move, the certificate specifies a Bob move followed by a pairing or a potential bound. The remaining 660 masks are precisely the sets of nine edges of a five-clique minus one edge. If that missing edge already belongs to Bob, we verify a defensive certificate for each of the 660 cases. If it is free, Alice can take it immediately. This classifies Bob's ability to prevent red $K_5$ after nine red moves. A red $K_5$ settles the ordinary score only when Bob also fails to reach five.

The calculation initially omits extra blue edges so that its certificates apply across all their placements. A pair with a pre-existing blue edge is already defended. At a branching witness the specified reply, if already blue, allows any other legal blue move. Every continuation proved for the weaker blue position still applies.

## A legal sharpness example

Immediately after Bob’s ninth move, give him the blue clique on $\{0,1,2,3\}$ and the three extra edges $48,58,68$. Alice owns all the edges of $\{0,4,5,6,7\}$ except $67$. Both players have claimed nine distinct edges. Bob's last move can be chosen to complete his first four-clique. Alice takes $67$. She now has a red $K_5$. Of the 26 still possible blue five-sets, there are respectively $3,9,9,3,2$ containing $1,2,3,4,6$ already-blue edges. Thus the blue potential is $(3\cdot2+9\cdot4+9\cdot8+3\cdot16+2\cdot64)/1024=290/1024<1/2$. Alice can prevent every blue $K_5$ and wins the ordinary game from this position.

## Replay

The C++ checker independently reconstructs the board and its symmetries, validates each supplied pairing, checks every response and all 660 blocked completions, and exhausts the labelled red positions using the combinatorial number system. It takes the directory containing the four witness files as its second argument. No search heuristic is used in verification.

```sh
c++ -std=c++20 -O3 verify_switches.cpp -o /tmp/verify-switches
/tmp/verify-switches 8 .
/tmp/verify-switches 9 .
```

A separate 24-minute minimax search of the unrestricted ten-vertex game visited 4,768,661,504 nodes and returned `unknown`. [Hosted search log](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46486946342)
