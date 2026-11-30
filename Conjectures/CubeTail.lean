import Conjectures.CubePairs
import Conjectures.CubeBounds
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

/-! For every sufficiently large index, construct a representation at the first
cube above the minimum mass of the next index. The external five-square theorem
is isolated as a single hypothesis. -/
namespace CubeTail
open CubePairs

theorem base_lower (r j : ℕ) : base r+j*(r+1)^3≤base (r+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    change base r+(j+1)*(r+1)^3≤base ((r+j)+1)
    rw [base_succ (r+j),Nat.succ_mul]
    have inc := Nat.pow_le_pow_left (show r+1≤r+j+1 by omega) 3
    omega

theorem root (x : ℕ) (pos : 0<x) : ∃ k, 0<k ∧ (k-1)^3<x ∧ x≤k^3 := by
  have ex : ∃ t:ℕ,x≤t^3 := ⟨x+1,by nlinarith [Nat.zero_le (x^2),Nat.zero_le (x^3)]⟩
  let k:=Nat.find ex
  have h : x≤k^3 := Nat.find_spec ex
  have kp : 0<k := by
    by_contra! hz
    have z : k=0 := by omega
    simp [z] at h
    omega
  exact ⟨k,kp,lt_of_not_ge (Nat.find_min ex (show k-1<k by omega)),h⟩

private theorem mod_cubes (d : Fin 24) : ∃ x y : Fin 24,
    (x.val^3+y.val^3)%24=d.val := by
  have : ∀ d : Fin 24,∃ x y : Fin 24,(x.val^3+y.val^3)%24=d.val := by decide +kernel
  exact this d

private theorem block (s x : ℕ) (hx : x<24) :
    ∃ b, s≤b ∧ b≤s+23 ∧ b≡x [MOD 24] := by
  refine ⟨s+(x+24-s%24)%24,by omega,by omega,?_⟩
  change (s+(x+24-s%24)%24)%24=x%24
  omega

theorem band {n : ℕ} (large : 500000≤n) (squares : ∀ m : ℕ, 246≤m → Five m) :
    ∃ k, Represents n k ∧ (k-1)^3<base (n+1) ∧ base (n+1)≤k^3 := by
  let r:=n-22
  have rn : r+22=n := by dsimp [r];omega
  have inc : base r+23*(r+1)^3≤base (n+1) := by
    simpa only [show r+23=n+1 by omega] using base_lower r 23
  have pp : 0<base (n+1) := by rw [base_succ];positivity
  obtain ⟨k,kp,below,above⟩:=root _ pp
  let H:=k^3-base r
  have mass : 23*(r+1)^3≤H := by dsimp [H];omega
  have Hk : base r+H=k^3 := by dsimp [H];omega
  obtain ⟨a,scale,lower,upper⟩:=CubeBounds.center large rn mass
  let d:=H-(10*a^3+10*(a+1)^3)
  obtain ⟨x,y,res⟩:=mod_cubes ⟨d%24,Nat.mod_lt _ (by decide)⟩
  obtain ⟨b,blo,bhi,bmod⟩:=block (r+1) x.val x.isLt
  obtain ⟨c,clo,chi,cmod⟩:=block (r+25) y.val y.isLt
  have bc : (b^3+c^3)%24=d%24 := ((bmod.pow 3).add (cmod.pow 3)).trans res
  have bcap : b≤n+26 := by omega
  have ccap : c≤n+26 := by omega
  have bcBound : b^3+c^3≤2*(n+26)^3 := by
    have := Nat.pow_le_pow_left bcap 3
    have := Nat.pow_le_pow_left ccap 3
    omega
  unfold CubeBounds.budget at lower
  let w:=(d-(b^3+c^3))/24
  have massW : H=10*a^3+10*(a+1)^3+b^3+c^3+24*w := by dsimp [w,d] at *;omega
  have lo : (a+1)*(a+246)+246*a≤w := by omega
  have hi := CubeBounds.budget_upper large rn scale upper (by omega : r<b) bcap
    (by omega : r<c) ccap massW
  obtain ⟨u,v,up,vp,um,vc,spl⟩:=CubeBounds.split (by omega : 0<a) lo hi
  have room := CubeBounds.widths large scale ccap um (by omega : v<16*a)
  have total : base r+b^3+c^3+10*a^3+10*(a+1)^3+24*(a*u+(a+1)*v)=k^3 := by
    rw [spl];omega
  have rep := assemble kp (by omega : r<b) (by omega : b<c)
    (squares u up) (squares v vp) room total
  exact ⟨k,rn ▸ rep,below,above⟩

#print axioms band
end CubeTail
