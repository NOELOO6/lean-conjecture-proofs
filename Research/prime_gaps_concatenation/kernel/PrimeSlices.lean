import LayerTotals
namespace FiroozCount

def primeSlice (atPrime : ℕ→ℕ) (lo : ℕ) : ℕ→List ℕ
  | 0 => []
  | k+1 => atPrime (lo+k)::primeSlice atPrime lo k

theorem primeSlice_append (atPrime : ℕ→ℕ) (lo a b : ℕ) :
    primeSlice atPrime lo (a+b)=primeSlice atPrime (lo+a) b++primeSlice atPrime lo a := by
  induction b with
  | zero => rfl
  | succ k ih =>
    rw [Nat.add_succ,primeSlice,primeSlice,ih,Nat.add_assoc,List.cons_append]

theorem primeSlice_desc {sel : ℕ→Bool} {atPrime : ℕ→ℕ} (p k : ℕ)
    (bits : ∀ i<k,sel (p+1+i)=decide (p+1+i).Prime)
    (index : ∀ n,p<n → n≤p+k → n.Prime → atPrime (n.primeCounting-1)=n) :
    desc sel (p+1) k=primeSlice atPrime p.primeCounting ((p+k).primeCounting-p.primeCounting) := by
  induction k with
  | zero => simp [desc,primeSlice]
  | succ k ih =>
    have step : (p+k+1).primeCounting=(p+k).primeCounting+if (p+k+1).Prime then 1 else 0 :=
      Nat.count_succ Nat.Prime _
    have mono : p.primeCounting≤(p+k).primeCounting:=Nat.count_monotone _ (by omega : p+1≤p+k+1)
    rw [desc,bits k (by omega),show p+1+k=p+k+1 by omega,ih (fun i l=>bits i (by omega)) (fun n l u=>index n l (by omega)),
      show p+(k+1)=p+k+1 by omega,step]
    by_cases h : (p+k+1).Prime
    · simp only [h,decide_true,if_true]
      rw [show (p+k).primeCounting+1-p.primeCounting=((p+k).primeCounting-p.primeCounting)+1 by omega,
        primeSlice,Nat.add_sub_of_le mono]
      have key:=index (p+k+1) (by omega) (by omega) h
      rw [step,if_pos h,Nat.add_sub_cancel] at key
      rw [key]
    · simp [h]

theorem slicePair (x : ℕ) {y p : ℕ} {sel : ℕ→Bool} {atPrime : ℕ→ℕ}
    (pos : 1≤p) (within : p≤y) (square : y<p*p)
    (bits : ∀ i<y-p,sel (p+1+i)=decide (p+1+i).Prime)
    (index : ∀ n,p<n → n≤y → n.Prime → atPrime (n.primeCounting-1)=n) :
    crossed x y p= -intSum (fun q=>(phi (x/(p*q)) (p-1).factorial:ℤ))
      (primeSlice atPrime p.primeCounting (y.primeCounting-p.primeCounting)) := by
  rw [crossed_pairs x pos within square bits,primeSlice_desc p (y-p) bits, Nat.add_sub_of_le within]
  intro n l u;exact index n l (by omega)

def fastRow (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit p : ℕ) (ps : List ℕ) (k u : ℕ) :=
  if u≤limit ∧ u<p*p then easyPhi pc k u else evalCached cache pc limit ps k u

theorem fastRow_spec {cache : ℕ→ℕ→Option ℕ} (valid : CacheSound cache) {pc : ℕ→ℕ} {limit p : ℕ}
    (oracle : ∀ n≤limit,pc n=n.primeCounting) (big : 8≤p) {ps : List ℕ} {k : ℕ}
    (ps_ok : ps=fastLevels (p-1)) (rank : k=(p-1).primeCounting) (u : ℕ) :
    fastRow cache pc limit p ps k u=phi u (p-1).factorial := by
  unfold fastRow;split
  · rename_i h;rw [rank]
    exact easyPhi_spec oracle h.1 (by simpa only [Nat.sub_add_cancel (by omega : 1≤p),pow_two] using h.2)
  · rw [ps_ok,fastLevels_spec,rank,←levels_length (by omega : 7≤p-1)]
    exact evalCached_spec cache valid pc limit oracle (by omega) u

end FiroozCount
#print axioms FiroozCount.fastRow_spec
