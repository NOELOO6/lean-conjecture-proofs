import TriangleCounter
namespace FiroozCount

theorem pair_interval_join (sel : ℕ→Bool) (f : ℕ→ℕ) (lo a b right left : ℕ)
    (r : querySum sel f (lo+a) b=right) (l : querySum sel f lo a=left) :
    querySum sel f lo (a+b)=right+left :=
  (querySum_split sel f lo a b).trans (congrArg₂ Nat.add r l)
end FiroozCount
