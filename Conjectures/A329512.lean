/-
Hexagonal cylinder growth

How many vertices lie at a given graph distance on a hexagonal cylinder of arbitrary
width?

For a strip of width w hexagons, the number of vertices at graph distance r is 3r for 0 <
r < w, then 3w−⌊w/2⌋−1 at r = w, and 2w at every larger distance. This proves both
proposed generating functions, including the width-one cylinder. The proof counts the
endpoints of walks in the honeycomb and accounts for vertices identified when the strip
is rolled up.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A329512.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Data.Int.Interval
public import Mathlib.Data.Finset.Max
public import Mathlib.RingTheory.PowerSeries.Basic

/-! # Coordination sequences of even and odd honeycomb cylinders
-/

@[expose] public section
namespace Conjectures.HoneycombCylinder

abbrev Point := ℤ × ℤ

/-- The two colors of the honeycomb alternate. From an even vertex
the three edges go to the same pair of axial coordinates or to one
of the two preceding coordinates. The odd step reverses these edges. -/
def reached : Nat → Point → Bool
  | 0,p => decide (p=(0,0))
  | r+1,p => if r%2=0 then
      reached r p || reached r (p.1+1,p.2) || reached r (p.1,p.2+1)
    else reached r p || reached r (p.1-1,p.2) || reached r (p.1,p.2-1)

noncomputable def endpoints (r : Nat) : Finset Point :=
  ((Finset.Icc (-(r:ℤ)) r) ×ˢ (Finset.Icc (-(r:ℤ)) r)).filter (fun p => reached r p=true)

/-- Identify the two sides of the strip by an axial translation.
For width 2n the translation is (n,n), for width 2n+1 it is (n+1,n). -/
def orbit (u v : Nat) : Setoid Point where
  r p q := ∃ k : ℤ, p.1=q.1+k*u ∧ p.2=q.2+k*v
  iseqv := {
    refl := fun p => ⟨0,by simp⟩
    symm := by
      rintro p q ⟨k,h,j⟩
      exact ⟨-k,by constructor <;> linarith⟩
    trans := by
      rintro p q s ⟨k,h,j⟩ ⟨l,h',j'⟩
      exact ⟨k+l,by constructor <;> linarith⟩ }

noncomputable def ball (u v r : Nat) : Finset (Quotient (orbit u v)) := by
  classical exact (endpoints r).image (Quotient.mk (orbit u v))

/-- The graph is bipartite. Vertices at distance r are the endpoints
of r-edge walks that did not already occur at distance r-2. -/
noncomputable def sphere (u v r : Nat) : Nat := by
  classical exact if r<2 then (ball u v r).card else (ball u v r \ ball u v (r-2)).card

noncomputable def growth (u v : Nat) : PowerSeries ℤ :=
  PowerSeries.mk (fun r => (sphere u v r:ℤ))

/-- The numerator for a circumference of at least two. The finite
geometric sum is x²(1−x^(w−2))/(1−x). -/
noncomputable def numerator (w : Nat) : PowerSeries ℤ :=
  1 + PowerSeries.monomial 1 2 +
  (∑ j ∈ Finset.Ico 2 w, PowerSeries.monomial j 3) +
  PowerSeries.monomial w (2-(w/2:Nat):ℤ) +
  PowerSeries.monomial (w+1) (1-((w+1)/2:Nat):ℤ)

private def inside (h e : Nat) (p : Point) : Prop :=
  -(h:ℤ)-e≤p.1 ∧ p.1≤h ∧ -(h:ℤ)-e≤p.2 ∧ p.2≤h ∧ -(h:ℤ)-e≤p.1+p.2 ∧ p.1+p.2≤h

private theorem walks (h : Nat) :
    (∀ p, reached (2*h) p=true ↔ inside h 0 p) ∧
    (∀ p, reached (2*h+1) p=true ↔ inside h 1 p) := by
  have odd (j : Nat) (even : ∀ p, reached (2*j) p=true ↔ inside j 0 p) :
      ∀ p, reached (2*j+1) p=true ↔ inside j 1 p := by
    rintro ⟨x,y⟩
    rw [reached]
    simp only [show 2*j%2=0 by omega,if_true,Bool.or_eq_true,even,inside,Nat.cast_zero,Nat.cast_one]
    omega
  induction h with
  | zero =>
    have base (p : Point) : reached (2*0) p=true ↔ inside 0 0 p := by
      rcases p with ⟨x,y⟩
      simp [reached,inside,Prod.ext_iff]; omega
    exact ⟨base,odd 0 base⟩
  | succ h ih =>
    have even (p : Point) : reached (2*(h+1)) p=true ↔ inside (h+1) 0 p := by
      rcases p with ⟨x,y⟩
      rw [show 2*(h+1)=2*h+1+1 by omega]
      rw [reached]
      simp only [show ¬ (2*h+1)%2=0 by omega,if_false,Bool.or_eq_true,ih.2,inside,Nat.cast_zero,Nat.cast_one,Nat.cast_add]
      omega
    exact ⟨even,odd _ even⟩

private noncomputable def rect (a b c d : ℤ) := Finset.Icc a b ×ˢ Finset.Icc c d

private noncomputable def clip (h e u v : Nat) : Finset Point :=
  (rect (-(h:ℤ)-e+u) h (-(h:ℤ)-e+v) h).filter
    (fun p => -(h:ℤ)-e+u+v≤p.1+p.2 ∧ p.1+p.2≤h)

private theorem mem_clip (h e u v : Nat) (p : Point) :
    p∈clip h e u v ↔
      (-(h:ℤ)-e+u≤p.1 ∧ p.1≤h) ∧ (-(h:ℤ)-e+v≤p.2 ∧ p.2≤h) ∧
      (-(h:ℤ)-e+u+v≤p.1+p.2 ∧ p.1+p.2≤h) := by
  simp [clip,rect,and_assoc]

private theorem endpoints_eq (h e : Nat) (he : e≤1) : endpoints (2*h+e)=clip h e 0 0 := by
  ext p
  have W : reached (2*h+e) p=true ↔ inside h e p := by
    rcases (show e=0 ∨ e=1 by omega) with rfl|rfl
    · simpa using (walks h).1 p
    · exact (walks h).2 p
  simp [endpoints,mem_clip,W,inside]; omega

private def prior (u v : Nat) (p : Point) : Point := (p.1-u,p.2-v)

open Classical in
private theorem projected_card (h e u v : Nat) (huv : 0<u+v) :
    ((clip h e 0 0).image (Quotient.mk (orbit u v))).card =
      (clip h e 0 0).card-(clip h e u v).card := by
  classical
  let S := clip h e 0 0
  let q := Quotient.mk (orbit u v)
  let bd := S.filter (fun p => prior u v p∉S)
  have can (a b : Point) (ha : a∈S) (hb : b∈S) (k : ℤ) (hk : 1≤k)
      (x : a.1=b.1+k*u) (y : a.2=b.2+k*v) : prior u v a∈S := by
    have cu : (u:ℤ)≤k*u := by nlinarith [mul_nonneg (show 0≤k-1 by omega) (show 0≤(u:ℤ) by positivity)]
    have cv : (v:ℤ)≤k*v := by nlinarith [mul_nonneg (show 0≤k-1 by omega) (show 0≤(v:ℤ) by positivity)]
    simp only [S,mem_clip,Nat.cast_zero,add_zero] at ha hb ⊢
    simp only [prior]
    omega
  have images : S.image q=bd.image q := by
    apply Finset.Subset.antisymm _ (Finset.image_subset_image (Finset.filter_subset ..))
    intro z hz
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hz
    let F := S.filter (fun t => q t=q p)
    obtain ⟨a,ha,least⟩ := F.exists_min_image (fun a => a.1+a.2)
      ⟨p,Finset.mem_filter.mpr ⟨hp,rfl⟩⟩
    obtain ⟨sa,eq⟩ := Finset.mem_filter.mp ha
    apply Finset.mem_image.mpr ⟨a,Finset.mem_filter.mpr ⟨sa,?_⟩,eq⟩
    intro before
    have ob : q (prior u v a)=q a := Quotient.sound
      (show ∃ k : ℤ, (prior u v a).1=a.1+k*u ∧ (prior u v a).2=a.2+k*v from
        ⟨-1,by simp [prior]; constructor <;> ring⟩)
    have row := least (prior u v a) (Finset.mem_filter.mpr ⟨before,ob.trans eq⟩)
    simp only [prior] at row
    omega
  have inj : Set.InjOn q (bd : Set Point) := by
    intro a ha b hb eq
    obtain ⟨sa,na⟩ := Finset.mem_filter.mp ha
    obtain ⟨sb,nb⟩ := Finset.mem_filter.mp hb
    obtain ⟨k,x,y⟩ := (Quotient.exact eq : (orbit u v).r a b)
    rcases lt_trichotomy k 0 with neg|rfl|pos
    · exact False.elim (nb (can b a sb sa (-k) (by omega) (by linarith) (by linarith)))
    · exact Prod.ext (by simpa using x) (by simpa using y)
    · exact False.elim (na (can a b sa sb k (by omega) x y))
  have pairs : S.filter (fun p => prior u v p∈S)=clip h e u v := by
    ext p
    simp [S,mem_clip,prior]; omega
  have sum := Finset.card_filter_add_card_filter_not (s:=S) (fun p => prior u v p∈S)
  rw [pairs] at sum
  change (S.image q).card=S.card-(clip h e u v).card
  rw [images,Finset.card_image_of_injOn inj]
  change (clip h e u v).card+bd.card=S.card at sum
  omega

private def triangle (k : Nat) : Finset (Nat×Nat) :=
  (Finset.range k).biUnion fun i => ({i}:Finset Nat) ×ˢ Finset.range (i+1)

private theorem mem_triangle (k : Nat) (p : Nat×Nat) : p∈triangle k ↔ p.1<k ∧ p.2≤p.1 := by
  obtain ⟨x,y⟩ := p
  simp [triangle]

private theorem triangle_twice (k : Nat) : 2*(triangle k).card=k*(k+1) := by
  have size : (triangle k).card = ∑ j ∈ Finset.range k,(j+1) := by
    rw [triangle,Finset.card_biUnion]
    · simp
    · intro i hi j hj dif
      apply Finset.disjoint_left.mpr
      intro p a b
      simp only [Finset.mem_product,Finset.mem_singleton] at a b
      exact dif (a.1.symm.trans b.1)
  rw [size]
  clear size
  induction k with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ]; nlinarith only [ih]

private def offset (upper : Bool) (lo hi t : ℤ) := if upper then hi-t else t-lo
private def fromOffset (upper : Bool) (lo hi t : ℤ) := if upper then hi-t else lo+t

private theorem corner_card (a b c d : ℤ) (k : Nat) (hx : (k:ℤ)≤b-a+1) (hy : (k:ℤ)≤d-c+1)
    (upper : Bool) :
    ((rect a b c d).filter (fun p => offset upper a b p.1+offset upper c d p.2<k)).card =
      (triangle k).card := by
  apply Finset.card_bij' (fun p _ => ((offset upper a b p.1+offset upper c d p.2).toNat,
      (offset upper a b p.1).toNat))
    (fun q _ => (fromOffset upper a b q.2,fromOffset upper c d ((q.1:ℤ)-q.2)))
  · intro p hp
    simp only [Finset.mem_filter,rect,Finset.mem_product,Finset.mem_Icc] at hp
    rw [mem_triangle]
    cases upper <;> simp [offset] at hp ⊢ <;> omega
  · intro q hq
    rw [mem_triangle] at hq
    cases upper <;> simp [rect,offset,fromOffset] <;> omega
  · intro p hp
    simp only [Finset.mem_filter,rect,Finset.mem_product,Finset.mem_Icc] at hp
    apply Prod.ext <;> cases upper <;> simp [offset,fromOffset] <;> omega
  · intro q hq
    rw [mem_triangle] at hq
    apply Prod.ext <;> cases upper <;> simp [offset,fromOffset]

/-- Remove the two triangular corners from a rectangle of axial
coordinates. Both corners fit when the strip is balanced and wide
enough for the two disks to overlap. -/
private theorem clipped_count (h e u v : Nat) (sum : u+v≤2*h+e)
    (left : u≤h+1) (right : v≤h+1) :
    2*(clip h e u v).card+(h+e)*(h+e+1)+h*(h+1)=
      2*(2*h+e-u+1)*(2*h+e-v+1) := by
  let a : ℤ := -(h:ℤ)-e+u
  let c : ℤ := -(h:ℤ)-e+v
  let low : ℤ := -(h:ℤ)-e+u+v
  let R := rect a h c h
  let L := R.filter (fun p => p.1+p.2<low)
  let U := R.filter (fun p => (h:ℤ)<p.1+p.2)
  let mid := R.filter (fun p => ¬p.1+p.2<low)
  have lo : L.card=(triangle (h+e)).card := by
    have b := corner_card a h c h (h+e) (by dsimp [a]; omega) (by dsimp [c]; omega) false
    convert! b using 2
    ext p
    simp [L,R,a,c,low,offset]; omega
  have hi : U.card=(triangle h).card := by
    have b := corner_card a h c h h (by dsimp [a]; omega) (by dsimp [c]; omega) true
    convert! b using 2
    ext p
    simp [U,R,offset]; omega
  have bot := Finset.card_filter_add_card_filter_not (s:=R) (fun p => p.1+p.2<low)
  change L.card+mid.card=R.card at bot
  have top := Finset.card_filter_add_card_filter_not (s:=mid) (fun p => (h:ℤ)<p.1+p.2)
  have up : mid.filter (fun p => (h:ℤ)<p.1+p.2)=U := by
    ext p
    simp only [mid,U,Finset.mem_filter]
    dsimp [low]
    constructor
    · tauto
    · rintro ⟨hp,hi⟩
      exact ⟨⟨hp,by omega⟩,hi⟩
  have center : mid.filter (fun p => ¬(h:ℤ)<p.1+p.2)=clip h e u v := by
    ext p
    simp only [mid,clip,R,Finset.mem_filter]
    dsimp [low,a,c]
    simp only [not_lt,and_assoc]
  rw [up,center] at top
  have rc : R.card=(2*h+e-u+1)*(2*h+e-v+1) := by
    simp only [R,rect,Finset.card_product,Int.card_Icc]
    congr 1 <;> dsimp [a,c] <;> omega
  have T := triangle_twice h
  have T' := triangle_twice (h+e)
  rw [lo,rc] at bot
  rw [hi] at top
  nlinarith only [bot,top,T,T']

/-- The number of endpoints of r-edge walks, after the two sides of
the cylinder are identified. Multiplication by four avoids fractions. -/
theorem ball_count (w r : Nat) (hw : 0<w) :
    4*((ball ((w+1)/2) (w/2) r).card:ℤ)=
      if r<w then 3*(r:ℤ)^2+6*r+4-(r%2:Nat)
      else 4*(w:ℤ)*(r+1)-(w:ℤ)^2+(w%2:Nat) := by
  classical
  let h := r/2
  let e := r%2
  let u := (w+1)/2
  let v := w/2
  have de : 2*h+e=r := by dsimp [h,e]; omega
  have dw : u+v=w := by dsimp [u,v]; omega
  have parity : e≤1 := by dsimp [e]; omega
  have base := clipped_count h e 0 0 (by omega) (by omega) (by omega)
  simp only [Nat.sub_zero] at base
  have eq : (ball u v r).card=(clip h e 0 0).card-(clip h e u v).card := by
    unfold ball
    rw [← de,endpoints_eq h e parity]
    exact projected_card h e u v (by omega)
  have incl : clip h e u v ⊆ clip h e 0 0 := by
    intro p hp
    simp only [mem_clip,Nat.cast_zero,add_zero] at hp ⊢
    omega
  have diff := Nat.sub_add_cancel (Finset.card_le_card incl)
  have br : (ball u v r).card+(clip h e u v).card=(clip h e 0 0).card := eq ▸ diff
  have baseZ : 2*((clip h e 0 0).card:ℤ)+((h:ℤ)+e)*(h+e+1)+h*(h+1)=2*((r:ℤ)+1)*(r+1) := by
    rw [← de]
    exact_mod_cast base
  have brZ : ((ball u v r).card:ℤ)+(clip h e u v).card=(clip h e 0 0).card := by exact_mod_cast br
  have deZ : 2*(h:ℤ)+e=r := by exact_mod_cast de
  change 4*((ball u v r).card:ℤ)=_
  split_ifs with small
  · have empty : clip h e u v=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro p hp
      have q := (mem_clip ..).mp hp
      omega
    rw [empty,Finset.card_empty,Nat.cast_zero,add_zero] at brZ
    rw [brZ]
    change 4*((clip h e 0 0).card:ℤ)=3*(r:ℤ)^2+6*r+4-e
    rcases (show e=0 ∨ e=1 by omega) with e0|e1
    · rw [e0,Nat.cast_zero,add_zero] at deZ
      rw [← deZ,e0] at baseZ ⊢
      norm_num at baseZ ⊢
      nlinarith only [baseZ]
    · rw [e1,Nat.cast_one] at deZ
      rw [← deZ,e1] at baseZ ⊢
      norm_num at baseZ ⊢
      nlinarith only [baseZ]
  · have cut := clipped_count h e u v (by omega) (by dsimp [u,h]; omega) (by dsimp [v,h]; omega)
    rw [de] at cut
    have cutZ : 2*((clip h e u v).card:ℤ)+((h:ℤ)+e)*(h+e+1)+h*(h+1)=
        2*((r:ℤ)-u+1)*(r-v+1) := by
      have us : u≤r := by omega
      have vs : v≤r := by omega
      exact_mod_cast cut
    rcases Nat.mod_two_eq_zero_or_one w with f|f
    · have uu : v=u := by dsimp [v,u]; omega
      have ww : (w:ℤ)=2*u := by exact_mod_cast (show w=2*u by omega)
      rw [uu] at cutZ brZ ⊢
      rw [ww,f]
      norm_num only [Nat.cast_zero,Nat.cast_one]
      linear_combination 4*brZ+2*baseZ-2*cutZ
    · have uu : u=v+1 := by dsimp [v,u]; omega
      have ww : (w:ℤ)=2*v+1 := by exact_mod_cast (show w=2*v+1 by omega)
      rw [uu] at cutZ brZ ⊢
      push_cast at cutZ
      rw [ww,f]
      norm_num only [Nat.cast_zero,Nat.cast_one]
      linear_combination 4*brZ+2*baseZ-2*cutZ

private theorem backtrack (r : Nat) : endpoints r ⊆ endpoints (r+2) := by
  let h := r/2
  let e := r%2
  have eq : r=2*h+e := by dsimp [h,e]; omega
  have next : r+2=2*(h+1)+e := by omega
  have he : e≤1 := by dsimp [e]; omega
  rw [next,eq,endpoints_eq _ _ he,endpoints_eq _ _ he]
  intro p hp
  simp only [mem_clip,Nat.cast_zero,Nat.cast_add,Nat.cast_one,add_zero] at hp ⊢
  omega

/-- At distances below the circumference the shell has 3r vertices.
There is one transition shell, followed by a constant tail of 2w. -/
theorem shell (w r : Nat) (hw : 0<w) :
    sphere ((w+1)/2) (w/2) r=
      if r=0 then 1 else if r<w then 3*r else if r=w then 3*w-(w/2+1) else 2*w := by
  classical
  let u := (w+1)/2
  let v := w/2
  change sphere u v r=_
  have B := ball_count w r hw
  change 4*((ball u v r).card:ℤ)=_ at B
  rcases r with _|r
  · simp [sphere,hw] at B ⊢; omega
  rcases r with _|k
  · by_cases one : w=1
    · subst w
      simp [sphere] at B ⊢; omega
    · have more : 1<w := by omega
      simp [sphere,more] at B ⊢; omega
  have A := ball_count w k hw
  change 4*((ball u v k).card:ℤ)=_ at A
  have sub : ball u v k ⊆ ball u v (k+2) := Finset.image_subset_image (backtrack k)
  simp only [sphere,show ¬k+1+1<2 by omega,if_false,show k+1+1-2=k by omega,
    show ¬k+1+1=0 by omega,Finset.card_sdiff_of_subset sub]
  have d := Nat.sub_add_cancel (Finset.card_le_card sub)
  have m : (k+2)%2=k%2 := by omega
  change 4*((ball u v (k+2)).card:ℤ)=_ at B
  rw [m] at B
  by_cases below : k+2<w
  · rw [if_pos below] at B ⊢
    rw [if_pos (show k<w by omega)] at A
    simp only [Nat.cast_add,Nat.cast_one] at B
    have D : (↑((ball u v (k+2)).card):ℤ)-(ball u v k).card=3*(k+2:ℤ) := by nlinarith only [A,B]
    omega
  rw [if_neg below] at B ⊢
  by_cases edge : k+2=w
  · rw [if_pos edge]
    rw [if_pos (show k<w by omega)] at A
    have rel : k=w-2 := by omega
    have ww : (w:ℤ)=k+2 := by exact_mod_cast edge.symm
    have ff : w%2=k%2 := by omega
    rw [ww,ff] at B
    simp only [Nat.cast_add,Nat.cast_one] at B
    have q : (w:ℤ)=2*↑(w/2)+↑(k%2) := by omega
    have D : 4*(↑((ball u v (k+2)).card):ℤ)-4*(ball u v k).card=10*(k:ℤ)+16+2*(k%2:Nat) := by nlinarith only [A,B]
    omega
  rw [if_neg edge]
  by_cases near : k<w
  · rw [if_pos near] at A
    have ww : (w:ℤ)=k+1 := by exact_mod_cast (show w=k+1 by omega)
    rw [ww] at B
    simp only [Nat.cast_add,Nat.cast_one] at B
    have parity : (k%2)+(w%2)=1 := by omega
    have D : 4*(↑((ball u v (k+2)).card):ℤ)-4*(ball u v k).card=8*(k+1:ℤ) := by nlinarith only [A,B,(show (↑(k%2):ℤ)+↑(w%2)=1 by exact_mod_cast parity)]
    omega
  · rw [if_neg near] at A
    simp only [Nat.cast_add,Nat.cast_one] at B
    have D : 4*(↑((ball u v (k+2)).card):ℤ)-4*(ball u v k).card=8*(w:ℤ) := by nlinarith only [A,B]
    omega

theorem even_width (n r : Nat) (hn : 0<n) : sphere n n r =
    if r=0 then 1 else if r<2*n then 3*r else if r=2*n then 5*n-1 else 4*n := by
  have h := shell (2*n) r (by omega)
  rw [show (2*n+1)/2=n by omega,show (2*n)/2=n by omega] at h
  rw [h]
  split_ifs <;> omega

theorem odd_width (n r : Nat) : sphere (n+1) n r =
    if r=0 then 1 else if r<2*n+1 then 3*r else if r=2*n+1 then 5*n+2 else 4*n+2 := by
  have h := shell (2*n+1) r (by omega)
  rw [show (2*n+1+1)/2=n+1 by omega,show (2*n+1)/2=n by omega] at h
  rw [h]
  split_ifs <;> omega

private theorem coeff_numerator (w r : Nat) : PowerSeries.coeff r (numerator w) =
    (if r=0 then 1 else 0) + (if r=1 then 2 else 0) +
    (if 2≤r ∧ r<w then 3 else 0) + (if r=w then (2:ℤ)-↑(w/2) else 0) +
    (if r=w+1 then (1:ℤ)-↑((w+1)/2) else 0) := by
  simp only [numerator,map_add,map_sum,PowerSeries.coeff_monomial,PowerSeries.coeff_one]
  simp [eq_comm,Finset.mem_Ico]

theorem growth_series (w : Nat) (hw : 2≤w) :
    (1-PowerSeries.X)*growth ((w+1)/2) (w/2)=numerator w := by
  let G := growth ((w+1)/2) (w/2)
  have hs (r : Nat) : PowerSeries.coeff r G =
      ((if r=0 then 1 else if r<w then 3*r else if r=w then 3*w-(w/2+1) else 2*w : Nat):ℤ) := by
    simp only [G,growth,PowerSeries.coeff_mk,shell w r (by omega)]
  apply PowerSeries.ext
  intro r
  change PowerSeries.coeff r ((1-PowerSeries.X)*G)=_
  rw [sub_mul,one_mul,map_sub,← pow_one (PowerSeries.X : PowerSeries ℤ),
    PowerSeries.coeff_X_pow_mul',coeff_numerator,hs]
  split_ifs <;> (try rw [hs]) <;> (repeat' split_ifs) <;> omega

theorem circumference_one :
    (1-PowerSeries.X)*growth 1 0=1+PowerSeries.X := by
  have hs (r : Nat) : PowerSeries.coeff r (growth 1 0) = if r=0 then 1 else 2 := by
    simp only [growth,PowerSeries.coeff_mk,odd_width 0 r]
    split_ifs <;> omega
  apply PowerSeries.ext
  intro r
  rw [sub_mul,one_mul,map_sub,map_add,PowerSeries.coeff_one,PowerSeries.coeff_X,
    ← pow_one (PowerSeries.X : PowerSeries ℤ),PowerSeries.coeff_X_pow_mul',hs]
  split_ifs <;> (try rw [hs]) <;> (repeat' split_ifs) <;> omega

end Conjectures.HoneycombCylinder
