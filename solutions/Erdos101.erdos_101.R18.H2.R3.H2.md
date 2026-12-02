# Proof of `Erdos101.erdos_101.R18.H2.R3.H2`

## Statement
For every $t > 0$ and every finite set $S \subset \mathbb{R}^2$, the number of four-tuples $(a, b, c', d) \in S^4$ with $a \ne b$, $\overline{ab} \in \mathcal{L}_4(S)$ (together with the remaining path constraints) is at most
$$t |S|^4 + |\{b \in S : \deg_4(b) \ge t |S|\}| \cdot |S|^3.$$

## Proof Summary
Dropping the constraints on $c', d$ bounds the count by $(\sum_{b \in S} \deg_4(b)) \cdot |S|^2$. For every $b \in S$, $\deg_4(b) \le t |S| + \mathbf{1}_{\deg_4(b) \ge t |S|} |S|$; summing over $b \in S$ and multiplying by $|S|^2$ immediately yields the claimed bound.
