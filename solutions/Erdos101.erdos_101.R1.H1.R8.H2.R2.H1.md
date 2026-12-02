# Proof of `Erdos101.erdos_101.R1.H1.R8.H2.R2.H1`

## Target
Prove `OMA.R_Erdos101_erdos_101_R1_H1_R8_H2_R2.H1` (localizing a quadratic family of marked four-point secants into four strictly `x`-separated vertical strips for Erdős Problem 101).

## Method
1. **Vertical multiplicity bound (`vertical_card_le_four`)**: Because no five points of $S$ are collinear, every vertical line contains at most four points of $S$.
2. **Ordered `x`-blocks**: Order the distinct `x`-coordinates $X = \{p_0 : p \in S\}$ via `X.orderEmbOfFin` ($r = |X| \le |S|$). Fix $M = \lceil 128 / \delta \rceil + 1$ and $q = \lfloor r / M \rfloor + 1$, partitioning $S$ into $M$ consecutive `x`-blocks `block b` ($b \in \operatorname{Fin} M$). Distinct blocks are strictly separated in `x`-coordinate, and each block has cardinality at most $4q$.
3. **Discarding same-block lines**: Any line in $A$ with two points of $S$ in the same block is uniquely determined by that pair, so at most $16 M q^2$ lines fail to have all four points in distinct blocks. For $|S| \ge M$, $M q \le 2 |S|$ and $64 / M \le \delta / 2$, leaving a subfamily $A_{\text{good}} \subseteq A$ with $|A_{\text{good}}| \ge (\delta / 2) |S|^2$.
4. **Non-vertical equations and pigeonhole**: Every $L \in A_{\text{good}}$ meets four strictly increasing blocks `bs : Fin 4 → Fin M`, hits $T$ at one of the four positions $j \in \operatorname{Fin} 4$, and has a unique slope-intercept equation $y = m x + c$. Pigeonholing $A_{\text{good}}$ over $(\text{bs}, j) \in (\operatorname{Fin} 4 \to \operatorname{Fin} M) \times \operatorname{Fin} 4$ yields a subfamily $A'$ of size at least $(\delta / (8 M^4)) |S|^2$, giving the four strips $B_i$ (intersected with $T$ at $i = j$) and the slope-intercept set $E$ of size $|E| = |A'|$.
