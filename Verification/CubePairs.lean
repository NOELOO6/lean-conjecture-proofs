import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Card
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
