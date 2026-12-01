import DagCount
namespace FiroozCount

/-- A proposed index into a checked trace may be used for any later query.
Both queried coordinates and the index bound are checked before the lookup returns a value. -/
def traceLookup (rows : ℕ→PhiNode) (cap : ℕ) (locate : ℕ→ℕ→ℕ) (p x : ℕ) :=
  let i:=locate p x
  let n:=rows i
  if i<cap ∧ n.x=x ∧ n.p=p then some n.val else none

theorem trace_lookup_sound {rows : ℕ→PhiNode} {cap : ℕ} (locate : ℕ→ℕ→ℕ)
    (sound : ∀ i<cap,(rows i).val=phi (rows i).x (rows i).p.factorial) :
    CacheSound (traceLookup rows cap locate) := by
  intro p x v _ h
  simp only [traceLookup] at h
  split at h
  · rename_i good
    have ok:=sound (locate p x) good.1
    rw [good.2.1,good.2.2] at ok
    exact (Option.some.inj h).symm.trans ok
  · contradiction

def cascadeCache (first last : ℕ→ℕ→Option ℕ) (p x : ℕ) :=
  match first p x with
  | some v => some v
  | none => last p x

theorem cascade_sound {first last : ℕ→ℕ→Option ℕ} (one : CacheSound first)
    (two : CacheSound last) : CacheSound (cascadeCache first last) := by
  intro p x v pr h
  unfold cascadeCache at h
  split at h
  · rename_i u h1;cases h;exact one _ _ _ pr h1
  · exact two _ _ _ pr h
end FiroozCount
#print axioms FiroozCount.trace_lookup_sound
#print axioms FiroozCount.cascade_sound
