"""Build a fast Nat.blt-indexed 30-wheel byte prime-count table covering [0, 30*size*pages - 2]."""
from pathlib import Path
import sys
from render_frozen import prime_counts
from render_ranges import paired


def blt_choices(entries, argument, default):
    """Balanced binary dispatch using Nat.blt + match (no Decidable instance overhead)."""
    if not entries:
        return default
    if len(entries) == 1:
        return entries[0][1]
    k = len(entries) // 2
    t = entries[k][0]
    lo = blt_choices(entries[:k], argument, default)
    hi = blt_choices(entries[k:], argument, default)
    return f'(match Nat.blt {argument} {t} with | true => {lo} | false => {hi})'


def generate(out: Path, exponent: int, pages: int, size: int, group: int = 256):
    out.mkdir(exist_ok=True, parents=True)
    width = 1024 if exponent <= 6 else 262144
    assert size > 0 and width % (8 * size) == 0
    pre = f'ByteRank{exponent}P{pages}W{size}'
    old = f'WordCert{exponent}'
    imports = 'import WheelByteRanks\n'
    ns = 'namespace FiroozCount.' + pre + '\nopen Wheel30\n'
    scope = 'set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n' + ns
    close = 'end FiroozCount.' + pre + '\n'

    def save(name, deps, lines):
        (out / (pre + name + '.lean')).write_text(
            imports + ''.join('import ' + dep + '\n' for dep in deps)
            + scope + '\n'.join(lines) + '\n' + close
        )
        return pre + name

    sieve = prime_counts(30 * size * pages)
    residues = [1, 7, 11, 13, 17, 19, 23, 29]
    info = []
    starts = []
    count = 0
    for p in range(pages):
        packed = 0
        mask = 0
        starts.append(count)
        for j in range(size):
            b = 30 * (p * size + j)
            bits = sum(int(sieve[b + r]) << k for k, r in enumerate(residues))
            mask |= bits << (8 * j)
            packed |= (count * 256 + bits) << (40 * j)
            count += bits.bit_count()
        info.append((hex(packed), hex(mask)))
    assert count + 3 == sum(sieve)

    groups = []
    for lo in range(0, pages, group):
        entries = [(p, info[p][0]) for p in range(lo, min(lo + group, pages))]
        label = f'words{lo}'
        groups.append((lo, label))
        save('Data' + str(lo), [], [f'def {label} (p : ℕ) : ℕ := ' + blt_choices(entries, 'p', '0')])

    deps = [pre + 'Data' + str(lo) for lo, _ in groups]
    table = save('Table', deps, [
        'def words (p : ℕ) : ℕ := ' + blt_choices([(lo, s + ' p') for lo, s in groups], 'p', '0'),
        f'def pc := bytePrimeCount words {size}',
    ])

    def splice(lines, ids):
        def join(a, b):
            l, m, lh = a
            mm, r, rh = b
            assert m == mm
            h = f'interval{l}To{r}'
            lines.append(
                f'theorem {h} : ∀ p,{l}≤p → p<{r} → PageRanks words {size} p := page_join {lh} {rh}'
            )
            return l, r, h
        return paired(ids, join)

    proofs = []
    ranges = []
    for lo, _ in groups:
        lines = []
        local = []
        hi_g = min(lo + group, pages)
        for p in range(lo, hi_g):
            base = p * size
            start = starts[p]
            mask = info[p][1]
            wide = 8 * base // width
            off = 8 * base % width
            lines.extend([
                f'private theorem mask{p} : sliceMask {old}.wide{wide} {off} {8*size}={mask} := by decide +kernel',
                f'private theorem checked{p} : byteRecords {size} {mask} {start} (words {p})=true := by decide +kernel',
                f'private theorem edge{p} : {start}=Nat.count SlotsPrime {8*base} := by',
            ])
            if base:
                x = 30 * base - 1
                lines += [
                    f'  apply byte_edge (j:={base}) (by decide)',
                    f'  exact ({old}.oracle {x} (by decide)).symm.trans (by decide +kernel)',
                ]
            else:
                lines += ['  rfl']
            lines += [
                f'theorem page{p} : PageRanks words {size} {p} := by',
                f'  apply byte_page_rank (base:={8*base}) checked{p} _ edge{p}',
                '  intro i hi',
                f'  rw [←mask{p}]',
                f'  exact sliceMask_sound (offset:={off}) {old}.whole{wide} (by decide) i hi',
                f'private theorem single{p} : ∀ j,{p}≤j → j<{p+1} → PageRanks words {size} j := by',
                '  intro j lo hi',
                f'  have h : j={p} := by omega',
                f'  rw [h];exact page{p}',
            ]
            local.append((p, p + 1, f'single{p}'))
        rg = splice(lines, local)
        if rg[1] == rg[0] + 1:
            l, r, h = rg
            alias = f'group{l}'
            lines += [f'theorem {alias} : ∀ j,{l}≤j → j<{r} → PageRanks words {size} j := {h}']
            rg = (l, r, alias)
        ranges.append(rg)
        proofs.append(save('Proof' + str(lo), [table, f'Word{exponent}Table'], lines))

    lines = []
    _, _, root = splice(lines, ranges)
    cap = pages * size * 30 - 2
    lines += [
        f'theorem good (n : ℕ) (hn : n≤{cap}) : pc n=n.primeCounting :=',
        f'  byte_rank_oracle (by decide) {root} n (by omega)',
    ]
    end = save('End', proofs, lines)
    with (out / (end + '.lean')).open('a') as f:
        f.write(f'#print axioms FiroozCount.{pre}.good\n')

    (out / (pre + '-data.txt')).write_text('\n'.join(deps) + '\n')
    (out / (pre + '-proofs.txt')).write_text('\n'.join(proofs) + '\n')
    (out / (pre + '-order.txt')).write_text('\n'.join([*deps, table, *proofs, end]) + '\n')
    print(f'{pre} cap={cap} data={len(deps)} proofs={len(proofs)}', flush=True)
    return pre


if __name__ == '__main__':
    args = [int(x) for x in sys.argv[2:]]
    generate(Path(sys.argv[1]), *args)
