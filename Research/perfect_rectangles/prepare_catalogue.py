"""Extract all simple cores of order <= floor(n/2), including their dilates."""

import argparse
from pathlib import Path
from zipfile import ZipFile


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('catalogue_directory', type=Path)
    parser.add_argument('n', type=int)
    args = parser.parse_args()
    cores = set()
    for order in range(9, args.n // 2 + 1):
        with ZipFile(args.catalogue_directory / f'o{order}spsr.txt.zip') as archive:
            with archive.open(archive.namelist()[0]) as catalogue:
                for line in catalogue:
                    fields = line.partition(b'*')[0].split()
                    if not fields:
                        continue
                    k, width, height, *sides = map(int, fields)
                    if k != order or len(sides) != order:
                        raise ValueError(f'Malformed tablecode at order {order}: {fields!r}')
                    for scale in range(1, 1 + args.n // max(sides)):
                        cores.add((scale * width, scale * height, tuple(sorted(s * scale for s in sides))))
    for width, height, sides in sorted(cores):
        print(width, height, *sides)
