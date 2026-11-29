# Wild numbers

**Graph theory** · Finite cases · General conjecture open

## Problem

What is the wild number for minimum proper edge colorings of a complete graph of a given order?

## Resolution and proof

The wild number is 36 for orders 53 and 54, 40 for orders 59 and 60, and 41 for orders 61 and 62. At order 61 the attachment vertex can be prescribed. The full conjecture remains open. The proof for orders 61 and 62 uses Lean’s native reduction axiom `Lean.ofReduceBool` for 51 finite arithmetic intervals. The canonical repository records the verification method and scope for each order.

## Sources and Lean proof

- [Canonical repository](https://github.com/NOELOO6/wild-number)
- [Orders 53 and 54](https://github.com/NOELOO6/wild-number/blob/0a8bc070d2d116610aeae1ef60beafc009558b3f/cases/absorption/mean-cuts/Exact53.lean)
- [Orders 59 and 60](https://github.com/NOELOO6/wild-number/blob/47ecea82c8c593c1c98b9bffd9034fc103b29a49/cases/absorption/two-leaves/Exact59.lean)
- [Orders 61 and 62](https://github.com/NOELOO6/wild-number/blob/fa2ec9b3bf7a3ed44a3b7354635ec0641883b89d/cases/absorption/mean-cuts/Exact61.lean)
