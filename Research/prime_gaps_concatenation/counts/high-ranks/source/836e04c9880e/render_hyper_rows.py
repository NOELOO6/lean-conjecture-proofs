"""Generate kernel-checked prime-hyperbola rows with a separate numerical checksum."""
from bisect import bisect_right
from math import isqrt
from pathlib import Path
from array import array
from render_frozen import prime_counts
from render_ranges import paired
from render_wheel import parameters


def generate(directory, exponent, alpha, tile_terms=256, module_terms=8192, *, clipped=False,
             interval=None, label=None, lookup=None, fast_dense=False, max_primes=None):
    x, y, _, _ = parameters(exponent, alpha)
    z = y // alpha
    cut = max(isqrt(x // y), isqrt(isqrt(x)), isqrt(y))
    if clipped:
        cut=max(isqrt(isqrt(x)),isqrt(y))
    if interval:
        low, high=interval
        assert cut<=low<high<=z
        cut,z=low,high
    max_query=max(y,x//((cut+1)**2)) if clipped else y
    flags = prime_counts(max_query)
    primes = [p for p, flag in enumerate(flags[:y+1]) if flag]
    ranks = array('I', [0])
    for t in range(1, max_query + 1):
        ranks.append(ranks[-1] + flags[t])
    prefix = label or f'Hyper{exponent}'
    namespace = f'FiroozCount.Lmo{exponent}'
    deps = [f'Lmo{exponent}Index', f'Lmo{exponent}Density', 'HyperbolaRow', 'LayerTotals']
    small='numericRank' if fast_dense else 'smallRank'
    proof_small='numeric_rank_ok' if fast_dense else 'small_rank_ok'
    if fast_dense:deps.append(f'Quick{exponent}Rank')
    out = Path(directory)
    if clipped:
        assert lookup is not None
        mod,pc,cap=lookup
        assert max_query<=cap
        deps += ['ClippedRow',mod]
        source=prefix+'Lookup'
        text=['import '+m for m in deps]+['set_option maxHeartbeats 0','namespace '+namespace,
            f'def {prefix}Rank := preferDense {small} {pc}.pc {y}',
            f'theorem {prefix}Rank_ok : ∀ t≤{cap},{prefix}Rank t=t.primeCounting := by',
            f'  apply preferDense_ok (cut:={y}) _ {pc}.oracle',
            f'  intro t h;apply {proof_small};omega',
            f'end {namespace}']
        (out/(source+'.lean')).write_text('\n'.join(text)+'\n')
        deps=[source]
    mods = []
    pages = []
    owner_pages = []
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
        name = f'{prefix}band{lo}_{ln+rn}'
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
        write(name, deps+owner_pages, body)
        owner_pages.clear()
        mods.append(name)
        leaves.clear()
        body.clear()
        accum = 0

    prev = cut
    for a in range(bisect_right(primes, cut), bisect_right(primes, z)):
        p = primes[a]
        X = x // p
        s = isqrt(X)
        short = X // p <= y
        assert short or clipped
        s=min(y,s)
        k = ranks[s] - a
        n = len(primes) - a
        first = ranks[X // p] - a
        assert p <= s <= y <= X and X // p <= max_query and X // p < p*p and y < p*p
        if leaves and (accum + k > module_terms or (max_primes and len(leaves)>=max_primes)):
            freeze()
        segments = []
        f='heightSum' if short else 'clippedSum'
        join='height_join' if short else 'clipped_join'
        rank=small if short else prefix+'Rank'
        args=f'{rank} atPrime {X} {a}'+('' if short else f' {n}')
        scope='h'+prefix if clipped else 'h' 
        page_lines=[]
        chunk_size=max(1,module_terms//tile_terms)
        for jj,lo in enumerate(range(a, a+k, tile_terms)):
            ln = min(tile_terms, a+k-lo)
            heights=(ranks[X // primes[i]] - a for i in range(lo, lo+ln))
            v=sum(heights) if short else sum(h+min(h,n) for h in heights)
            nm = f'{scope}h{p}_{lo}_{ln}'
            expr = f'{f} {args} {lo} {ln}'
            sink=page_lines if k>module_terms else body
            sink.append(f'theorem {nm} : {expr}={v} := by decide +kernel')
            if k>module_terms and ((jj+1)%chunk_size==0 or lo+ln==a+k):
                page=prefix+f'Prime{p}Page{jj//chunk_size}'
                write(page,deps,page_lines)
                pages.append(page)
                owner_pages.append(page)
                page_lines.clear()
            segments.append((lo, ln, v, nm))

        def join_height(left, right):
            lo, ln, lv, lh = left
            start, rn, rv, rh = right
            assert lo + ln == start
            nm = f'{scope}h{p}_{lo}_{ln+rn}'
            body.append(f'theorem {nm} : {f} {args} {lo} {ln+rn}={lv+rv} := '
                        f'{join} {args} {lo} {ln} {rn} {lv} {rv} {lh} {rh}')
            return lo, ln+rn, lv+rv, nm

        _, _, total, total_eq = paired(segments, join_height)
        v = -(n-1+(2*total if short else total)-k*k-first)
        if exponent <= 6:
            brute = -sum(1+max(0,ranks[X//q]-a) for q in primes[a+1:])
            assert brute == v
        row=scope+'x'+str(p)
        layer=scope+'l'+str(p)
        rank_proof=f'(fun t h=>{proof_small} t (by omega))' if short else prefix+'Rank_ok (by decide)'
        index='(fun t h hp=>index_actual t (by omega) hp)'
        endp=' (by decide)' if short else ''
        method='numerical_hyperbola' if short else 'numerical_clipped'
        true_root=isqrt(X)
        root_proof='(Nat.eq_sqrt.mpr ⟨by decide,by decide⟩)' if short else (
            f'((by decide : {s}=min {y} {true_root}).trans '
            f'(congrArg (min {y}) (Nat.eq_sqrt.mpr ⟨by decide,by decide⟩ : {true_root}=({X}:ℕ).sqrt)))')
        prime_proof=f'((fastPrime_spec {p}).mp (by decide +kernel))'
        body.extend([f'theorem {row} : crossed {x} {y} {p}=({v}:ℤ) :=',
                     f'  {method} (x:={x}) (y:={y}) (p:={p}) (v:={total}) (pc:={rank}) (atPrime:=atPrime) (X:={X}) (s:={s}) '
                     f'(a:={a}) (n:={n}) (k:={k}) (top:={len(primes)}) (first:={first})',
                     f'    {rank_proof} {index} {prime_proof} (by decide) (by decide) (by decide) '
                     f'(by decide) (by decide) (by decide) {root_proof} (by decide){endp}',
                     f'    (by decide +kernel) (by decide +kernel) (by decide) (by decide +kernel) '
                     f'(by decide +kernel) {total_eq}',
                     f'theorem {layer} : layerSum {x} {y} {prev+1} {p-prev}=({v}:ℤ) := '
                     f'single_layer (p:={p}) (lo:={prev+1}) (len:={p-prev}) (by decide +kernel) {row}'])
        leaves.append((prev+1, p-prev, v, layer))
        prev = p
        accum += max(k, 64)
    if prev < z:
        body.append(f'theorem {prefix}Empty : layerSum {x} {y} {prev+1} {z-prev}=0 := none_layers (by decide +kernel)')
        leaves.append((prev+1, z-prev, 0, prefix+'Empty'))
    freeze()
    lo, ln, v, proof = paired(sections, join_layers)
    assert (lo, ln) == (cut+1, z-cut)
    exact=prefix+'Exact' if label else 'hyper_exact'
    body.append(f'theorem {exact} : layerSum {x} {y} {lo} {ln}=({v}:ℤ) := {proof}')
    write(prefix+'Result', mods, body)
    with (out / (prefix+'Result.lean')).open('a') as f:
        f.write(f'#print axioms {namespace}.{exact}\n')
    (out / (prefix+'-parts.txt')).write_text('\n'.join(mods)+'\n')
    (out / (prefix+'-pages.txt')).write_text(''.join(m+'\n' for m in pages))
    print(f'{prefix}: primes in ({cut},{z}], total {v}, {len(mods)} modules', flush=True)
    return ([prefix+'Lookup'] if clipped else []) + pages + mods + [prefix+'Result']


if __name__ == '__main__':
    import sys
    generate(Path.cwd(), int(sys.argv[1]), int(sys.argv[2]))
