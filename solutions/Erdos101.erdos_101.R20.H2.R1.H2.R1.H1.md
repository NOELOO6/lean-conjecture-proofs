# Proof of `Erdos101.erdos_101.R20.H2.R1.H2.R1.H1`

## Statement
Given `α > 0`, `n > 0`, a finite set `S` with `|S| ≤ n ^ 2`, and weights `w : S → ℕ` satisfying `w x ≤ n` and `α * n ^ 3 ≤ ∑ x ∈ S, w x`, at least `(α / 2) * n ^ 2` elements `x ∈ S` satisfy `(α / 2) * n ≤ w x`.

## Method
Partition `S` into `Shi = {x ∈ S | (α / 2) * n ≤ w x}` and `Slo = S \ Shi`. Using `w x ≤ n` on `Shi` and `w x < (α / 2) * n` on `Slo` together with `|Slo| ≤ |S| ≤ n ^ 2` gives `α * n ^ 3 ≤ |Shi| * n + (α / 2) * n ^ 3`; cancelling `n > 0` yields `(α / 2) * n ^ 2 ≤ |Shi|`.
