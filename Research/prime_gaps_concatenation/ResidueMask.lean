import Obstruction
namespace Firoozbakht

/-- Bit positions distinguish the offset modulo 66 and both prime sums modulo 11. -/
def residueKey (n : ℕ) (a b : R) := n%66*121+a.val*11+b.val

theorem residueKey_inj {n m : ℕ} {a b u v : R} (h : residueKey n a b=residueKey m u v) :
    n%66=m%66 ∧ a=u ∧ b=v := by
  have ha := ZMod.val_lt a; have hb := ZMod.val_lt b
  have hu := ZMod.val_lt u; have hv := ZMod.val_lt v
  unfold residueKey at h
  have eqA : a.val=u.val := by omega
  have eqB : b.val=v.val := by omega
  exact ⟨by omega,ZMod.val_injective 11 eqA,ZMod.val_injective 11 eqB⟩

structure ResidueState where
  length : ℕ
  plain : R
  alter : R
  mask : ℕ
deriving DecidableEq

def ResidueState.push (s : ResidueState) (p : ℕ) : ResidueState :=
  let n:=s.length+1
  let a:=s.plain+p
  let b:= -s.alter+p
  ⟨n,a,b,s.mask ||| (1 <<< residueKey n a b)⟩

def walkMask (s : ResidueState) : List ℕ→ResidueState
  | [] => s
  | p::ps => walkMask (s.push p) ps

theorem mask_append (s : ResidueState) (xs ys : List ℕ) :
    walkMask s (xs++ys)=walkMask (walkMask s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons p ps ih => exact ih _

theorem mask_witness {k : ℕ} {s : ResidueState} {ps : List ℕ}
    (h : (walkMask s ps).mask.testBit k) :
    s.mask.testBit k ∨ ∃ u v, ps=u++v ∧
      residueKey (s.length+u.length) (s.plain+ordinary u)
        ((-1:R)^u.length*s.alter+alternating u)=k := by
  induction ps generalizing s with
  | nil => exact Or.inl h
  | cons p ps ih =>
    obtain prev | ⟨u,v,eq,tag⟩ := ih (s:=s.push p) h
    · simp only [ResidueState.push,Nat.testBit_or,Bool.or_eq_true,Nat.shiftLeft_eq,Nat.one_mul,
        Nat.testBit_two_pow,decide_eq_true_eq] at prev
      obtain old | here := prev
      · exact Or.inl old
      · right
        refine ⟨[p],ps,rfl,?_⟩
        simpa [ordinary,alternating,add_comm] using here
    · right
      refine ⟨p::u,v,by simp [eq],?_⟩
      have len : s.length + (p::u).length = (s.push p).length+u.length := by
        simp only [ResidueState.push,List.length_cons];omega
      have add : s.plain+ordinary (p::u)=(s.push p).plain+ordinary u := by
        change s.plain+((p:R)+ordinary u)=(s.plain+p)+ordinary u
        ring
      have alt : (-1:R)^(p::u).length*s.alter+alternating (p::u) =
          (-1:R)^u.length*(s.push p).alter+alternating u := by
        simp only [List.length_cons,pow_succ,alternating,ResidueState.push]
        ring
      rwa [len,add,alt]

theorem from_mask {ps : List ℕ} {n : ℕ} {a b : R}
    (h : (walkMask ⟨0,0,0,0⟩ ps).mask.testBit (residueKey n a b)) :
    ∃ t≤ps.length,t%66=n%66 ∧ ordinary (ps.take t)=a ∧ alternating (ps.take t)=b := by
  obtain zero | ⟨u,v,rfl,eq⟩ := mask_witness h
  · simp at zero
  · simp only [Nat.zero_add,zero_add,mul_zero] at eq
    obtain ⟨a1,a2,a3⟩ := residueKey_inj eq
    exact ⟨u.length,by simp,a1,by simpa using a2,by simpa using a3⟩

end Firoozbakht
#print axioms Firoozbakht.from_mask
