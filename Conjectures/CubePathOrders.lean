import Conjectures.CubePathCoordinates

namespace Conjectures.CubePath

def vertex (i : Fin 8) : QPt :=
  ![⟨0,0,0⟩,⟨1,0,0⟩,⟨0,1,0⟩,⟨1,1,0⟩,⟨0,0,1⟩,⟨1,0,1⟩,⟨0,1,1⟩,⟨1,1,1⟩] i

def quad (a b c d : Fin 8) : Quad := ⟨vertex a,vertex b,vertex c,vertex d⟩
def firstQuad (l : List (Fin 8)) := quad (l.getD 0 0) (l.getD 1 0) (l.getD 2 0) (l.getD 3 0)
def nextQuad (l : List (Fin 8)) := firstQuad (l.drop 4)

def validGeom (v w : Quad) : Prop :=
  properRows v.rows ∧ properRows w.rows ∧ goodInverse v.rows (inverse v.rows) ∧
    goodInverse w.rows (inverse w.rows)
instance (v w : Quad) : Decidable (validGeom v w) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def orderRank : List (Fin 8) → ℕ
  | [] => 0
  | a::l => (l.filter (·<a)).length * l.length.factorial + orderRank l

def orderCheck (cases : Array Configuration) (ids : Array ℕ) (l : List (Fin 8)) : Bool :=
  let v := firstQuad l; let w := nextQuad l
  if detGram v.rows ≠ 1 then true else
  let code := ids[orderRank l]?.getD 0
  let model := cases[code/2]?.getD default
  decide (validGeom v w ∧ if code%2=0 then Matched (quadConfig v w) model else Matched (quadConfig w v) model)

def Covered (cases : Array Configuration) := ∀ i : ℕ, Certified (cases[i]?.getD default)

def PairConclusion (v w : Quad) : Prop :=
  ∀ s t u S T U : ℝ, 0≤ s → 0≤ t → 0≤ u → 0≤ S → 0≤ T → 0≤ U →
    pointTip v (coords s t u)=pointTip w (coords S T U) →
    (threshold:ℝ)≤ halfCost v.rows s t u+halfCost w.rows S T U

lemma from_order_check (cases : Array Configuration) (ids : Array ℕ) (allGood : Covered cases)
    (l : List (Fin 8)) (verified : orderCheck cases ids l=true)
    (unit : detGram (firstQuad l).rows=1) : PairConclusion (firstQuad l) (nextQuad l) := by
  let v := firstQuad l; let w := nextQuad l
  let code := ids[orderRank l]?.getD 0
  let model := cases[code/2]?.getD default
  have cert : Certified model := allGood (code/2)
  have pass : validGeom v w ∧ (if code%2=0 then Matched (quadConfig v w) model else Matched (quadConfig w v) model) := by
    simpa [orderCheck,unit,v,w,code,model] using verified
  obtain ⟨⟨hL,hR,iv,iw⟩,hm⟩ := pass
  intro s t u S T U hs ht hu hS hT hU eq
  change pointTip v _=pointTip w _ at eq
  by_cases parity : code%2=0
  · rw [if_pos parity] at hm
    exact total_bound (quadConfig v w) _ (certified_transfer hm cert) hL hR iv
      s t u S T U hs ht hu hS hT hU (change_from_tip v w _ _ iw.1 eq)
  · rw [if_neg parity] at hm
    rw [add_comm]
    exact total_bound (quadConfig w v) _ (certified_transfer hm cert) hR hL iw
      S T U s t u hS hT hU hs ht hu (change_from_tip w v _ _ iv.1 eq.symm)

noncomputable def boolCorner (v : Fin 3 → Bool) : Point :=
  (WithLp.equiv 2 (Fin 3 → ℝ)).symm (fun i => if v i then 1 else 0)

lemma all_vertices (v : Fin 3 → Bool) : ∃ i : Fin 8, epoint (vertex i)=boolCorner v := by
  rcases Bool.eq_false_or_eq_true (v 0) with h₀|h₀ <;>
    rcases Bool.eq_false_or_eq_true (v 1) with h₁|h₁ <;>
      rcases Bool.eq_false_or_eq_true (v 2) with h₂|h₂
  all_goals first
    | (exact ⟨0,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨1,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨2,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨3,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨4,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨5,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨6,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)
    | (exact ⟨7,by ext i; fin_cases i <;> simp [epoint,vertex,boolCorner,*]⟩)

lemma vertex_distinct : Function.Injective (fun i => epoint (vertex i)) := by
  intro i j h
  have hx := congrArg (fun v : Point => v 0) h
  have hy := congrArg (fun v : Point => v 1) h
  have hz := congrArg (fun v : Point => v 2) h
  fin_cases i <;> fin_cases j <;> first | rfl | norm_num [epoint,vertex] at hx hy hz

lemma vertex_in_image (i : Fin 8) : epoint (vertex i) ∈ Finset.univ.image boolCorner := by
  classical
  refine Finset.mem_image.mpr ⟨fun k => decide (epoint (vertex i) k=1),Finset.mem_univ _,?_⟩
  ext k
  fin_cases i <;> fin_cases k <;> norm_num [epoint,vertex,boolCorner]

lemma covered_order (a b c d e f g h : Fin 8)
    (full : ({epoint (vertex a),epoint (vertex b),epoint (vertex c),epoint (vertex d)} ∪
      {epoint (vertex e),epoint (vertex f),epoint (vertex g),epoint (vertex h)} : Finset Point) =
      Finset.univ.image boolCorner) :
    [a,b,c,d,e,f,g,h] ∈ (List.finRange 8).permutations := by
  classical
  let l := [a,b,c,d,e,f,g,h]
  have every (i : Fin 8) : i ∈ l := by
    have hi := vertex_in_image i
    rw [←full] at hi
    simpa only [Finset.mem_union,Finset.mem_insert,Finset.mem_singleton,vertex_distinct.eq_iff,
      List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false,l,or_assoc] using hi
  have allFin : l.toFinset=Finset.univ := Finset.eq_univ_of_forall (by simpa using every)
  have n : l.Nodup := by
    apply Multiset.toFinset_card_eq_card_iff_nodup.mp (m := (l : Multiset (Fin 8)))
    change l.toFinset.card=l.length
    rw [allFin]
    decide
  apply List.mem_permutations.mpr
  apply (List.perm_ext_iff_of_nodup n (List.nodup_finRange _)).mpr
  intro i
  simp [every i]

end Conjectures.CubePath
