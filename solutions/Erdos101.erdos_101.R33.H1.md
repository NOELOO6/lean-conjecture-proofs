# Proof of `Erdos101.erdos_101.R33.H1`

## Target
Prove `OMA.R_Erdos101_erdos_101_R33.H1` (barycentric simplex extraction and canonical normalized Menelaus coordinates on vertex-avoiding four-point lines for Erdős Problem 101).

## Method
1. **Determinantal line equation (`mem_line_iff_det2_eq_zero`)**: For any distinct points $a \neq b \in \mathbb{R}^2$, membership $p \in \operatorname{line}[a, b]$ is equivalent to the vanishing of the 2D signed-area determinant
   $$\det_2(a, b, p) = (b_0 - a_0)(p_1 - a_1) - (b_1 - a_1)(p_0 - a_0).$$
2. **Reference simplex extraction (`exists_noncollinear_triangle`)**: From $|S| \ge 5$, choose a 5-element subset $T \subseteq S$. By `NonCollinearFor 5`, $T$ is not collinear. Choosing distinct $v_0, v_1 \in T$ and a third point $v_2 \in T \setminus \operatorname{line}[v_0, v_1]$ yields $\Delta = \det_2(v_0, v_1, v_2) \neq 0$.
3. **Barycentric coordinates**: Define $(w_0, w_1, w_2)$ explicitly by 2D Cramer's rule with denominator $\Delta$. The partition-of-unity identity $w_0 + w_1 + w_2 = 1$, coordinate reconstruction $w_0 v_0 + w_1 v_1 + w_2 v_2 = p$, and vertex evaluations follow algebraically.
4. **Canonical normalized Menelaus duality (`exists_menelaus_pair`)**: Every $L \in B_{\text{trans}}$ meets $S$ in 4 points, so $L = \operatorname{line}[a, b]$ for distinct $a, b \in S \cap L$. Expanding $\det_2(a, b, p)$ in barycentric coordinates and dividing by $\det_2(a, b, v_0) \neq 0$ produces nonzero $\beta(L) = \det_2(a, b, v_1)/\det_2(a, b, v_0)$ and $\gamma(L) = \det_2(a, b, v_2)/\det_2(a, b, v_0)$ with $p \in L \iff w_0(p) + \beta(L) w_1(p) + \gamma(L) w_2(p) = 0$.
