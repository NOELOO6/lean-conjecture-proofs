# Proof of `Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H2`

## Statement
Two distinct points $u, v \in U \subset S^2 \setminus \{(0, 0, 1)\}$ uniquely determine a signed unit normal and offset $n \in C$ satisfying $n_0 u_0 + n_1 u_1 + n_2 (1 - u_2) = 0$.

## Proof Summary
Dividing by $1 - u_2 > 0$ expresses incidence in stereographic coordinates as $n_0 s_x(u) + n_1 s_y(u) + n_2 = 0$. Since stereographic projection is injective on $U$, the difference vector $(s_x(u) - s_x(v), s_y(u) - s_y(v))$ is nonzero and orthogonal to both $(n_0, n_1)$ and $(m_0, m_1)$, yielding $n_0 m_1 - n_1 m_0 = 0$. By Lagrange's identity and the canonical half-plane sign condition on $(n_0, n_1)$ and $(m_0, m_1)$, we get $(n_0, n_1) = (m_0, m_1)$, and then $n_2 = m_2$ from the incidence equation at $u$.
