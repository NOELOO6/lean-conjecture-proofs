module

public import Conjectures.PolycubeConnectivity

/-! # Extending a free orbit by 48 cells

Move a cell along a coordinate of maximal absolute displacement from
the barycentre, in the outward direction. Clipping all three centred
coordinates to the old maximum recovers the original point. Clipping
commutes with signed permutations, so distinct symmetry images stay
distinct all along this ray. Its first unoccupied point therefore
contributes 48 new cells, each attached by a face.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
noncomputable section

def clip1 (M z : ℤ) := max (-M) (min M z)
def clip (M : ℤ) (v : V) : V := fun i => clip1 M (v i)
theorem clip_neg {M : ℤ} (h : 0≤M) (z : ℤ) : clip1 M (-z)= -clip1 M z := by unfold clip1;omega
theorem clip_turn {M : ℤ} (h : 0≤M) (g : Orient) (v : V) :
    clip M (linear g v)=linear g (clip M v) := by
  funext i;change clip1 M (if g.2 i then -v (g.1 i) else v (g.1 i))=_
  change _=(if g.2 i then -clip1 M (v (g.1 i)) else clip1 M (v (g.1 i)))
  split_ifs <;> simp [clip_neg h]

def ray (x : V) (i : Axis) (b : Bool) (t : ℕ) := x+t • unit i b
theorem ray_succ (x : V) (i : Axis) (b : Bool) (t : ℕ) :
    ray x i b (t+1)=ray x i b t+unit i b := by unfold ray;rw [succ_nsmul];abel

theorem clipped (S : Finset V) (x : V) {i : Axis}
    (largest : ∀ j,|(center S x) j|≤|(center S x) i|) (t : ℕ) :
    clip (|(center S x) i|) (center S (ray x i (decide (center S x i<0)) t))=center S x := by
  funext j
  have c : center S (ray x i (decide (center S x i<0)) t) j=
      center S x j+(S.card:ℤ)*(t:ℤ)*unit i (decide (center S x i<0)) j := by
    change (S.card:ℤ)*(x j+(t:ℤ)*_)-_=((S.card:ℤ)*x j-_)+_;ring
  change clip1 _ _=_
  rw [c];have h:=largest j
  have non : 0≤(S.card:ℤ)*(t:ℤ) := by positivity
  by_cases e : j=i
  · subst j
    by_cases neg : center S x i<0
    · simp [unit,neg,abs_of_neg neg,clip1];omega
    · simp [unit,neg,abs_of_nonneg (by omega : 0≤center S x i),clip1];omega
  · simp [unit,e,clip1];rw [abs_le] at h;omega

theorem exit_ray (S : Finset V) {x : V} (hx : x∈S) (i : Axis) (b : Bool) :
    ∃ t,ray x i b (t+1)∉S ∧ ray x i b t∈S := by
  let M:=S.sup fun z => (z i).natAbs
  have ex : ∃ t,ray x i b t∉S := by
    refine ⟨M+(x i).natAbs+1,?_⟩
    intro h
    have le:=le_sup (f:=fun z : V => (z i).natAbs) h
    change (ray x i b (M+(x i).natAbs+1) i).natAbs≤M at le
    change (x i+((M+(x i).natAbs+1:ℕ):ℤ)*(if i=i then (if b then -1 else 1) else 0)).natAbs≤M at le
    have pos:=le_abs_self (x i)
    have neg:=neg_le_abs (x i)
    cases b <;> simp only [if_pos rfl,Bool.false_eq_true,if_false,if_true,mul_neg,mul_one] at le <;> omega
  let t:=Nat.find ex
  have h:=Nat.find_spec ex
  have nz : t≠0 := by intro e;change ray x i b t∉S at h;apply h;simpa [e,ray] using hx
  have e : t-1+1=t := by omega
  exact ⟨t-1,by rw [e];exact h,not_not.mp (Nat.find_min ex (by change t-1<t;omega))⟩

theorem fresh_orbit {S : Finset V} {x : V} (hx : x∈S) (full : (orbit S x).card=48) :
    ∃ y,y∉S ∧ (orbit S y).card=48 ∧ ∃ z∈S,Adj z y := by
  obtain ⟨i,_,hm⟩:=univ.exists_max_image (fun i : Axis => |center S x i|) univ_nonempty
  have largest j := hm j (mem_univ j)
  let b:=decide (center S x i<0)
  obtain ⟨t,hy,hz⟩:=exit_ray S hx i b
  let y:=ray x i b (t+1)
  have hs : S.Nonempty:=⟨x,hx⟩
  obtain ⟨all,inj⟩:=full_orbit full
  have sy (g : Orient) : Sym S (lift S g) := lifted (by rw [all];exact mem_univ _)
  refine ⟨y,hy,full_card all ?_,ray x i b t,hz,i,b,ray_succ ..⟩
  intro g h e
  have eq:=congrArg (center S) e
  rw [center_act (sy g),center_act (sy h)] at eq
  have recovered:=congrArg (clip |center S x i|) eq
  have c : clip |center S x i| (center S y)=center S x := clipped S x largest (t+1)
  rw [clip_turn (abs_nonneg _),clip_turn (abs_nonneg _),c,← center_act (sy g),← center_act (sy h)] at recovered
  exact inj (center_inj hs recovered)

theorem enlarge {S R : Finset V} (hc : Connected S) (hr : Covers S R) {x : V}
    (hx : x∈S) (full : (orbit S x).card=48) :
    ∃ T U : Finset V,Connected T ∧ Covers T U ∧ T.card=S.card+48 ∧ U.card≤R.card+1 ∧
      ∃ y∈T,(orbit T y).card=48 := by
  obtain ⟨y,hy,hw,z,hz,face⟩:=fresh_orbit hx full
  have hs:=connected_ne hc
  have mem : y∈orbit S y := (mem_orbit hs).mpr (self_equiv S y)
  refine ⟨S∪orbit S y,insert y R,connected_orbit hc hz face,cover_attach hs hr y,?_,
    card_insert_le ..,y,mem_union_right _ mem,?_⟩
  · rw [card_union_of_disjoint (orbit_disjoint hs hy),hw]
  · exact le_antisymm (orbit_bound ..) (hw ▸ card_le_card (orbit_mono_attach hs y y))

end
end Conjectures.Polycube
