# An unconditional lower bound for the record conjecture A246779

Farideh Firoozbakht conjectured that the nth record of A246776 is n + 17 for n > 22. We prove the lower bound a(n) ≥ n + 17 for every n > 22. We use the registered convention of starting the records at index 2. [OEIS A246779](https://oeis.org/A246779) · [Registered statement](https://github.com/lefttosolve2/open-math-agents/pull/65833)

Write pₙ for the nth prime, gₙ = pₙ₊₁ − pₙ, and bₙ = floor(pₙ^(1+1/n)) − pₙ₊₁. Infinitely many n satisfy ngₙ < 3pₙ. Indeed, if ngₙ ≥ 3pₙ for every n ≥ K ≥ 2, then pₙ₊₁ ≥ pₙ(1+3/n) ≥ pₙ(1+1/n)². Induction gives pₙ ≥ pₖ(n/K)². Summing reciprocals now contradicts Euler’s divergent series over the primes.

On those infinitely many indices, eˣ ≥ 1+x gives

    bₙ > (pₙ/n)(log pₙ − 3) − 1.

Since pₙ ≥ n, the right side is unbounded. In particular there are infinitely many distinct record values. The exact floor comparisons (p+v)ⁿ ≤ pⁿ⁺¹ < (p+v+1)ⁿ certify the prefix through index 171. The first 23 record values are

    0, 1, 4, 6, 9, 11, 13, 14, 15, 17, 20, 22, 24, 25, 27, 28, 30, 32, 33, 34, 37, 38, 40.

The 23rd record equals 40. Every subsequent record of this infinite integer sequence exceeds the preceding record by at least one, proving a(n) ≥ n + 17.

The remaining question is whether a later record can skip an integer. A sufficient local condition says that whenever bₖ > 40, some earlier index j ≥ 2 has bⱼ ≥ bₖ − 1. The companion reduction takes the earliest index above a proposed integer threshold and shows that this condition forces its value to be the threshold plus one. Thus the same reduction and the certified unboundedness proof isolate exactly the outstanding upper-bound problem.
