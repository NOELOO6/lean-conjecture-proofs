#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using Poly = std::array<int64_t, 5>;
Poly mul(Poly a, Poly b) {
  Poly r{};
  for (int i = 0; i < 5; i++)
    for (int j = 0; i + j < 5; j++)
      r[i + j] += a[i] * b[j];
  return r;
}
struct Expansion {
  Poly l, h, Q, D, U, V, W;
  Expansion(Poly l0, Poly l1, Poly q)
      : l(l0), h(l1), Q(q), D(mul(mul(l, h), Q)), U(mul(h, Q)), V(mul(l, Q)),
        W(mul(mul(l, h), Poly{q[1] / 2, q[2]})) {
    for (int j = 0; j < 5; j++) {
      U[j] *= l[1];
      V[j] *= h[1];
      W[j] *= -1;
    }
  }
};
int main(int argc, char **argv) {
  if (argc != 3)
    return 2;
  const int B = std::atoi(argv[1]), p = std::atoi(argv[2]), total = 2 * B + 1;
  if (B < 1 || 3 * B + 1 >= p || p > 100000)
    return 2;
  for (int j = 2; j * j <= p; j++)
    if (p % j == 0)
      return 2;
  auto mod = [&](int64_t x) {
    int v = x % p;
    return v < 0 ? v + p : v;
  };
  std::vector<int> inv(p);
  inv[1] = 1;
  for (int i = 2; i < p; i++)
    inv[i] = int64_t(p - p / i) * inv[p % i] % p;
  std::vector<unsigned char> valid(size_t(total) * total * total, 1);
  auto index = [&](int a, int b, int c) {
    return (size_t(a + B) * total + (b + B)) * total + (c + B);
  };
  const int roots[3] = {0, -1, 4};
  std::vector<int> series(3 * B + 1);
  for (int site = 0; site < 4; site++) {
    const int i1 = site == 3 ? 1 : (site + 1) % 3,
              i2 = site == 3 ? 2 : (site + 2) % 3;
    const int z = site == 3 ? 0 : roots[site];
    Expansion E = site == 3 ? Expansion({1, 1}, {1, -4}, {1, 0, 4})
                            : Expansion({z - roots[i1], 1}, {z - roots[i2], 1},
                                        {z * z + 4, 2 * z, 1});
    if (!mod(E.D[0]))
      return 2;
    std::vector<int> div(3 * B + 1);
    for (int n = 1; n <= 3 * B; n++)
      div[n] = mod(int64_t(inv[n]) * inv[mod(E.D[0])]);
    for (int u = -B; u <= B; u++)
      for (int v = -B; v <= B; v++) {
        int target = site == 3 ? std::max(0, B + u + v) : B - 1;
        Poly N{};
        for (int j = 0; j < 4; j++)
          N[j] = u * E.U[j] + v * E.V[j] + E.W[j];
        series[0] = 1;
        for (int n = 1; n <= target; n++) {
          int64_t acc = 0;
          for (int j = 1; j <= 4 && j <= n; j++)
            acc += (N[j - 1] - (n - j) * E.D[j]) * series[n - j];
          series[n] = mod(int64_t(mod(acc)) * div[n]);
        }
        std::array<int, 3> abc{};
        abc[i1] = u;
        abc[i2] = v;
        for (int degree = 0; degree <= target; degree++) {
          int w = site == 3 ? degree - u - v : -degree - 1;
          if (w < -B || w > B || series[degree] == 0)
            continue;
          abc[site == 3 ? 0 : site] = w;
          valid[index(abc[0], abc[1], abc[2])] = 0;
        }
      }
  }
  for (int a = -B; a <= B; a++)
    for (int b = -B; b <= B; b++)
      for (int c = -B; c <= B; c++)
        if (valid[index(a, b, c)])
          std::cout << a << ' ' << b << ' ' << c << '\n';
}
