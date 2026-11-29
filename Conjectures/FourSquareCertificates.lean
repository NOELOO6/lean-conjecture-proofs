module

public import Conjectures.FourSquareWitnesses1
public import Conjectures.FourSquareWitnesses2
public import Conjectures.FourSquareWitnesses3
public import Conjectures.FourSquareWitnesses4
public import Conjectures.FourSquareWitnesses5
public import Conjectures.FourSquareWitnesses6

/-! # Applying the finite witnesses -/

@[expose] public section
namespace Conjectures.FourSquareBalance

theorem finite_witness {n : ℕ} (hn : n<4608) : ∃ v,certified n v := by
  let j:=n%64
  have hj : j<64 := Nat.mod_lt _ (by decide)
  have hq : n/64<72 := by omega
  have e : n=64*(n/64)+j := by dsimp [j];omega
  generalize h : n/64=q at e hq
  interval_cases q
  · rw [e];exact ⟨_,chunk_spec checked0 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked1 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked2 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked3 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked4 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked5 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked6 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked7 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked8 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked9 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked10 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked11 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked12 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked13 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked14 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked15 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked16 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked17 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked18 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked19 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked20 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked21 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked22 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked23 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked24 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked25 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked26 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked27 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked28 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked29 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked30 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked31 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked32 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked33 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked34 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked35 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked36 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked37 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked38 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked39 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked40 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked41 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked42 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked43 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked44 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked45 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked46 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked47 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked48 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked49 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked50 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked51 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked52 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked53 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked54 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked55 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked56 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked57 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked58 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked59 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked60 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked61 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked62 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked63 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked64 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked65 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked66 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked67 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked68 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked69 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked70 hj⟩
  · rw [e];exact ⟨_,chunk_spec checked71 hj⟩
theorem bounds_of_cert {n v : ℕ} (h : certified n v) :
    (n%8=0 ∨ exception n ∨ 324*(minimum n)^2≤169*n) ∧
    (2816≤n ∨ gap n≤earlyMax n) := by
  obtain ⟨e,a,b,c,uniform,early⟩:=h
  have u : minimum n≤v/262144 :=
    min_le ⟨v%64,v/64%64,v/4096%64,v/262144,e,a,b,c,le_rfl⟩
  have pow:=Nat.pow_le_pow_left u 2
  constructor
  · rcases uniform with g|g|g
    · exact Or.inl g
    · exact Or.inr (Or.inl g)
    · exact Or.inr (Or.inr (by omega))
  · unfold gap;omega

theorem early_bound {n : ℕ} (h : n<2816) : gap n≤earlyMax n := by
  obtain ⟨v,hv⟩:=finite_witness (show n<4608 by omega)
  exact (bounds_of_cert hv).2.resolve_left (by omega)

end Conjectures.FourSquareBalance
