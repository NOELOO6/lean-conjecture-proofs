"""Build a zero-copy inductive WordTree prime-count table verified against ByteRank14P52480W64End."""
from pathlib import Path
import sys
from render_frozen import prime_counts
from render_ranges import paired


def build_tree(entries):
    """Build a balanced WordTree expression from sorted (index, expr) pairs."""
    assert entries
    if len(entries) == 1:
        return entries[0][1]
    k = len(entries) // 2
    cut = entries[k][0]
    lo = build_tree(entries[:k])
    hi = build_tree(entries[k:])
    return f'(WordTree.node {cut} {lo} {hi})'


def generate(out: Path, exponent: int = 14, pages: int = 52480, size: int = 64, group: int = 256):
    out.mkdir(exist_ok=True, parents=True)
    ref = f'ByteRank{exponent}P{pages}W{size}'
    pre = f'ByteTree{exponent}P{pages}W{size}'
    cap = pages * size * 30 - 2
    header = 'import WordTree\n'
    ns = f'namespace FiroozCount.{pre}\nopen Wheel30\n'
    scope = 'set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n' + ns
    close = f'end FiroozCount.{pre}\n'

    def save(name, deps, lines):
        (out / (pre + name + '.lean')).write_text(
            header + ''.join('import ' + d + '\n' for d in deps)
            + scope + '\n'.join(lines) + '\n' + close
        )
        return pre + name

    sieve = prime_counts(30 * size * pages)
    residues = [1, 7, 11, 13, 17, 19, 23, 29]
    packed_pages = []
    count = 0
    for p in range(pages):
        packed = 0
        for j in range(size):
            b = 30 * (p * size + j)
            bits = sum(int(sieve[b + r]) << k for k, r in enumerate(residues))
            packed |= (count * 256 + bits) << (40 * j)
            count += bits.bit_count()
        packed_pages.append(hex(packed))
    assert count + 3 == sum(sieve)

    data_mods = []
    group_entries = []
    eq_mods = []
    eq_ranges = []

    for lo in range(0, pages, group):
        hi = min(lo + group, pages)
        leaves = [(p, f'(WordTree.leaf {packed_pages[p]})') for p in range(lo, hi)]
        sym = f'sub{lo}'
        dm = save('Data' + str(lo), [], [f'def {sym} : WordTree := ' + build_tree(leaves)])
        data_mods.append(dm)
        group_entries.append((lo, sym))

    table = save('Table', data_mods, [
        'def tree : WordTree := ' + build_tree(group_entries),
        f'def pc := bytePrimeCount tree.get {size}',
    ])

    for lo in range(0, pages, group):
        hi = min(lo + group, pages)
        lines = []
        sub_ranges = []
        step = 32
        for a in range(lo, hi, step):
            b = min(a + step, hi)
            nm = f'c{a}'
            lines.append(
                f'private theorem {nm} : ∀ p, {a} ≤ p → p < {b} → tree.get p = {ref}.words p :='
            )
            lines.append(
                f'  fun p h1 h2 => of_decide_eq_true (batchCheck_ok (fun q => decide (tree.get q = {ref}.words q)) {a} {b - a} (by decide +kernel) p h1 (by omega))'
            )
            sub_ranges.append((a, b, nm))
        def join_sub(x, y):
            l, m, lh = x
            mm, r, rh = y
            assert m == mm
            h = f's{l}To{r}'
            lines.append(
                f'private theorem {h} : ∀ p, {l} ≤ p → p < {r} → tree.get p = {ref}.words p := page_join {lh} {rh}'
            )
            return l, r, h
        _, _, top = paired(sub_ranges, join_sub)
        lines.append(
            f'theorem eq{lo} : ∀ p, {lo} ≤ p → p < {hi} → tree.get p = {ref}.words p := {top}'
        )
        em = save('Eq' + str(lo), [table, ref + 'Table'], lines)
        eq_mods.append(em)
        eq_ranges.append((lo, hi, f'eq{lo}'))

    end_lines = []
    def join_eq(a, b):
        l, m, lh = a
        mm, r, rh = b
        assert m == mm
        h = f'eq{l}To{r}'
        end_lines.append(
            f'theorem {h} : ∀ p, {l} ≤ p → p < {r} → tree.get p = {ref}.words p := page_join {lh} {rh}'
        )
        return l, r, h

    _, _, root = paired(eq_ranges, join_eq)
    end_lines += [
        f'theorem good (n : ℕ) (hn : n ≤ {cap}) : pc n = n.primeCounting :=',
        f'  wordTree_oracle (tree := tree) (word := {ref}.words) (size := {size}) (pages := {pages}) (cap := {cap}) (fun p hp => {root} p (Nat.zero_le _) hp) {ref}.good (fun m hm => by omega) n hn',
    ]
    end = save('End', eq_mods + [ref + 'End'], end_lines)
    with (out / (end + '.lean')).open('a') as f:
        f.write(f'#print axioms FiroozCount.{pre}.good\n')

    (out / (pre + '-data.txt')).write_text('\n'.join(data_mods) + '\n')
    (out / (pre + '-eqs.txt')).write_text('\n'.join(eq_mods) + '\n')
    print(f'{pre} cap={cap} data={len(data_mods)} eqs={len(eq_mods)}', flush=True)
    return pre


if __name__ == '__main__':
    args = [int(x) for x in sys.argv[2:]]
    generate(Path(sys.argv[1]), *args)
