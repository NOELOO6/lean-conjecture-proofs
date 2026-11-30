import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic

/-! Quantitative inequalities for the uniform distinct-cubes construction. -/
set_option maxRecDepth 12000
namespace CubeBounds

def budget (n a : ℕ) :=
  10*a^3+10*(a+1)^3+2*(n+26)^3+24*((a+1)*(a+246)+246*a)

set_option maxHeartbeats 2000000 in
theorem test_fits {r n : ℕ} (hn : 500000≤n) (eq : r+22=n) :
    budget n ((1014*n+999)/1000) ≤ 23*(r+1)^3 := by
  let t:=(1014*n+999)/1000
  have u0 : 1000*t≤1015*n := by dsimp [t];omega
  have u1 : 1000*(t+1)≤1015*n := by dsimp [t];omega
  have u2 : 1000*(t+246)≤1015*n := by dsimp [t];omega
  have u3 : 1000*(n+26)≤1001*n := by omega
  have l : 999*n≤1000*(r+1) := by omega
  have q1 := Nat.mul_le_mul u1 u2
  have q2 := Nat.mul_le_mul (Nat.le_trans (by decide : 246000≤500000) hn) u0
  have cubic := Nat.mul_le_mul_right (n^2) hn
  change budget n t≤_
  unfold budget
  nlinarith only [Nat.pow_le_pow_left u0 3,Nat.pow_le_pow_left u1 3,
    Nat.pow_le_pow_left u3 3,Nat.pow_le_pow_left l 3,q1,q2,cubic,Nat.zero_le (n^2)]

theorem budget_ge (n a : ℕ) : a≤budget n a := by
  unfold budget
  nlinarith [Nat.zero_le (a^3),Nat.zero_le ((a+1)^3),Nat.zero_le ((n+26)^3)]

theorem center {r n h : ℕ} (large : 500000≤n) (eq : r+22=n) (mass : 23*(r+1)^3≤h) :
    ∃ a, 1014*n≤1000*a ∧ budget n a≤h ∧ h<budget n (a+1) := by
  let t:=(1014*n+999)/1000
  have fits : budget n t≤h := (test_fits large eq).trans mass
  have under : t≤h := (budget_ge n t).trans fits
  let a:=Nat.findGreatest (fun x => budget n x≤h) h
  have ta : t≤a := Nat.le_findGreatest under fits
  have good : budget n a≤h := Nat.findGreatest_spec (P:=fun x => budget n x≤h) under fits
  refine ⟨a, by dsimp [t] at ta;omega, good,?_⟩
  by_contra! better
  have le : a+1≤h := (budget_ge n (a+1)).trans better
  have : a+1≤a := Nat.le_findGreatest le better
  omega

private theorem gain {x y d : ℕ} (xy : y≤x) (small : x≤y+d) :
    x^3≤y^3+3*d*x^2 := by
  obtain ⟨s,rfl⟩:=Nat.exists_eq_add_of_le xy
  have sd : s≤d := by omega
  calc
    (y+s)^3 ≤ y^3+3*s*(y+s)^2 := by nlinarith [Nat.zero_le (y*s^2),Nat.zero_le (s^3)]
    _ ≤ _ := by gcongr

theorem budget_upper {r n h a b c w : ℕ} (large : 500000≤n) (eq : r+22=n)
    (center : 1014*n≤1000*a) (failed : h<budget n (a+1))
    (b1 : r<b) (b2 : b≤n+26) (c1 : r<c) (c2 : c≤n+26)
    (mass : h=10*a^3+10*(a+1)^3+b^3+c^3+24*w) : w<16*a^2 := by
  have na : n+26≤a := by omega
  have big := Nat.mul_le_mul_right a (show 500000≤a by omega)
  have gb := gain b2 (show n+26≤b+47 by omega)
  have gc := gain c2 (show n+26≤c+47 by omega)
  have diff : 2*(n+26)^3≤b^3+c^3+282*a^2 := by
    nlinarith only [gb,gc,Nat.pow_le_pow_left na 2]
  have centerGain : 10*(a+2)^3<10*a^3+61*a^2 := by nlinarith only [big,large,na]
  have quad : 24*((a+2)*(a+247)+246*(a+1))<25*a^2 := by nlinarith only [big,large,na]
  unfold budget at failed
  nlinarith only [mass,diff,centerGain,quad,failed,Nat.zero_le (a^2)]

theorem widths {n a c u v : ℕ} (large : 500000≤n) (center : 1014*n≤1000*a)
    (cmax : c≤n+26) (um : u<16*a) (vm : v<16*a) :
    c+2*Nat.sqrt (max u v)<a := by
  have frac : 1000*c≤987*a := by omega
  have sq:=Nat.sqrt_le (max u v)
  have mu : max u v<16*a := max_lt um vm
  have big:=Nat.mul_le_mul_right a (show 500000≤a by omega)
  by_contra! bad
  have gap : 13*a≤2000*Nat.sqrt (max u v) := by omega
  nlinarith only [Nat.pow_le_pow_left gap 2,sq,mu,big]

/-- Split W over relatively prime successive centers. -/
theorem split {a w : ℕ} (pos : 0<a)
    (lo : (a+1)*(a+246)+246*a≤w) (hi : w<16*a^2) :
    ∃ u v, 246≤u ∧ 246≤v ∧ u<16*a ∧ v≤a+245 ∧ a*u+(a+1)*v=w := by
  let q:=(w-246)/a
  let r:=(w-246)%a
  have hr : r<a := Nat.mod_lt _ pos
  have zw : 246≤w := by nlinarith [Nat.zero_le (a^2)]
  have decomp : r+a*q=w-246 := Nat.mod_add_div _ _
  let v:=246+r
  have vw : v≤w := by dsimp [v];omega
  have vcap : v≤a+245 := by dsimp [v];omega
  have cap : (a+1)*v+246*a≤w :=
    (Nat.add_le_add_right (Nat.mul_le_mul_left (a+1) (show v≤a+246 by omega)) _).trans lo
  have identity : v+a*q=w := by dsimp [v];omega
  have qq : v+246≤q := by
    have m : a*(v+246)≤a*q := by nlinarith only [cap,identity]
    exact Nat.le_of_mul_le_mul_left m pos
  let u:=q-v
  have solution : a*u+(a+1)*v=w := by
    have dv : u+v=q := Nat.sub_add_cancel (by omega)
    nlinarith only [congrArg (fun z:ℕ => a*z) dv,identity]
  refine ⟨u,v,by dsimp [u];omega,by dsimp [v];omega,?_,vcap,solution⟩
  have m : a*u<a*(16*a) := by nlinarith only [solution,hi,Nat.zero_le ((a+1)*v)]
  exact Nat.lt_of_mul_lt_mul_left m

#print axioms budget_upper
#print axioms widths
#print axioms split
end CubeBounds
