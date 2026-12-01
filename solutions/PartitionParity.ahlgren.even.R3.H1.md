# Proof of `PartitionParity.ahlgren.even.R3.H1`

We prove that for every $n \equiv 2 \pmod 9$, the $n$-th coefficient of
$$\mathrm{expand}_{16}(E(q)) \cdot P(q) \in \mathbb{F}_2[[q]]$$
vanishes, where $E(q) = \mathrm{pentagonalSeries}(\mathbb{F}_2) = \prod_{k \ge 1}(1 - q^k)$ and $P(q) = \sum_{i \ge 0} (p(i) \bmod 2) q^i$.

## Proof Outline
1. **Euler's identity:** In $\mathbb{F}_2[[q]]$ equipped with the coefficientwise topology, $P(q) \cdot E(q) = 1$.
2. **Frobenius dilation in characteristic 2:** Pairing off-diagonal terms $(a,b)$ and $(b,a)$ in the Cauchy product gives $\mathrm{expand}_2(f) = f^2$, hence $\mathrm{expand}_4(f) = f^4$ and $\mathrm{expand}_{16}(f) = f^{16}$. Thus
   $$\mathrm{expand}_{16}(E) \cdot P = E^{16} \cdot P = E^{15} = E^3 \cdot (E^3)^4 = E^3 \cdot \mathrm{expand}_4(E^3).$$
3. **Jacobi's identity for $E^3$:** From the $q$-binomial theorem differentiated at $t=1$, modulo $q^{n+1}$ we obtain $E^3 \equiv \sum_{i=0}^n (-1)^i (2i+1) q^{i(i+1)/2}$, so every nonzero coefficient of $E^3$ lies at a triangular index $T_i = i(i+1)/2$.
4. **Modulo-9 obstruction:** Every nonzero coefficient of $E^3 \cdot \mathrm{expand}_4(E^3)$ has index $n = T_i + 4 T_j$, so $2n = i(i+1) + 4j(j+1)$. Checking all residues modulo $9$ shows $i(i+1) + 4j(j+1) \not\equiv 4 \pmod 9$, so $n \not\equiv 2 \pmod 9$.
