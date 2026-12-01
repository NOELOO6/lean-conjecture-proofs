import PairSuffix
namespace FiroozCount

/-- Delay enumeration of the prime prefix until a nonterminal leaf needs it. -/
def lazyRow (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit p : ℕ)
    (levels : Unit→List ℕ) (k u : ℕ) :=
  if u≤limit ∧ u<p*p then easyPhi pc k u else evalCached cache pc limit (levels ()) k u

theorem lazyRow_spec {cache : ℕ→ℕ→Option ℕ} (valid : CacheSound cache) {pc : ℕ→ℕ} {limit p : ℕ}
    (oracle : ∀ n≤limit,pc n=n.primeCounting) (big : 8≤p) {levels : Unit→List ℕ} {k : ℕ}
    (good : levels ()=fastLevels (p-1)) (rank : k=(p-1).primeCounting) (u : ℕ) :
    lazyRow cache pc limit p levels k u=phi u (p-1).factorial :=
  fastRow_spec valid oracle big good rank u

end FiroozCount
#print axioms FiroozCount.lazyRow_spec
