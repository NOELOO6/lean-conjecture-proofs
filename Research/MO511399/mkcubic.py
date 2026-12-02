import sys,math
a,b,c,*xs=map(int,input().split())
k=len(xs)
assert 0<a<b<c and all(x>0 for x in xs) and len(set(xs))==k
if k==6:
 print('import OMAStatements.S_mo_511399')
 print('-- Credit: @NOELOO6 with Codex. Motivated by the five-point constructions of Petričević and Sadowski.')
 print('theorem OMA.solution : type_of% @OMA.S_mo_511399.main := by')
else:
 print('''import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases''')
 print(f'example : ∃ a : Fin 3 → ℕ, Function.Injective a ∧ (∀ i, 0 < a i) ∧\n  {k} ≤ {{x : ℕ | 0 < x ∧ IsSquare (∏ i, (a i * x + 1))}}.encard := by')
print(f'''  refine ⟨![{a},{b},{c}], ?_, ?_, ?_⟩
  · decide
  · decide
  · let t : Finset ℕ := {{{', '.join(map(str,xs))}}}
    have ht : t.card = {k} := by decide
    have he : (↑t : Set ℕ).encard = {k} := by simp [ht]
    rw [← he]
    apply Set.encard_le_encard
    intro x hx
    simp only [Finset.mem_coe, t, Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with {' | '.join(['rfl']*k)}''')
for x in xs:
 y=(a*x+1)*(b*x+1)*(c*x+1)
 w=math.isqrt(y)
 assert w*w==y
 print(f'    · exact ⟨by decide, {w}, by norm_num [Fin.prod_univ_succ]⟩')
