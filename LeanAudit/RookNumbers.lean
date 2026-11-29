import Mathlib.Data.Nat.Basic
namespace Conjectures.KurkovRooks
def closedCount : ℕ → ℕ → ℕ
  | 0,h => if h=0 then 1 else 0
  | t+1,h => h*(closedCount t h+closedCount t (h-1))
def openCount : ℕ → ℕ → ℕ
  | 0,h => if h=0 then 1 else 0
  | t+1,h => openCount t (h+1)+h*openCount t h+closedCount t h+h*closedCount t (h-1)

end Conjectures.KurkovRooks
