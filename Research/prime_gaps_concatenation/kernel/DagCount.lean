import DagPackets
import AssembleCount
namespace FiroozCount

def prevGate (previous : ℕ→ℕ) (bound p b : ℕ) :=
  decide (p≤bound ∧ previous p≠0 ∧ previous p=b)

theorem prevGate_sound {previous : ℕ→ℕ} {bound limit : ℕ} {pc : ℕ→ℕ}
    (oracle : ∀ n≤limit,pc n=n.primeCounting)
    (all : ∀ p≤bound,previous p≠0 → checkedGap pc limit p (previous p)=true) :
    GapSound (prevGate previous bound) := by
  intro p b h
  obtain ⟨le,nonzero,eq⟩:=of_decide_eq_true h
  rw [←eq];exact checkedGap_sound oracle _ _ (all p le nonzero)

theorem phi_dag_root {quick : ℕ→ℕ→Option ℕ} {adjacent : ℕ→ℕ→Bool} {rows : ℕ→PhiNode}
    {pc : ℕ→ℕ} {cap index x p y v limit : ℕ}
    (leaf : ∀ x a v,quick x a=some v → v=phi x a.factorial)
    (gaps : GapSound adjacent) (oracle : ∀ n≤limit,pc n=n.primeCounting)
    (all : ∀ i<cap,linkedNode quick adjacent rows i=true) (inbound : index<cap)
    (root : (rows index).x=x ∧ (rows index).p=p ∧ (rows index).val=v)
    (lower : p≤y) (within : y≤limit) (flat : pc p=pc y) : phi x y.factorial=v := by
  have eq:=phiDag_sound leaf gaps all index inbound
  rw [root.1,root.2.1,root.2.2] at eq
  rw [oracle p (lower.trans within),oracle y within] at flat
  exact (phi_flat lower flat x).symm.trans eq.symm

theorem count_with_phi {pc : ℕ→ℕ} {sel : ℕ→Bool} {limit x y val ph sums : ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit) (low : y≤x.sqrt)
    (qs : desc sel (y+1) (x.sqrt-y)=(fastList x.sqrt).filter (fun p=>y<p))
    (pcheck : phi x y.factorial=ph)
    (qcheck : querySum sel (fun p=>pc (x/p)) (y+1) (x.sqrt-y)=sums)
    (numeric : ph+pc y-1-(sums+triangleFast (pc y)-triangleFast (pc x.sqrt))=val) :
    x.primeCounting=val := by
  have eq:=meisselWith_spec Nat.primeCounting (limit:=limit) (fun _ _=>rfl) seven within cut sev root upper
  rw [←eq];unfold meisselWith;dsimp only
  rw [evalFast_spec Nat.primeCounting limit (fun _ _=>rfl) seven,pcheck,levels_length seven]
  have corr:=semiprime_triangle (x:=x) sev low
  have primeSum : sumValues (fun p=>(x/p).primeCounting) (outerList x y)=sums := by
    unfold querySum at qcheck
    rw [qs,fastList_spec] at qcheck
    rw [←qcheck]
    apply sumValues_congr
    intro p hp
    have mem : p∈outer x y:=by rw [←outerList_spec sev,List.mem_toFinset];exact hp
    have le : y+1≤p:=(mem_outer.mp mem).2.1
    exact (oracle _ ((Nat.div_le_div_left le (by omega)).trans upper)).symm
  rw [primeSum] at corr
  rw [oracle y (low.trans root),oracle _ root,triangleFast_spec,triangleFast_spec] at numeric
  omega

theorem join_query (sel : ℕ→Bool) (f : ℕ→ℕ) (lo a b right left : ℕ)
    (r : querySum sel f (lo+a) b=right) (l : querySum sel f lo a=left) :
    querySum sel f lo (a+b)=right+left :=
  (querySum_split sel f lo a b).trans (congrArg₂ Nat.add r l)

theorem count_frozen_root {pc : ℕ→ℕ} {sel : ℕ→Bool} {limit x y r val ph sums : ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (rt : x.sqrt=r)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤r)
    (root : r≤limit) (upper : x/(y+1)≤limit) (low : y≤r)
    (qs : desc sel (y+1) (r-y)=(fastList r).filter (fun p=>y<p))
    (pcheck : phi x y.factorial=ph)
    (qcheck : querySum sel (fun p=>pc (x/p)) (y+1) (r-y)=sums)
    (numeric : ph+pc y-1-(sums+triangleFast (pc y)-triangleFast (pc r))=val) :
    x.primeCounting=val := by
  subst r
  exact count_with_phi oracle seven within cut sev root upper low qs pcheck qcheck numeric

end FiroozCount
#print axioms FiroozCount.count_with_phi
