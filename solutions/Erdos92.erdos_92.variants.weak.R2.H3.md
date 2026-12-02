# Proof of `Erdos92.erdos_92.variants.weak.R2.H3`

## Statement
For a totally real number field $F$ and a totally complex quadratic extension $K / F$, any class-group homomorphism $T : \mathrm{Cl}(\mathcal{O}_K) 	o \mathrm{Cl}(\mathcal{O}_F)$ compatible with `Ideal.relNorm (𝓞 F)` satisfies $[ \mathrm{Cl}(\mathcal{O}_F) : \mathrm{im}(T) ] \le 2$.

## Proof Summary
Apache-2.0 port of the identical theorem `Erdos90.erdos_90.variants.sawin_explicit.R1.H3.R1.H2` (credit: `@skhakim`): constructs the real quadratic characters of $\mathrm{Cl}(\mathcal{O}_F) / \mathrm{im}(T)$, bounds $\zeta_K(s)^m \le \zeta_F(s)^2 \prod_{\chi 
e 1} L(s, \chi)^2$ via prime-by-prime Euler factors, bounds $|L(s, \chi)|$ uniformly on $(1, 2]$ via Weber ideal-class counting and Abel summation, and compares the Dedekind zeta residues as $s 	o 1^+$ to obtain $m \le 2$.
