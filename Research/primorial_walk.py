"""Enumerate OEIS A374445 using the prime-support graph from PrimorialWalk.lean."""

import argparse
from itertools import count
from pathlib import Path
from math import isqrt


def primes():
    result = []
    for candidate in count(2):
        limit = isqrt(candidate)
        if all(candidate % prime for prime in result if prime <= limit):
            result.append(candidate)
            yield candidate


class Representatives:
    """Increasing elements with this exact prime support, with cursor at the least unused."""

    def __init__(self, support):
        self.radical = 1
        self.primes = support
        for prime in support:
            self.radical *= prime
        self.smooth = [1]
        self.indices = [0] * len(support)
        self.next_products = list(support)

    @property
    def least(self):
        return self.radical * self.smooth[-1]

    def advance(self):
        smallest = min(self.next_products)
        self.smooth.append(smallest)
        for i, prime in enumerate(self.primes):
            if self.next_products[i] == smallest:
                self.indices[i] += 1
                self.next_products[i] = prime * self.smooth[self.indices[i]]


def walk():
    """Yield the infinite sequence. A support uses bit i for the i-th smallest prime."""
    prime_stream = primes()
    known_primes = [next(prime_stream)]
    active = 1
    streams = {active: Representatives((2,))}
    yield 1
    yield 2
    streams[active].advance()
    while True:
        size = active.bit_length()
        neighbor = ((1 << size) - 1) ^ active
        support = [known_primes[i] for i in range(size) if neighbor & (1 << i)]
        radical = 1
        for prime in support:
            radical *= prime
        best = None
        chosen = None
        for i in count(size):
            if neighbor:
                if neighbor not in streams:
                    streams[neighbor] = Representatives(tuple(support))
                candidate = streams[neighbor].least
                if best is None or candidate < best:
                    chosen, best = neighbor, candidate
            if i == len(known_primes):
                known_primes.append(next(prime_stream))
            prime = known_primes[i]
            radical *= prime
            if best is not None and radical >= best:
                break
            support.append(prime)
            neighbor |= 1 << i
        yield best
        streams[chosen].advance()
        active = chosen


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("terms", type=int)
    parser.add_argument("--reference", type=Path, help="An OEIS b-file to compare term by term.")
    args = parser.parse_args()
    if args.terms < 1:
        parser.error("terms must be positive")
    reference = {}
    if args.reference is not None:
        with args.reference.open() as source:
            for line in source:
                if line.strip() and not line.lstrip().startswith("#"):
                    index, value = map(int, line.split())
                    reference[index] = value
    largest = 1
    for index, value in enumerate(walk(), start=1):
        if index in reference and reference[index] != value:
            raise ValueError(f"reference mismatch at {index}: {value} versus {reference[index]}")
        largest = max(largest, value)
        if value > 1 and value & (value - 1) == 0:
            print(f"a({index}) = 2^{value.bit_length() - 1}", flush=True)
        if index == args.terms:
            break
    print(f"{args.terms} terms; largest value {largest}")
