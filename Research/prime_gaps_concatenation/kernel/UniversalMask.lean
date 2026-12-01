import ResidueMask
namespace Firoozbakht

/-- Each column represents one offset modulo 22 and one ordered residue pair.
The three rows distinguish the three possible offsets modulo 66. -/
def majorityMask (m : ℕ) :=
  let b:=m>>>2662
  let c:=m>>>5324
  ((m &&& b) ||| (m &&& c) ||| (b &&& c)) % 2^2662

theorem majority_spec {m i : ℕ} (h : majorityMask m=2^2662-1) (hi : i<2662) :
    (m.testBit i ∧ m.testBit (2662+i)) ∨
    (m.testBit i ∧ m.testBit (5324+i)) ∨
    (m.testBit (2662+i) ∧ m.testBit (5324+i)) := by
  have bit := congrArg (fun n : ℕ => n.testBit i) h
  simp only [majorityMask,Nat.testBit_mod_two_pow,Nat.testBit_two_pow_sub_one,hi,decide_true,
    Bool.true_and,Nat.testBit_or,Nat.testBit_and,Nat.testBit_shiftRight,Bool.or_eq_true,
    Bool.and_eq_true] at bit
  tauto

theorem eligible_key {m : ℕ} (h : majorityMask m=2^2662-1) (start r : ℕ) (hr : r<22) (a b : R) :
    ∃ c : ℕ, c<66 ∧ c%22=r ∧ (start+c)%3≠1 ∧ m.testBit (residueKey c a b) := by
  let i := r*121+a.val*11+b.val
  have ha := ZMod.val_lt a; have hb := ZMod.val_lt b
  have hi : i<2662 := by dsimp [i];omega
  have row0 : residueKey r a b=i := by unfold residueKey i;rw [Nat.mod_eq_of_lt (by omega : r<66)]
  have row1 : residueKey (r+22) a b=2662+i := by unfold residueKey i;rw [Nat.mod_eq_of_lt (by omega : r+22<66)];omega
  have row2 : residueKey (r+44) a b=5324+i := by unfold residueKey i;rw [Nat.mod_eq_of_lt (by omega : r+44<66)];omega
  rcases majority_spec h hi with ⟨x,y⟩|⟨x,z⟩|⟨y,z⟩
  · by_cases ok : (start+r)%3≠1
    · exact ⟨r,by omega,by omega,ok,row0 ▸ x⟩
    · exact ⟨r+22,by omega,by omega,by omega,row1 ▸ y⟩
  · by_cases ok : (start+r)%3≠1
    · exact ⟨r,by omega,by omega,ok,row0 ▸ x⟩
    · exact ⟨r+44,by omega,by omega,by omega,row2 ▸ z⟩
  · by_cases ok : (start+(r+22))%3≠1
    · exact ⟨r+22,by omega,by omega,ok,row1 ▸ y⟩
    · exact ⟨r+44,by omega,by omega,by omega,row2 ▸ z⟩

theorem universal_prefix {ps : List ℕ}
    (h : majorityMask (walkMask ⟨0,0,0,0⟩ ps).mask=2^2662-1)
    (start r : ℕ) (hr : r<22) (a b : R) :
    ∃ t≤ps.length,t%22=r ∧ (start+t)%3≠1 ∧ ordinary (ps.take t)=a ∧ alternating (ps.take t)=b := by
  obtain ⟨c,hc,mod22,eligible,bit⟩:=eligible_key h start r hr a b
  obtain ⟨t,ht,mod66,oa,ab⟩:=from_mask bit
  exact ⟨t,ht,by omega,by omega,oa,ab⟩

end Firoozbakht
#print axioms Firoozbakht.universal_prefix
