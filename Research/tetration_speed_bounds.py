"""Integer certificate for the remaining exponents in OEIS A381949."""
def val(p, x):
    count = 0
    while x % p == 0:
        x //= p
        count += 1
    return count

def witness(n):
    scale = 2 ** (n - val(2, n))
    return min(k for sign in (-1, 1) for c in range(1, 20, 2)
               if (k := c * scale + sign) > 1 and k % 5 == 0 and k % 25 != 0)

for n in range(3, 64):
    k = witness(n)
    t = n - val(5, n)
    roots, modulus = [1, 2, 3, 4], 5
    for _ in range(1, t):
        roots = [b for r in roots for j in range(5)
                 if pow(b := r + j * modulus, 4, 5 * modulus) == 1]
        modulus *= 5
    assert len(roots) == 4
    smaller = [r for r in roots if 1 < r < k]
    assert k < modulus and not smaller, (n, k, smaller)
print('All exponents from 3 through 63 passed.')
