"""Integer interval certificate for the limit in OEIS A390457."""
import sys

def floor_prefix_power(numerator, denominator, exponent):
    bits = 128
    while True:
        scale = 1 << bits
        x = numerator * scale
        lo, hi = x // denominator, (x + denominator - 1) // denominator
        a = b = scale
        e = exponent
        while e:
            if e & 1:
                a = a * lo >> bits
                b = (b * hi + scale - 1) >> bits
            lo, hi = (lo * lo >> bits), ((hi * hi + scale - 1) >> bits)
            e >>= 1
        if a >> bits == b >> bits:
            return a >> bits
        bits *= 2

def certify(max_exponent):
    # k < 1.12 and log2(1.12)<1/6, as is also verified below.
    bits = max_exponent // 6 + 128
    scale = 1 << bits
    numerator, denominator = 1, 1
    n = 1
    prefix_terms = [None, 1]
    while denominator < scale:
        n += 1
        value = floor_prefix_power(numerator, denominator, n)
        prefix_terms.append(value)
        digits = len(str(value))
        numerator = numerator * 10**digits + value
        denominator *= 10**digits
    assert (numerator + 1)**6 < 2 * denominator**6
    lo = numerator * scale // denominator
    hi = ((numerator + 1) * scale + denominator - 1) // denominator
    a = b = scale
    small = scale
    for exponent in range(1, max_exponent + 1):
        a = a * lo >> bits
        b = (b * hi + scale - 1) >> bits
        floor_a = a >> bits
        assert floor_a == b >> bits and (a & (scale - 1)) > 0, exponent
        if exponent <= n:
            assert prefix_terms[exponent] == floor_a, exponent
        small = min(small, a - floor_a * scale, (floor_a + 1) * scale - b)
    print(f"powers={max_exponent} prefix_terms={n} bits={bits} min_distance>2^-{bits-small.bit_length()+1}")

if __name__ == "__main__":
    certify(int(sys.argv[1]) if len(sys.argv) == 2 else 10000)
