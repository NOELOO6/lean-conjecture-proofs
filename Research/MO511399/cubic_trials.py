import subprocess as sp,sys
print("""import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum

/-!
# Five-point controls for MathOverflow 511399

Finite certificates by @NOELOO6 with Codex. The question asks for six points.
See the constructions of Petričević and Sadowski at
https://mathoverflow.net/questions/511399. No priority claim for these examples.
-/
namespace CubicTrials
def good (a : Fin 3 → ℕ) : Prop :=
  Function.Injective a ∧ (∀ i, 0 < a i) ∧
  5 ≤ {x : ℕ | 0 < x ∧ IsSquare (∏ i, (a i * x + 1))}.encard
""")
for row in sys.stdin:
    a,b,c,*xs=map(int,row.split())
    if len(xs)!=5:continue
    name=f'trial_{a}_{b}_{c}'
    s=sp.check_output(['python3','mkcubic.py'],text=True,input=row)
    print(f'theorem {name} : good ![{a},{b},{c}] := by\n  refine ⟨?_, ?_, ?_⟩')
    print('  · decide'+s.split('  · decide',1)[1])
    print('#print axioms '+name+'\n')
print('end CubicTrials')
