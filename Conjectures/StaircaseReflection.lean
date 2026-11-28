module

public import Conjectures.StaircaseHeights
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # Reflection, area, and nesting of the complete Dyck path -/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Finset

def endpoint (p : Point) (v : Bool) : List ℕ → Point
  | [] => p
  | d::ds => endpoint (moved p v d) (!v) ds

theorem end_gap (p : Point) (v : Bool) (ds : List ℕ) :
    (endpoint p v ds).1-(endpoint p v ds).2=p.1-p.2-ds.sum := by
  induction ds generalizing p v with
  | nil => simp [endpoint]
  | cons d ds ih => cases v <;> simp [endpoint,ih,moved] <;> ring

private theorem two_last (p : Point) (qs : List Point) (q r : Point) :
    edgeSum p (qs++[q,r])=edgeSum p (qs++[q])+det q r := by
  induction qs generalizing p with
  | nil => simp [edgeSum]
  | cons v vs ih => simp [edgeSum,ih,add_assoc]

def halfPath (n : ℕ) : List Point := ((n:ℤ),0)::vertices (n,0) true (halfRuns n)
def fullPath (n : ℕ) : List Point := halfPath n++(halfPath n).reverse.map Prod.swap++[(0,0)]

theorem paired_walk (p : Point) (v : Bool) (ds : List ℕ) :
    let vs := vertices p v ds
    edgeSum p (vs++vs.reverse.map Prod.swap++[p.swap])=
      2*edgeSum p vs+det (endpoint p v ds) (endpoint p v ds).swap := by
  induction ds generalizing p v with
  | nil => simp [vertices,endpoint,edgeSum]
  | cons d ds ih =>
    let q := moved p v d
    let us := vertices q (!v) ds
    dsimp only
    simp only [vertices,List.reverse_cons,List.map_append,List.map_cons,List.map_nil,
      List.cons_append,List.append_assoc,edgeSum,endpoint]
    change det p q+edgeSum q (us++(us.reverse.map Prod.swap++[q.swap,p.swap]))=_
    have e := two_last q (us++us.reverse.map Prod.swap) q.swap p.swap
    have h := ih q (!v)
    change edgeSum q (us++us.reverse.map Prod.swap++[q.swap])=_ at h
    simp only [List.append_assoc,List.cons_append,List.nil_append] at e h ⊢
    rw [e,h]
    change det p q+(2*edgeSum q us+det (endpoint q (!v) ds) (endpoint q (!v) ds).swap+det q.swap p.swap)=
      2*(det p q+edgeSum q us)+det (endpoint q (!v) ds) (endpoint q (!v) ds).swap
    simp [det]; ring

theorem complete_area (n : ℕ) : edgeSum (0,0) (fullPath n)=2*sigmaSum n := by
  let p : Point := (n,0)
  let ds := halfRuns n
  let vs := vertices p true ds
  have h := paired_walk p true ds
  have e := end_gap p true ds
  have s : ds.sum=n := half_sum n
  rw [s] at e
  have diag : (endpoint p true ds).1=(endpoint p true ds).2 := by
    change _-_=(n:ℤ)-0-n at e; omega
  have zero : det (endpoint p true ds) (endpoint p true ds).swap=0 := by simp [det,diag]
  change edgeSum p (vs++vs.reverse.map Prod.swap++[p.swap])=
    2*edgeSum p vs+det (endpoint p true ds) (endpoint p true ds).swap at h
  rw [zero,add_zero] at h
  have old := signed_area n
  change edgeSum (0,0) (p::vs++[(0,0)])=sigmaSum n at old
  simp only [List.cons_append,edgeSum,edge_close,det,zero_mul,sub_self,zero_add] at old
  change edgeSum (0,0) ((p::vs)++(p::vs).reverse.map Prod.swap++[(0,0)])=_
  rw [edge_close]
  simp only [List.cons_append,List.reverse_cons,List.map_append,List.map_cons,List.map_nil,edgeSum,
    det,zero_mul,sub_self,zero_add]
  change edgeSum p (vs++(vs.reverse.map Prod.swap++[p.swap]))=_
  rw [←List.append_assoc,h,old]

noncomputable def pathOrdinate (n : ℕ) (s : ℝ) : ℝ :=
  let t := ⌊|s|⌋₊
  let z := |s|-(t:ℝ)
  (1-z)*yVertex n t+z*yVertex n (t+1)

theorem path_nesting (n : ℕ) (s : ℝ) : pathOrdinate n s≤pathOrdinate (n+1) s := by
  let t := ⌊|s|⌋₊
  have h₁ := Nat.floor_le (abs_nonneg s)
  have h₂ := Nat.lt_floor_add_one |s|
  have a : 0≤|s|-(t:ℝ) := by dsimp [t]; linarith
  have b : 0≤1-(|s|-(t:ℝ)) := by dsimp [t]; linarith
  exact add_le_add (mul_le_mul_of_nonneg_left (by exact_mod_cast vertex_nesting n t) b)
    (mul_le_mul_of_nonneg_left (by exact_mod_cast vertex_nesting n (t+1)) a)

end Conjectures.DivisorStaircase
