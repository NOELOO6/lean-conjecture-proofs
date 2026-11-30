"""Generate the Lean theorems for every pairing leaf in a compact K9 certificate."""
import argparse
from pathlib import Path


def pairing_code(red, blue, data):
    """Complete the supplied matching on free edges, fixing every coloured edge."""
    partners = list(range(36))
    used = red | blue
    for word in data:
        mask = int(word, 16)
        assert mask < 1 << 36 and mask.bit_count() == 2 and not mask & used
        i, j = (i for i in range(36) if mask >> i & 1)
        partners[i], partners[j] = j, i
        used |= mask
    free = [i for i in range(36) if not used >> i & 1]
    assert len(free) % 2 == 0
    for i, j in zip(free[::2], free[1::2]):
        partners[i], partners[j] = j, i
    return sum(j << (6 * i) for i, j in enumerate(partners))


def leaf_theorems(certificate):
    for line in certificate.read_text().splitlines():
        tag, red_word, blue_word, *data = line.split()
        if tag != 'P':
            continue
        r, b = int(red_word, 16), int(blue_word, 16)
        d = r.bit_count()
        m = pairing_code(r, b, data)
        yield (f'theorem leaf_{r}_{b} : ¬ ForcesFour (36 - 2*{d}) (decode {r}) (decode {b}) :=\n'
               f'  fastChecked {r} {b} {m} {d} (by decide +kernel)\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--certificate', type=Path, default=Path('compact.txt'))
    parser.add_argument('--out', type=Path, default=Path('.'))
    parser.add_argument('--size', type=int, default=256)
    args = parser.parse_args()
    if args.size < 1:
        parser.error('the shard size must be positive')
    args.out.mkdir(exist_ok=True, parents=True)
    leaves = list(leaf_theorems(args.certificate))
    if not leaves:
        parser.error('the certificate has no pairing leaves')
    prefix = ('import LeafSpeed\nnamespace Erdos778\n'
              'set_option maxHeartbeats 800000\nset_option maxRecDepth 10000\n')
    imports = []
    for pos in range(0, len(leaves), args.size):
        name = f'Leaf{pos // args.size:03}'
        imports.append('import ' + name)
        text = prefix + '\n'.join(leaves[pos:pos + args.size]) + 'end Erdos778\n'
        (args.out / (name + '.lean')).write_text(text)
    (args.out / 'LeafAll.lean').write_text('\n'.join(imports) + '\n')


if __name__ == '__main__':
    main()
