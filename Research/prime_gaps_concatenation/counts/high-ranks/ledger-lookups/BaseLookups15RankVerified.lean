import BaseLookups15RankDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem ranks (i : ℕ) (h : i < 2897) : (rankEntry i).val = phi (rankEntry i).x (rankEntry i).p.factorial :=
  rank_leaf_ok WordCert14.oracle (allRank i h)
end FiroozCount.BaseLookups15
#print axioms FiroozCount.BaseLookups15.ranks
