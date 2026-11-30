import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic


/-! Pairing cubes around consecutive centers converts a sum of distinct squares
into a set of distinct cube bases of prescribed cardinality. -/
namespace CubePairs
open Finset

def initial (r : ℕ) : Finset ℕ := (range r).map ⟨Nat.succ,Nat.succ_injective⟩
def base (r : ℕ) := ∑ x ∈ initial r,x^3

theorem initial_spec {r x : ℕ} : x ∈ initial r ↔ 0<x ∧ x≤r := by
  simp only [initial,mem_map,mem_range,Function.Embedding.coeFn_mk]
  constructor
  · rintro ⟨y,hy,rfl⟩;omega
  · rintro ⟨h,k⟩;exact ⟨x-1,by omega,by omega⟩

@[simp] theorem initial_card (r : ℕ) : (initial r).card=r := by simp [initial]
theorem base_range (r : ℕ) : base r=∑ i ∈ range r,(i+1)^3 := by simp [base,initial]
@[simp] theorem base_succ (r : ℕ) : base (r+1)=base r+(r+1)^3 := by
  rw [base_range,base_range,sum_range_succ]

def Five (m : ℕ) : Prop :=
  ∃ s : Finset ℕ, s.card=5 ∧ 0∉s ∧ ∑ x ∈ s,x^2=m

def pairs (a : ℕ) (s : Finset ℕ) : Finset ℕ :=
  (s.image fun x => a-2*x) ∪ (s.image fun x => a+2*x)

theorem cubic_pair {a x : ℕ} (h : 2*x≤a) :
    (a-2*x)^3+(a+2*x)^3=2*a^3+24*a*x^2 := by
  obtain ⟨z,e⟩:=Nat.exists_eq_add_of_le h
  rw [e,Nat.add_sub_cancel_left];ring

theorem pair_stats (a : ℕ) (s : Finset ℕ) (pos : 0∉s) (width : ∀ x ∈ s,2*x≤a) :
    (pairs a s).card=2*s.card ∧
    (∑ v ∈ pairs a s,v^3)=2*s.card*a^3+24*a*∑ x ∈ s,x^2 := by
  classical
  have nl {x} (h : x∈s) : 0<x := Nat.pos_of_ne_zero fun e => pos (e ▸ h)
  have lm : Set.InjOn (fun x => a-2*x) (s: Set ℕ) := by
    intro x hx y hy eq
    have:=width x hx;have:=width y hy
    dsimp at eq
    omega
  have rm : Set.InjOn (fun x => a+2*x) (s: Set ℕ) := by intro x _ y _ h;dsimp at h;omega
  have dis : Disjoint (s.image fun x => a-2*x) (s.image fun x => a+2*x) := by
    rw [Finset.disjoint_left]
    intro v vl vr
    obtain ⟨x,hx,ex⟩:=mem_image.mp vl
    obtain ⟨y,hy,ey⟩:=mem_image.mp vr
    have:=nl hy
    omega
  constructor
  · rw [pairs,card_union_of_disjoint dis,card_image_of_injOn lm,card_image_of_injOn rm];omega
  · rw [pairs,sum_union dis,sum_image (fun x hx y hy h => lm hx hy h),
      sum_image (fun x hx y hy h => rm hx hy h),←sum_add_distrib]
    calc
      _ = ∑ x ∈ s,(2*a^3+24*a*x^2) := sum_congr rfl fun x hx => cubic_pair (width x hx)
      _ = _ := by rw [sum_add_distrib,sum_const,←mul_sum];simp only [nsmul_eq_mul,Nat.cast_id];ring

theorem pair_properties {a c v : ℕ} {s : Finset ℕ} (width : ∀ x ∈ s,c+2*x<a)
    (hv : v∈pairs a s) : c<v ∧ v%2=a%2 := by
  rcases mem_union.mp hv with hm|hm <;> obtain ⟨x,hx,rfl⟩:=mem_image.mp hm <;>
    have := width x hx <;> omega

def Represents (n k : ℕ) : Prop := 0<k ∧ ∃ s : Finset ℕ,
  s.card=n ∧ 0∉s ∧ ∑ x ∈ s,x^3=k^3

theorem assemble {r k a b c u v : ℕ} (hk : 0<k) (hb : r<b) (hc : b<c)
    (fu : Five u) (fv : Five v) (room : c+2*Nat.sqrt (max u v)<a)
    (total : base r+b^3+c^3+10*a^3+10*(a+1)^3+24*(a*u+(a+1)*v)=k^3) :
    Represents (r+22) k := by
  classical
  obtain ⟨s,sc,sz,ss⟩:=fu
  obtain ⟨t,tc,tz,ts⟩:=fv
  have widthS (x : ℕ) (hx : x ∈ s) : c+2*x<a := by
    have le : x^2≤u := by rw [←ss];exact single_le_sum (fun x _ => Nat.zero_le (x^2)) hx
    have bound : x≤Nat.sqrt (max u v) := Nat.le_sqrt.mpr (by simpa [pow_two] using le.trans (le_max_left u v))
    omega
  have widthT (x : ℕ) (hx : x ∈ t) : c+2*x<a+1 := by
    have le : x^2≤v := by rw [←ts];exact single_le_sum (fun x _ => Nat.zero_le (x^2)) hx
    have bound : x≤Nat.sqrt (max u v) := Nat.le_sqrt.mpr (by simpa [pow_two] using le.trans (le_max_right u v))
    omega
  have sx:=pair_stats a s sz (fun x hx => by have := widthS x hx;omega)
  have tx:=pair_stats (a+1) t tz (fun x hx => by have := widthT x hx;omega)
  let head:=insert b (insert c (initial r))
  have cb : c∉initial r := by rw [initial_spec];omega
  have b0 : b∉insert c (initial r) := by simp [initial_spec];omega
  have hcard : head.card=r+2 := by simp [head,card_insert_of_notMem b0,card_insert_of_notMem cb]
  have hsum : (∑ x ∈ head,x^3)=b^3+c^3+base r := by
    rw [show head=insert b (insert c (initial r)) from rfl,sum_insert b0,sum_insert cb];change _=_+_+(∑ x ∈ initial r,x^3);ring
  have hh {x} (hx : x∈head) : 0<x ∧ x≤c := by
    simp only [head,mem_insert,initial_spec] at hx
    omega
  have d1 : Disjoint (pairs a s) (pairs (a+1) t) := by
    rw [Finset.disjoint_left]
    intro x xs xt
    have h1:=pair_properties widthS xs
    have h2:=pair_properties widthT xt
    omega
  have d2 : Disjoint head (pairs a s∪pairs (a+1) t) := by
    rw [Finset.disjoint_left]
    intro x xh xt
    have:=hh xh
    rcases mem_union.mp xt with h|h
    · have:=pair_properties widthS h;omega
    · have:=pair_properties widthT h;omega
  refine ⟨hk,head ∪ (pairs a s∪ pairs (a+1) t),?_,?_,?_⟩
  · rw [card_union_of_disjoint d2,card_union_of_disjoint d1,hcard,sx.1,tx.1,sc,tc]
  · intro h
    rcases mem_union.mp h with h|h
    · have:=hh h;omega
    · rcases mem_union.mp h with h|h
      · have:=pair_properties widthS h;omega
      · have:=pair_properties widthT h;omega
  · rw [sum_union d2,sum_union d1,hsum,sx.2,tx.2,sc,tc,ss,ts]
    linear_combination (norm := ring) total

#print axioms assemble
end CubePairs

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