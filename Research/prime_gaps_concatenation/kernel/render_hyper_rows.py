"""Generate kernel-checked prime-hyperbola rows with a separate numerical checksum."""
from bisect import bisect_right
from math import isqrt
from pathlib import Path
from array import array
from render_frozen import prime_counts
from render_ranges import paired
from render_wheel import parameters


def generate(directory, exponent, alpha, tile_terms=256, module_terms=8192):
    x, y, _, _ = parameters(exponent, alpha)
    z = y // alpha
    cut = max(isqrt(x // y), isqrt(isqrt(x)), isqrt(y))
    flags = prime_counts(y)
    primes = [p for p, flag in enumerate(flags) if flag]
    ranks = array('I', [0])
    for t in range(1, y + 1):
        ranks.append(ranks[-1] + flags[t])
    prefix = f'Hyper{exponent}'
    namespace = f'FiroozCount.Lmo{exponent}'
    deps = [f'Lmo{exponent}Index', f'Lmo{exponent}Density', 'HyperbolaRow', 'LayerTotals']
    out = Path(directory)
    mods = []
    sections = []
    leaves = []
    body = []
    accum = 0

    def write(name, imports, lines):
        text = ['import ' + m for m in imports]
        text += ['set_option maxHeartbeats 0', 'set_option maxRecDepth 100000', 'namespace ' + namespace]
        text += lines + ['end ' + namespace]
        (out / (name + '.lean')).write_text('\n'.join(text) + '\n')

    def join_layers(a, b):
        lo, ln, lv, lh = a
        start, rn, rv, rh = b
        assert lo + ln == start
        name = f'hband{lo}_{ln+rn}'
        left = f'({lv}:ℤ)'
        right = f'({rv}:ℤ)'
        body.append(f'theorem {name} : layerSum {x} {y} {lo} {ln+rn}=({lv+rv}:ℤ) := '
                    f'layer_join {x} {y} {lo} {ln} {rn} {left} {right} {lh} {rh}')
        return lo, ln + rn, lv + rv, name

    def freeze():
        nonlocal accum
        if not leaves:
            return
        sections.append(paired(leaves, join_layers))
        name = prefix + 'Part' + str(len(mods))
        write(name, deps, body)
        mods.append(name)
        leaves.clear()
        body.clear()
        accum = 0

    prev = cut
    for a in range(bisect_right(primes, cut), bisect_right(primes, z)):
        p = primes[a]
        X = x // p
        s = isqrt(X)
        k = ranks[s] - a
        n = len(primes) - a
        first = ranks[X // p] - a
        assert p <= s <= y <= X and X // p <= y and X // p < p*p and y < p*p
        if accum + k > module_terms and leaves:
            freeze()
        segments = []
        for lo in range(a, a+k, tile_terms):
            ln = min(tile_terms, a+k-lo)
            v = sum(ranks[X // primes[i]] - a for i in range(lo, lo+ln))
            nm = f'hh{p}_{lo}_{ln}'
            expr = f'heightSum smallRank atPrime {X} {a} {lo} {ln}'
            body.append(f'theorem {nm} : {expr}={v} := by decide +kernel')
            segments.append((lo, ln, v, nm))

        def join_height(left, right):
            lo, ln, lv, lh = left
            start, rn, rv, rh = right
            assert lo + ln == start
            nm = f'hh{p}_{lo}_{ln+rn}'
            body.append(f'theorem {nm} : heightSum smallRank atPrime {X} {a} {lo} {ln+rn}={lv+rv} := '
                        f'height_join smallRank atPrime {X} {a} {lo} {ln} {rn} {lv} {rv} {lh} {rh}')
            return lo, ln+rn, lv+rv, nm

        _, _, total, total_eq = paired(segments, join_height)
        v = -(n-1+2*total-k*k-first)
        if exponent <= 6:
            brute = -sum(1+max(0,ranks[X//q]-a) for q in primes[a+1:])
            assert brute == v
        body.extend([f'theorem hx{p} : crossed {x} {y} {p}=({v}:ℤ) :=',
                     f'  numerical_hyperbola (pc:=smallRank) (atPrime:=atPrime) (X:={X}) (s:={s}) '
                     f'(a:={a}) (n:={n}) (k:={k}) (top:={len(primes)}) (first:={first})',
                     '    small_rank_ok index_actual (by decide +kernel) (by decide) (by decide) (by decide) '
                     '(by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide)',
                     f'    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) '
                     f'(by decide +kernel) {total_eq}',
                     f'theorem hl{p} : layerSum {x} {y} {prev+1} {p-prev}=({v}:ℤ) := '
                     f'single_layer (by decide +kernel) hx{p}'])
        leaves.append((prev+1, p-prev, v, f'hl{p}'))
        prev = p
        accum += max(k, 64)
    if prev < z:
        body.append(f'theorem hyperEmpty : layerSum {x} {y} {prev+1} {z-prev}=0 := none_layers (by decide +kernel)')
        leaves.append((prev+1, z-prev, 0, 'hyperEmpty'))
    freeze()
    lo, ln, v, proof = paired(sections, join_layers)
    assert (lo, ln) == (cut+1, z-cut)
    body.append(f'theorem hyper_exact : layerSum {x} {y} {lo} {ln}=({v}:ℤ) := {proof}')
    write(prefix+'Result', mods, body)
    with (out / (prefix+'Result.lean')).open('a') as f:
        f.write(f'#print axioms {namespace}.hyper_exact\n')
    (out / (prefix+'-parts.txt')).write_text('\n'.join(mods)+'\n')
    print(f'{prefix}: primes in ({cut},{z}], total {v}, {len(mods)} modules', flush=True)
    return mods + [prefix+'Result']


if __name__ == '__main__':
    import sys
    generate(Path.cwd(), int(sys.argv[1]), int(sys.argv[2]))
