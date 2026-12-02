# Proof of `Erdos101.erdos_101.R10.H2.R3.H2.R2.H1.R2.H1`

## Statement
For any finite subset $U \subset S^2 \setminus \{(0, 0, 1)\}$, there exists $t \in \mathbb{R}$ such that the map $u \mapsto (u_0 + t u_1)/(1 - u_2)$ is injective on $U$.

## Proof Summary
Stereographic projection $u \mapsto (s_x(u), s_y(u)) = (u_0/(1 - u_2), u_1/(1 - u_2))$ is injective on $S^2 \setminus \{(0, 0, 1)\}$ since $s_x(u)^2 + s_y(u)^2 = 2/(1 - u_2) - 1$. Choosing $t \in \mathbb{R}$ outside the finite set $\{-(s_x(u) - s_x(v))/(s_y(u) - s_y(v)) : u, v \in U\}$ ensures injectivity of $u \mapsto s_x(u) + t s_y(u)$ on $U$.
