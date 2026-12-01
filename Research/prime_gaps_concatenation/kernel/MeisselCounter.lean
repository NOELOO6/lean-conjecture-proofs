import Oracle
namespace FiroozCount
open Finset

theorem levels_nodup (a : ℕ) : (levels a).Nodup := by
  induction a with
  | zero => simp [levels]
  | succ a ih =>
    rw [levels]; split
    · simp [List.nodup_cons,mem_levels,ih]
    · exact ih

theorem primes_nodup (a : ℕ) : (listPrimes a).Nodup := by
  rw [listPrimes,List.nodup_append]
  refine ⟨levels_nodup _,by decide,?_⟩
  intro p h q hq eq
  have gt := (mem_levels _ _).mp h
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hq
  omega

def sumValues (f : ℕ → ℕ) : List ℕ → ℕ
  | [] => 0
  | p::ps => f p + sumValues f ps

theorem sumValues_spec (f : ℕ→ℕ) {ps : List ℕ} (h : ps.Nodup) :
    sumValues f ps = ∑ n ∈ ps.toFinset, f n := by
  induction ps with
  | nil => simp [sumValues]
  | cons p ps ih =>
    have H := List.nodup_cons.mp h
    simp [sumValues,ih H.2,H.1]

def outerList (x y : ℕ) := (listPrimes x.sqrt).filter (fun p => y<p)

theorem outerList_spec {x y : ℕ} (h : 7≤x.sqrt) : (outerList x y).toFinset = outer x y := by
  ext p
  simp only [outerList,List.mem_toFinset,List.mem_filter,decide_eq_true_eq,mem_listPrimes h,mem_outer,
    Nat.le_sqrt]
  tauto

def semiprimeSum (pc : ℕ→ℕ) (x y : ℕ) :=
  sumValues (fun p => pc (x/p) - pc (p-1)) (outerList x y)

theorem semiprimeSum_spec {x y limit : ℕ} (pc : ℕ→ℕ) (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (sev : 7≤x.sqrt) (root : x.sqrt≤limit) (upper : x/(y+1)≤limit) :
    semiprimeSum pc x y = ∑ p ∈ outer x y, ((x/p).primeCounting - (p-1).primeCounting) := by
  unfold semiprimeSum
  have nd : (outerList x y).Nodup := (primes_nodup x.sqrt).filter _
  rw [sumValues_spec _ nd,outerList_spec sev]
  apply Finset.sum_congr rfl
  intro p h
  have hp := mem_outer.mp h
  have lo : y+1≤p := hp.2.1
  have hi := Nat.le_sqrt.mpr hp.2.2
  rw [oracle _ ((Nat.div_le_div_left lo (by omega)).trans upper),oracle _ (by omega)]

def meisselWith (pc : ℕ→ℕ) (limit x y : ℕ) :=
  let ps := levels y
  let k := ps.length+4
  evalFast pc limit ps k x + k - 1 - semiprimeSum pc x y

theorem meisselWith_spec {x y limit : ℕ} (pc : ℕ→ℕ) (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit) : meisselWith pc limit x y=x.primeCounting := by
  unfold meisselWith
  dsimp only
  rw [evalFast_spec pc limit oracle seven,levels_length seven,semiprimeSum_spec pc oracle sev root upper]
  have eq := meissel (by omega : 1≤x) within cut
  omega

def tableMeissel (w d tableY limit x y : ℕ) :=
  let tree := primeTable w d tableY
  meisselWith (lookup w d tree) limit x y

theorem tableMeissel_spec {w d tableY limit x y : ℕ} (width : w≤524288)
    (tseven : 7≤tableY) (tfit : limit+1≤2^d*w) (tsafe : limit<(tableY+1)^2)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit) :
    tableMeissel w d tableY limit x y=x.primeCounting :=
  meisselWith_spec _ (fun t ht => lookup_spec width tseven (by omega) (by omega))
    seven within cut sev root upper

end FiroozCount
#print axioms FiroozCount.tableMeissel_spec
