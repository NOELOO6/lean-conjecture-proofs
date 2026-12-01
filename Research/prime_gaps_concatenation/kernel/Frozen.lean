import FastLevels
import DecadeTable
import Mathlib.Tactic.Eval
open Lean
namespace FiroozCount

deriving instance DecidableEq for RankTree
deriving instance ToExpr for RankTree

theorem frozenCount {w d tableY limit x y val ph two : ℕ} {tree : RankTree} {ps qs : List ℕ}
    (width : w≤524288) (tseven : 7≤tableY) (tfit : limit+1≤2^d*w) (tsafe : limit<(tableY+1)^2)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit)
    (tab : tree=readyTable w d tableY) (small : ps=fastLevels y)
    (large : qs=(fastList x.sqrt).filter (fun p => y<p))
    (pcheck : evalFast (lookup w d tree) limit ps (ps.length+4) x=ph)
    (qcheck : sumValues (fun p => lookup w d tree (x/p) - lookup w d tree (p-1)) qs=two)
    (result : ph + (ps.length+4) - 1 - two = val) : x.primeCounting=val := by
  have eq := tableMeissel_spec width tseven tfit tsafe seven within cut sev root upper
  rw [← fastCount_eq] at eq
  rw [←eq]
  unfold fastCount
  dsimp only
  rw [←tab,←small,←large,pcheck,qcheck,result]

end FiroozCount
