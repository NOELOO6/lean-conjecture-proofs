import ClusteredSlices
namespace FiroozCount

/-- Propose the next prime index after a constant stretch of the quotient's prime rank. -/
def clusterHint (smallRank atPrime : ℕ→ℕ) (xp y i : ℕ) :=
  let q:=atPrime i
  if q*q≤xp then 1 else
    let u:=xp/q
    if y<u then 1 else
      let first:=atPrime (smallRank u-1)
      smallRank (min y (xp/first))-i

def clusterValue (smallRank atPrime field : ℕ→ℕ) (x y p lo len : ℕ) :=
  clusteredSum (fun i=>field (x/(p*atPrime i))) (clusterHint smallRank atPrime (x/p) y) len lo len

theorem computed_cluster {smallRank atPrime field : ℕ→ℕ} {x y p top : ℕ}
    (index : ∀ n≤y,n.Prime → atPrime (n.primeCounting-1)=n)
    (sound : ∀ u,field u=phi u (p-1).factorial) (pos : 0<p) (known : y.primeCounting=top)
    (lo len : ℕ) (fit : lo+len≤top) {v : ℤ}
    (check : (clusterValue smallRank atPrime field x y p lo len:ℤ)=v) :
    sliceValues atPrime (fun q=>(field (x/(p*q)):ℤ)) lo len=v :=
  (cluster_slice index sound pos _ len lo len (known ▸ fit)).trans check

end FiroozCount
#print axioms FiroozCount.computed_cluster
