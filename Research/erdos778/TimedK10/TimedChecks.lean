import TenInterface

namespace Erdos778.Ten
open OMA.S_erdos_778

def mateCode (m : Nat) (i : EI) : EI := Fin.ofNat 45 ((m >>> (6*i.val)) &&& 63)
def wCode (w : Nat) (c : CI) := (w >>> (6*c.val)) &&& 63
def isFree (r b : Nat) (i : EI) : Prop := r.testBit i.val = false ∧ b.testBit i.val = false
instance (r b : Nat) (i : EI) : Decidable (isFree r b i) := by unfold isFree; infer_instance

def hintOK (r b m w k : Nat) (c : CI) : Prop :=
  let v := wCode w c
  let i := Fin.ofNat 45 v
  let j := mateCode m i
  if v=63 then k < missing r c else
    (fourMask c).testBit i.val = true ∧ (b.testBit i.val = true ∨
      (fourMask c).testBit j.val = true ∧ isFree r b i ∧ isFree r b j ∧ j ≠ i)

instance (r b m w k : Nat) (c : CI) : Decidable (hintOK r b m w k c) := by
  unfold hintOK; dsimp only; split <;> infer_instance

theorem numbered_free {r b : Nat} {i : EI} (h : isFree r b i) :
    numberedEdge i ∈ available (decode r) (decode b) := by
  exact mem_available.mpr ⟨numbered_mem i,fun x => by simpa [h.1] using (edge_mem_decode r i).mp x,
    fun x => by simpa [h.2] using (edge_mem_decode b i).mp x⟩

theorem checked_timed (r b m w k : Nat) (hi : ∀ i : EI, mateCode m (mateCode m i) = i)
    (hv : ∀ c : CI, hintOK r b m w k c)
    (hd : Disjoint (decode r) (decode b)) (hc : (decode r).card = (decode b).card)
    (room : 2*k ≤ (available (decode r) (decode b)).card) :
    ¬ ForcesFour (2*k) (decode r) (decode b) := by
  apply timed_blocks k _ _ (liftMate (mateCode m)) _ hd hc room
  refine ⟨lift_invol _ hi,?_⟩
  intro s hs hdis hsize
  obtain ⟨c,rfl⟩ := all_fours_numbered s (Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,hs⟩)
  have hc' := hv c
  unfold hintOK at hc'
  dsimp only at hc'
  split at hc'
  · rw [missing_eq] at hsize
    omega
  · let i : EI := Fin.ofNat 45 (wCode w c)
    obtain ⟨ha, hb | ⟨hm,hfr,hfm,hn⟩⟩ := hc'
    · exact False.elim (Finset.disjoint_left.mp hdis ((numbered_incidence c i).mp ha)
        ((edge_mem_decode b i).mpr hb))
    · refine ⟨numberedEdge i,(numbered_incidence c i).mp ha,?_,numbered_free hfr,?_,?_⟩
      · simpa only [lift_numbered] using (numbered_incidence c (mateCode m i)).mp hm
      · simpa only [lift_numbered] using numbered_free hfm
      · rw [lift_numbered]
        exact fun h => hn (edge_inj h)

#print axioms checked_timed
end Erdos778.Ten
